// Checks every host manifest in this folder against the LIVE Ania MCP server.
// node brand/plugins/tests/live-mcp.mjs   (no credentials needed; nothing is spent)
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const P = (f) => JSON.parse(readFileSync(join(root, f), 'utf8'));
const EXPECTED = 'https://mcp-avatar.diatech.solutions/mcp/ania';
// Hermes (and the portable Agent Plugins entry) send a generic clientInfo; ?oauth=1 makes initialize answer 401 so they start OAuth.
const EXPECTED_OAUTH = `${EXPECTED}?oauth=1`;
const CORE = ['start_here', 'get_balance', 'quote_avatar', 'create_avatar', 'create_voice', 'train_voice',
  'studio_criar_projeto', 'studio_escrever_roteiro', 'studio_renderizar', 'studio_mostrar_video',
  'open_in_player', 'link_player', 'free_avatars', 'get_free', 'create_wake_word', 'install_in_project'];

let fails = 0;
const ok = (c, m) => { console.log(`${c ? 'ok  ' : 'FAIL'} ${m}`); if (!c) fails++; };

// 1. every manifest points at the same URL
const urls = {
  'plugins/ania/.mcp.json (Claude Code)': P('plugins/ania/.mcp.json').mcpServers.ania.url,
  'plugins/ania/mcp.json (Agent Plugins: Hermes, Codex, Grok Bot)': P('plugins/ania/mcp.json').mcpServers.ania.url,
  'antigravity/ania/mcp_config.json (Antigravity)': P('antigravity/ania/mcp_config.json').mcpServers.ania.serverUrl,
  'grok/connector.json (grok.com)': P('grok/connector.json').server_url,
  'hermes/config-snippet.json (Hermes native)': P('hermes/config-snippet.json').mcp_servers.ania.url,
};
const forcesOauth = (k) => k.includes('Agent Plugins') || k.includes('Hermes native');
for (const [k, u] of Object.entries(urls)) ok(u === (forcesOauth(k) ? EXPECTED_OAUTH : EXPECTED), `${k} → ${u}`);
const versions = ['plugins/ania/.claude-plugin/plugin.json', 'plugins/ania/plugin.json',
  'antigravity/ania/.antigravity-plugin/plugin.json'].map((f) => P(f).version);
const market = P('.claude-plugin/marketplace.json').plugins[0].version;
ok(new Set([...versions, market]).size === 1, `one version everywhere (${versions.join(', ')}, marketplace ${market})`);

// 2. the server answers, anonymously, as an MCP server
const H = { 'content-type': 'application/json', accept: 'application/json, text/event-stream' };
const rpc = async (method, params, sid, id = 1) => {
  const r = await fetch(EXPECTED, { method: 'POST', headers: { ...H, ...(sid ? { 'mcp-session-id': sid } : {}) },
    body: JSON.stringify({ jsonrpc: '2.0', id, method, params }) });
  const text = await r.text();
  const body = text.startsWith('{') ? JSON.parse(text)
    : JSON.parse(text.split('\n').find((l) => l.startsWith('data:'))?.slice(5) || '{}');
  return { r, body };
};
const init = await rpc('initialize', { protocolVersion: '2025-06-18', capabilities: {}, clientInfo: { name: 'ania-plugins-test', version: '2.1.0' } });
const sid = init.r.headers.get('mcp-session-id');
ok(init.r.status === 200 && init.body.result?.serverInfo?.name === 'ania', `initialize → ${init.r.status} ${init.body.result?.serverInfo?.name}`);
const tools = (await rpc('tools/list', {}, sid, 2)).body.result?.tools || [];
const names = new Set(tools.map((t) => t.name));
ok(tools.length >= 60, `tools/list → ${tools.length} tools`);
for (const t of CORE) ok(names.has(t), `tool ${t}`);
ok(tools.every((t) => t.annotations && ('readOnlyHint' in t.annotations || 'destructiveHint' in t.annotations)),
  'every tool has readOnlyHint or destructiveHint');
ok(tools.every((t) => t.name.length <= 64), 'tool names ≤ 64 chars');
const noTitle = tools.filter((t) => !(t.title || t.annotations?.title)).map((t) => t.name);
ok(noTitle.length === 0, `every tool has a title${noTitle.length ? ' (missing: ' + noTitle.join(', ') + ')' : ''}`);
const prompts = (await rpc('prompts/list', {}, sid, 3)).body.result?.prompts || [];
ok(prompts.length >= 4, `prompts/list → ${prompts.length}`);

// 2b. ?oauth=1 forces the 401 on initialize, even for a generic client name (Hermes)
{
  const r = await fetch(EXPECTED_OAUTH, { method: 'POST', headers: H, body: JSON.stringify({ jsonrpc: '2.0', id: 9,
    method: 'initialize', params: { protocolVersion: '2025-06-18', capabilities: {}, clientInfo: { name: 'mcp', version: '1.0' } } }) });
  ok(r.status === 401 && /resource_metadata=/.test(r.headers.get('www-authenticate') || ''), `initialize ?oauth=1 as "mcp" → ${r.status}, WWW-Authenticate`);
}

// 3. a paid tool demands sign-in the standard way (RFC 9728) — nothing is spent
const paid = await rpc('tools/call', { name: 'get_balance', arguments: {} }, sid, 4);
const wa = paid.r.headers.get('www-authenticate') || '';
ok(paid.r.status === 401 && /resource_metadata="https:\/\//.test(wa), `get_balance anonymous → ${paid.r.status}, WWW-Authenticate resource_metadata`);
const prm = await (await fetch(wa.match(/resource_metadata="([^"]+)"/)[1])).json();
ok(Array.isArray(prm.authorization_servers) && prm.authorization_servers.length, `protected resource → ${prm.authorization_servers}`);
const prmPath = await (await fetch('https://mcp-avatar.diatech.solutions/.well-known/oauth-protected-resource/mcp/ania')).json();
console.log(`info protected-resource "resource" = ${prmPath.resource} (server URL ${EXPECTED})`);
const as = await (await fetch(`${prm.authorization_servers[0]}/.well-known/oauth-authorization-server`)).json();
ok(!!as.registration_endpoint, `dynamic client registration → ${as.registration_endpoint}`);
ok((as.code_challenge_methods_supported || []).includes('S256'), 'PKCE S256 supported');
console.log(`info client_id_metadata_document_supported = ${as.client_id_metadata_document_supported ?? false}`);

if (fails) { console.log(`\n${fails} check(s) failed`); process.exit(1); }
console.log('\nall live MCP checks passed');
