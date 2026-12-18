SMODS.Joker:take_ownership('j_erosion', { 
    attributes = { 'xmult', 'full_deck' },
    config = { extra = 4, xmult = 0.2 },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.xmult, 1 + math.max(0, card.ability.xmult * (G.playing_cards and (G.GAME.starting_deck_size - #G.playing_cards) or 0)), G.GAME.starting_deck_size } }
    end,
    
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xmult = 1 + math.max(0, card.ability.xmult * (G.GAME.starting_deck_size - #G.playing_cards))
            }
        end
    end
})
