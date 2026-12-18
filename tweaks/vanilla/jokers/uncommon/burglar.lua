SMODS.Joker:take_ownership('j_burglar', {
    blueprint_compat = true,
    attributes = { 'hands', 'discard' },
    cost = 7,
    config = {},
    
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    
    calculate = function(self, card, context)
        if context.setting_blind then
            local blueprint_card = context.blueprint_card or card
            G.E_MANAGER:add_event(Event({
                func = function()
                    local discards = G.GAME.current_round.discards_left
                    if discards > 0 then
                        ease_discard(-discards, nil, true)
                        ease_hands_played(discards)
                        SMODS.calculate_effect(
                            { message = localize { type = 'variable', key = 'a_hands', vars = { discards } },
                              colour = G.C.BLUE },
                            blueprint_card)
                    end
                    return true
                end
            }))
            return nil, true
        end
    end,
})
