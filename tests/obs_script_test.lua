-- Runs ania-avatar.lua against a fake `obslua` and checks what it builds.
-- luajit brand/plugins/tests/obs_script_test.lua
local calls, sources, filters, scene_items = {}, {}, {}, {}
local function data() return { v = {} } end
local fake = {
  LOG_INFO = 1, LOG_WARNING = 2, OBS_TEXT_DEFAULT = 0, OBS_COMBO_TYPE_LIST = 0, OBS_COMBO_FORMAT_STRING = 0,
  obs_data_create = data, obs_data_release = function() end,
  obs_data_set_string = function(d, k, v) d.v[k] = v end,
  obs_data_set_int = function(d, k, v) d.v[k] = v end,
  obs_data_set_bool = function(d, k, v) d.v[k] = v end,
  obs_data_get_string = function(d, k) return d.v[k] or "" end,
  obs_data_set_default_string = function(d, k, v) if d.v[k] == nil then d.v[k] = v end end,
  obs_frontend_get_current_scene = function() return { scene = true } end,
  obs_scene_from_source = function(s) return s end,
  obs_get_source_by_name = function(n) return sources[n] end,
  obs_source_create = function(kind, name, d) local s = { kind = kind, name = name, settings = d.v }; sources[name] = s; return s end,
  obs_source_create_private = function(kind, name, d) return { kind = kind, name = name, settings = d.v } end,
  obs_source_get_filter_by_name = function(s, n) return filters[s.name .. "/" .. n] end,
  obs_source_filter_add = function(s, f) filters[s.name .. "/" .. f.name] = f end,
  obs_scene_find_source = function(_, n) return scene_items[n] end,
  obs_scene_add = function(_, s) scene_items[s.name] = s end,
  obs_source_release = function() end,
  obs_frontend_open_source_properties = function(s) calls.props = s.name end,
  script_log = function(_, msg) calls.log = msg end,
}
obslua = fake
local here = arg[0]:match("(.*/)") or "./"
dofile(here .. "../obs/ania-avatar.lua")

local fails = 0
local function check(cond, msg) if not cond then fails = fails + 1; print("FAIL " .. msg) else print("ok   " .. msg) end end

-- capture spec per platform
local k, v = ania_capture_spec("Windows", "")
check(k == "dshow_input" and v.video_device_id == "Ania Virtual Camera:", "Windows uses dshow + Ania Virtual Camera")
k, v = ania_capture_spec("Linux", "")
check(k == "v4l2_input" and v.device_id == "/dev/video10", "Linux uses v4l2 /dev/video10")
k, v = ania_capture_spec("Linux", "/dev/video3")
check(v.device_id == "/dev/video3", "Linux honours a custom device")
check(ania_capture_spec("OSX", "") == nil, "macOS is refused")

-- full add on this (Linux) machine
local s = data(); script_defaults(s); script_load(s)
check(ania_add_to_scene() == "created", "first click creates the source")
local src = sources["Ania avatar"]
check(src and src.kind == "v4l2_input", "source kind is v4l2_input")
check(scene_items["Ania avatar"] ~= nil, "source is added to the current scene")
local f = filters["Ania avatar/Ania chroma key"]
check(f and f.kind == "chroma_key_filter_v2" and f.settings.key_color_type == "green", "green chroma key filter added")
check(calls.props == "Ania avatar", "properties window opened to confirm the camera")
check(ania_add_to_scene() == "reused", "second click reuses, no duplicate")
local n = 0 for key in pairs(filters) do n = n + 1 end
check(n == 1, "no duplicate filter")
check(script_description():find("downloads", 1, true) ~= nil, "description links the Player download")
if fails > 0 then os.exit(1) end
print("all OBS script checks passed")
