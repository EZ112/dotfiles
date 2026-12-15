local utils = require("utils")

local monitors = {
	primary = "DP-3",
	secondary = "HDMI-A-1",
}

---@type HL.MonitorSpec[]
local monitor_rules = { { output = "", mode = "preferred", position = "auto", scale = "auto" } }

---@type HL.WorkspaceRuleSpec[]
local workspace_rules = {
	{ workspace = "1", monitor = monitors.secondary, default = true },
	{ workspace = "2", monitor = monitors.primary, default = true },
	{ workspace = "3", monitor = monitors.primary },
	{ workspace = "4", monitor = monitors.primary },
	{ workspace = "5", monitor = monitors.primary },
	{ workspace = "9", monitor = monitors.secondary },
	{ workspace = "10", monitor = monitors.secondary },
}

---@type HL.WindowRuleSpec[]
local window_rules = {
	{
		name = "brave-browser",
		match = { class = "^(brave-browser)$" },
		no_initial_focus = true,
		group = "set always",
		workspace = "1",
	},
	{
		name = "picture-in-picture",
		match = { title = "^[Pp]icture\\s*-?\\s*[Ii]n\\s*-?\\s*[Pp]icture$" },
		float = true,
		pin = true,
		move = "((monitor_w-window_w)-10) ((monitor_h-window_h)-10)",
		workspace = "2",
	},
	{
		name = "kitty",
		match = { class = "^(kitty)$" },
		workspace = "2",
	},
	{ name = "godot-editor", match = { class = "Godot" }, workspace = "3" },
}

local tablets = {
	"hid-256c:006d-pen",
}

---@type HL.DeviceSpec[]
local device_rules = {}
for _, name in ipairs(tablets) do
	table.insert(device_rules, { name = name, output = monitors.primary })
end

utils.apply_all_rules({
	{ hl.monitor, monitor_rules },
	{ hl.workspace_rule, workspace_rules },
	{ hl.window_rule, window_rules },
	{ hl.device, device_rules },
})
