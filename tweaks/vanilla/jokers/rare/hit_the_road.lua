SMODS.Joker:take_ownership('j_hit_the_road', { 
    attributes = { 'consumable', 'xmult', 'reset' },
    config = { extra = 0.5, xmult_gain = 0.5, xmult = 1 },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.xmult_gain, card.ability.xmult } }
    end,
    
    calculate = function(self, card, context)
        if context.using_consumeable
            and not context.blueprint
            and G.GAME.blind
            and G.GAME.blind.in_blind then
            SMODS.scale_card(card, {
                ref_table = card.ability,
                ref_value = 'xmult',
                scalar_value = 'xmult_gain',
                message_key = 'a_xmult',
                message_colour = G.C.RED
            })
            return nil, true
        end

        if context.end_of_round and context.game_over == false and context.main_eval
            and not context.blueprint and card.ability.xmult > 1 then
            card.ability.xmult = 1
            return {
                message = localize('k_reset'),
                colour = G.C.RED
            }
        end

        if context.joker_main then
            return {
                xmult = card.ability.xmult
            }
        end
    end
})
