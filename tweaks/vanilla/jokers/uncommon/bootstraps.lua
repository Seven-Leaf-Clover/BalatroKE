SMODS.Joker:take_ownership('j_bootstraps', { 
    attributes = { 'xmult' },
    config = { extra = { mult = 2, xmult = 0.1, dollars = 5 } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.dollars, 1 + card.ability.extra.xmult * math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars) } }
    end,
    
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xmult = 1 + card.ability.extra.xmult *
                    math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars)
            }
        end
    end,
})
