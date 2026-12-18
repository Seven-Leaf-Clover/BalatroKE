SMODS.Atlas { key = "modicon", path = "modicon.png", px = 32, py = 32 }
SMODS.Atlas { key = "stake_atlas", path = "stake.png", px = 29, py = 29 }
SMODS.Atlas { key = "stake_sticker_atlas", path = "stake_sticker.png", px = 71, py = 95 }
SMODS.Atlas { key = "joker_atlas", path = "jokers.png", px = 71, py = 95 }
SMODS.Atlas { key = "v_joker_atlas", path = "v_jokers.png", px = 71, py = 95 }
SMODS.Atlas { key = "tag_atlas", path = "tags.png", px = 34, py = 34 }

-- Global Table
BalatroKE = {}

-- Configuration related things
BalatroKE.config = SMODS.current_mod.config

-- Loads every .lua file inside a folder of the mod, in alphabetical order
function BalatroKE.load_folder(subdir)
    local files = NFS.getDirectoryItems(SMODS.current_mod.path .. "/" .. subdir)
    table.sort(files)
    for _, filename in ipairs(files) do
        if filename:sub(-4) == ".lua" then
            assert(SMODS.load_file(subdir .. "/" .. filename))()
        end
    end
end

-- Libs
assert(SMODS.load_file('libs/utils.lua'))()
assert(SMODS.load_file('libs/tag_trigger.lua'))()
assert(SMODS.load_file('libs/config_credits_tab.lua'))()
if BalatroKE.config.bke_title_screen then
    assert(SMODS.load_file('libs/title_screen.lua'))()
end

----- BalatroKE Original Content

-- Stakes
assert(SMODS.load_file('tweaks/balatroke/stakes/emerald.lua'))()
assert(SMODS.load_file('tweaks/balatroke/stakes/magenta.lua'))()
-- Jokers
BalatroKE.load_folder("tweaks/balatroke/jokers/enhancement/common")
BalatroKE.load_folder("tweaks/balatroke/jokers/enhancement/uncommon")
BalatroKE.load_folder("tweaks/balatroke/jokers/rare")

----- Vanilla Tweaks

-- Stakes
assert(SMODS.load_file('tweaks/vanilla/stakes/blue.lua'))()
assert(SMODS.load_file('tweaks/vanilla/stakes/purple.lua'))()
-- Jokers
BalatroKE.load_folder("tweaks/vanilla/jokers/common")
BalatroKE.load_folder("tweaks/vanilla/jokers/uncommon")
BalatroKE.load_folder("tweaks/vanilla/jokers/rare")
-- Consumables
assert(SMODS.load_file('tweaks/vanilla/consumables/tarots.lua'))()
assert(SMODS.load_file('tweaks/vanilla/consumables/spectrals.lua'))()
assert(SMODS.load_file('tweaks/vanilla/consumables/planets.lua'))()
-- Enhancements
assert(SMODS.load_file('tweaks/vanilla/enhancement/glass.lua'))()
-- Vouchers
assert(SMODS.load_file('tweaks/vanilla/vouchers/vouchers.lua'))()
assert(SMODS.load_file('tweaks/vanilla/vouchers/magic_illusion.lua'))()
-- Tags, Boosters, Decks
BalatroKE.load_folder("tweaks/vanilla/tags")
BalatroKE.load_folder("tweaks/vanilla/boosters")
BalatroKE.load_folder("tweaks/vanilla/decks")
