--[[
Ania Avatar for OBS Studio — v2.1.1 (MIT)

Adds your Ania avatar to the current scene in one click. The avatar comes from
Ania Player (free, Windows and Linux), which lip-syncs it to your microphone or
to your AI assistant's voice and outputs it as a virtual camera called
"Ania Virtual Camera". This script creates that camera source, keys out the
background and names everything so you can find it again.

Setup in Ania Player: Virtual Studio -> background layer colour #00FF00 (green)
-> turn on the virtual camera. Then in OBS: Tools -> Scripts -> + -> this file
-> "Add Ania avatar to this scene".

Ania Studio (narrated videos) and the marketplace: add the Ania site as a
Custom Browser Dock (Docks -> Custom Browser Docks), URL
https://avatar.diatech.solutions/ania-studio

This script was written with the help of an AI assistant and reviewed by the
Ania team. It sends nothing anywhere and reads no files.
]]

obs = obslua

local SOURCE_NAME = "Ania avatar"
local FILTER_NAME = "Ania chroma key"
local DEFAULT_DEVICE_NAME = "Ania Virtual Camera"
local DEFAULT_LINUX_DEVICE = "/dev/video10"

local settings_ref = nil

local function os_name()
  local ffi_ok, ffi = pcall(require, "ffi")
  if ffi_ok and ffi.os then return ffi.os end -- "Windows", "Linux", "OSX"
  if package.config:sub(1, 1) == "\\" then return "Windows" end
  return "Linux"
end

-- Which OBS source kind captures a webcam on this platform, and its settings.
function ania_capture_spec(platform, device)
  if platform == "Windows" then
    -- dshow matches "<friendly name>:<device path>"; the name alone is enough
    -- for a single device, and the properties window lets the user re-pick.
    return "dshow_input", { video_device_id = (device ~= "" and device or DEFAULT_DEVICE_NAME) .. ":" }
  elseif platform == "Linux" then
    return "v4l2_input", { device_id = (device ~= "" and device or DEFAULT_LINUX_DEVICE) }
  end
  return nil, nil
end

local function apply_settings(data, values)
  for k, v in pairs(values) do
    if type(v) == "number" then obs.obs_data_set_int(data, k, v)
    elseif type(v) == "boolean" then obs.obs_data_set_bool(data, k, v)
    else obs.obs_data_set_string(data, k, v) end
  end
end

local function add_chroma(source, key_color)
  local existing = obs.obs_source_get_filter_by_name(source, FILTER_NAME)
  if existing ~= nil then obs.obs_source_release(existing) return end
  local fs = obs.obs_data_create()
  if key_color == "green" or key_color == "blue" or key_color == "magenta" then
    obs.obs_data_set_string(fs, "key_color_type", key_color)
  else
    obs.obs_data_set_string(fs, "key_color_type", "custom")
    obs.obs_data_set_int(fs, "key_color", tonumber(key_color) or 0xFF00FF00)
  end
  obs.obs_data_set_int(fs, "similarity", 400)
  obs.obs_data_set_int(fs, "smoothness", 80)
  local filter = obs.obs_source_create_private("chroma_key_filter_v2", FILTER_NAME, fs)
  obs.obs_source_filter_add(source, filter)
  obs.obs_source_release(filter)
  obs.obs_data_release(fs)
end

-- Returns a short status string (also shown in the script log).
function ania_add_to_scene()
  local platform = os_name()
  local device = settings_ref and obs.obs_data_get_string(settings_ref, "device") or ""
  local key_color = settings_ref and obs.obs_data_get_string(settings_ref, "key_color") or "green"
  local kind, values = ania_capture_spec(platform, device)
  if kind == nil then
    obs.script_log(obs.LOG_WARNING, "Ania Player runs on Windows and Linux only; macOS is not supported.")
    return "unsupported"
  end

  local scene_source = obs.obs_frontend_get_current_scene()
  if scene_source == nil then return "no_scene" end
  local scene = obs.obs_scene_from_source(scene_source)

  local source = obs.obs_get_source_by_name(SOURCE_NAME)
  local status = "reused"
  if source == nil then
    local data = obs.obs_data_create()
    apply_settings(data, values)
    source = obs.obs_source_create(kind, SOURCE_NAME, data, nil)
    obs.obs_data_release(data)
    status = "created"
  end
  add_chroma(source, key_color ~= "" and key_color or "green")
  if obs.obs_scene_find_source(scene, SOURCE_NAME) == nil then
    obs.obs_scene_add(scene, source)
  end
  -- Let the user confirm the camera (OBS 28+); harmless if unavailable.
  if status == "created" and obs.obs_frontend_open_source_properties ~= nil then
    pcall(obs.obs_frontend_open_source_properties, source)
  end
  obs.obs_source_release(source)
  obs.obs_source_release(scene_source)
  obs.script_log(obs.LOG_INFO, "Ania avatar " .. status .. " (" .. kind .. ")")
  return status
end

function script_description()
  return [[<b>Ania Avatar</b> — your talking Ania avatar in this scene.<br>
Needs the free <a href="https://avatar.diatech.solutions/downloads">Ania Player</a> (Windows, Linux)
with <i>Virtual Studio → virtual camera</i> on and a green background layer.<br>
Narrated videos and the marketplace: add <code>https://avatar.diatech.solutions/ania-studio</code>
as a Custom Browser Dock.]]
end

function script_properties()
  local props = obs.obs_properties_create()
  obs.obs_properties_add_text(props, "device", "Camera (empty = Ania Virtual Camera)", obs.OBS_TEXT_DEFAULT)
  local list = obs.obs_properties_add_list(props, "key_color", "Background to remove",
    obs.OBS_COMBO_TYPE_LIST, obs.OBS_COMBO_FORMAT_STRING)
  obs.obs_property_list_add_string(list, "Green (#00FF00)", "green")
  obs.obs_property_list_add_string(list, "Blue (#0000FF)", "blue")
  obs.obs_property_list_add_string(list, "Magenta (#FF00FF)", "magenta")
  obs.obs_properties_add_button(props, "add", "Add Ania avatar to this scene", function()
    ania_add_to_scene()
    return true
  end)
  return props
end

function script_defaults(settings)
  obs.obs_data_set_default_string(settings, "device", "")
  obs.obs_data_set_default_string(settings, "key_color", "green")
end

function script_update(settings)
  settings_ref = settings
end

function script_load(settings)
  settings_ref = settings
end
