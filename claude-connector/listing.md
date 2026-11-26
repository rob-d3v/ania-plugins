# Claude Connectors Directory — listing text (paste into claude.ai/directory/manage → Submit new → MCP connector)

**Name:** Ania
**URL slug (permanent):** ania
**Server URL:** https://mcp-avatar.diatech.solutions/mcp/ania
**Auth:** OAuth 2.1, dynamic client registration (`oauth_dcr`), PKCE S256.
Redirects accepted: any https (incl. https://claude.ai/api/mcp/auth_callback) and http loopback on any port.

**One-liner (≤200):**
Create talking avatars, clone your own voice, and make narrated videos with both — then put the avatar on your screen with Ania Player. Every spend asks first.

**Description (≤2000):**
Ania turns Claude into a small studio for talking characters, on your own Ania account.

• Talking avatars — from your photo (only with your consent), a company mascot or a channel character. Claude shows the exact price before anything is created and asks for your yes.
• Your own voice — you read short sentences on Ania's page (about 15 minutes, resumable) and Ania trains a voice that sounds like you. Only the person whose voice it is can consent and record.
• Narrated videos (Ania Studio) — Claude writes the script with you; Ania renders it with your avatar as presenter and your voice or a catalogue voice as narrator, with captions, in 16:9 or 9:16, and the video plays right in the chat.
• Ania Player — the free desktop app (Windows, Linux) shows the avatar on your screen, lip-synced to Claude's voice; its virtual camera works in OBS, Discord, Zoom and Meet.
• Custom wake words and a marketplace of ready-made avatars, many free.

Money: Ania uses prepaid credits bought on avatar.diatech.solutions; nothing is purchased inside Claude. Each connection has a monthly cap you choose at sign-in, and you can revoke it any time.

**Categories:** Productivity · Media / Creative (pick the closest offered).
**Icon:** `../plugins/ania/assets/logo.png` (512×512).
**Documentation:** https://avatar.diatech.solutions/connect-ai
**Privacy policy:** https://avatar.diatech.solutions/privacy/
**Terms:** https://avatar.diatech.solutions/terms/
**Support:** support@diatech.solutions · https://avatar.diatech.solutions/faq/
**Data handling:** first-party API (Ania's own backend at avatar.diatech.solutions).

**Main use cases (with prompts):**
1. "What can Ania do?" → `start_here` (menu, no spend).
2. "Clone my voice so my videos sound like me." → `quote_voice`, `recording_tips`, `create_voice` (recording page; nothing charged).
3. "Make a cartoon avatar of me from my photo. How much?" → `list_styles`, `quote_avatar` (price, then asks).
4. "Make a 30-second video presenting my bakery." → `studio_listar_vozes`, `studio_criar_projeto`, `studio_novo_episodio`, `studio_escrever_roteiro`, `studio_ver_episodio` (price stated before render).
5. "Show me free avatars and put one on my screen." → `free_avatars`, `get_free`, `open_in_player`.

**What users need first:** an Ania account (free sign-up at avatar.diatech.solutions); credits only for paid steps; Ania Player only for the on-screen avatar.

**Screenshots (MCP Apps — the server returns interactive cards):** 3–5 PNG ≥1000 px wide, each with its prompt.
Take them from the ChatGPT v2 demo method (full screen, no zoom), in Claude: avatar card playing, Studio video card, free-avatars gallery, voice recording page link, price confirmation.
