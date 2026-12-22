-------------------
-- PRIVACY RULES --
-------------------

-- Hide these windows from screen sharing and screenshots, but only while an app
-- is recording from the microphone (i.e. during a meeting).
-- scripts/micPrivacy.sh watches the mic, writes "on"/"off" to the state file and
-- calls setPrivacy(). The file keeps the state across config reloads; if it's
-- missing (watcher not running yet), the rules are on, to be safe.
local state_file = io.open((os.getenv("XDG_RUNTIME_DIR") or "/tmp") .. "/hypr-mic-privacy")
local enabled = true
if state_file then
    enabled = state_file:read("l") ~= "off"
    state_file:close()
end

local rules = {}
local function private(spec)
    -- Hyprland merges rules that share a name: the prefix keeps these separate from
    -- the rules in hyprrules.lua, which must stay on all the time
    spec.name = "privacy: " .. spec.name
    spec.no_screen_share = true
    local rule = hl.window_rule(spec)
    rule:set_enabled(enabled)
    table.insert(rules, rule)
end

-- Global, so it can be called with: hyprctl eval 'setPrivacy(true)'
function setPrivacy(on)
    for _, rule in ipairs(rules) do
        rule:set_enabled(on)
    end
end

private({
    name = "Telegram",
    match = {
        class = "org.telegram.desktop"
    },
})

private({
    name = "KeePassXC",
    match = {
        class = "org.keepassxc.KeePassXC"
    },
})

private({
    name = "WhatsApp Web",
    match = {
        title = ".*WhatsApp.*"
    },
})

private({
    name = "Gmail",
    match = {
        title = ".*Gmail.*"
    },
})

private({
    name = "Calendar",
    match = {
        title = ".*Google Calendar.*"
    },
})

private({
    name = "ToDo",
    match = {
        title = ".*To Do.*",
    },
})

private({
  name = "obsidian",
  match = {
    class = "^(obsidian|md.obsidian.Obsidian)$"
  },
})
