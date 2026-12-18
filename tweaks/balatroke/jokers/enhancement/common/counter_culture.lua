local function get_wild_tally()
    local wild_tally = 0
    for _, playing_card in ipairs(G.playing_cards or {}) do
        if SMODS.has_enhancement(playing_card, 'm_wild') then wild_tally = wild_tally + 1 end
    end
    return wild_tally
end

local function update_common_mod(key)
    local copies = SMODS.find_card(key)

    -- No active copies left: restore what common_mod was before we touched it
    if #copies == 0 then
        if G.GAME.counter_culture_base then
            G.GAME.common_mod = G.GAME.counter_culture_base
            G.GAME.counter_culture_base = nil
        end
        return
    end

    -- First active copy: remember the original value
    if not G.GAME.counter_culture_base then
        G.GAME.counter_culture_base = G.GAME.common_mod or 1
    end

    local wild_tally = get_wild_tally()
    local mod = 1
    for _, copy in ipairs(copies) do
        mod = mod * math.max(0, 1 - copy.ability.extra * wild_tally)
    end
    G.GAME.common_mod = G.GAME.counter_culture_base * mod
end

SMODS.Joker {
    key = 'c_culture',
    atlas = 'joker_atlas',
    pos = { x = 2, y = 0 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'rarity', 'enhancements', 'full_deck' },
    rarity = 1,
    cost = 5,
    enhancement_gate = 'm_wild',
    config = { extra = 0.1 },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
        local wild_tally = get_wild_tally()
        return { vars = { card.ability.extra,
                          card.ability.extra * wild_tally,
                          math.min(100, 10 * wild_tally)
               } }
    end,

    add_to_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                update_common_mod(self.key)
                return true
            end
        }))
    end,

    remove_from_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                update_common_mod(self.key)
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.setting_ability or context.playing_card_added or context.remove_playing_cards or context.using_consumeable then
            G.E_MANAGER:add_event(Event({
                func = function()
                    update_common_mod(self.key)
                    return true
                end
            }))
        end
    end
}
