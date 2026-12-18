local function get_gold_tally()
    local gold_tally = 0
    for _, playing_card in ipairs(G.playing_cards or {}) do
        if SMODS.has_enhancement(playing_card, 'm_gold') then gold_tally = gold_tally + 1 end
    end
    return gold_tally
end

local function refresh_all_costs()
    G.E_MANAGER:add_event(Event({
        func = function()
            for _, other_card in pairs(G.I.CARD) do
                if other_card.set_cost then other_card:set_cost() end
            end
            return true
        end
    }))
end

SMODS.Joker:take_ownership('j_ticket', {
    blueprint_compat = false,
    attributes = { 'enhancements', 'shop', 'economy', 'full_deck', 'booster' },
    cost = 4,
    enhancement_gate = 'm_gold',
    config = { extra = 1 },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_gold
        return { vars = { card.ability.extra, card.ability.extra * get_gold_tally() } }
    end,

    add_to_deck = function(self, card, from_debuff)
        refresh_all_costs()
    end,

    remove_from_deck = function(self, card, from_debuff)
        refresh_all_costs()
    end,

    calculate = function(self, card, context)
        -- Recalculate booster costs whenever a card is enhanced, destroyed, added or a consumable is used
        if context.setting_ability or context.playing_card_added or context.remove_playing_cards or context.using_consumeable then
            refresh_all_costs()
        end
    end
})

-- Booster pack cost reduction
local card_set_cost_ref = Card.set_cost
function Card:set_cost(...)
    local ret = card_set_cost_ref(self, ...)
    if self.ability and self.ability.set == 'Booster' then
        local per_gold = 0
        for _, ticket in ipairs(SMODS.find_card('j_ticket')) do
            per_gold = per_gold + ticket.ability.extra
        end
        if per_gold > 0 then
            self.cost = math.max(0, self.cost - per_gold * get_gold_tally())
        end
    end
    return ret
end
