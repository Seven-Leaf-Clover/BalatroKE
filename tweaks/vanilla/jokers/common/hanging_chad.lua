SMODS.Joker:take_ownership('hanging_chad', {
    cost = 5,
    config = { extra = { repetitions = 1, cards = 2 } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cards, card.ability.extra.repetitions } }
    end,
    
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            -- Check only the first X scoring cards
            for i = 1, math.min(card.ability.extra.cards, #context.scoring_hand) do
                if context.other_card == context.scoring_hand[i] then
                    return {
                        repetitions = card.ability.extra.repetitions
                    }
                end
            end
        end
    end,
})
