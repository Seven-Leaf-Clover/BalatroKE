SMODS.Joker:take_ownership('j_midas_mask', {
    blueprint_compat = false,
    attributes = { 'economy', 'chance', 'shop', 'reroll', 'position' },
    cost = 5,
    config = { extra = { odds = 3 } },
    
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'bke_midas')
        return { vars = { numerator, denominator } }
    end,
    
    calculate = function(self, card, context)
        if context.reroll_shop and not context.blueprint then
            -- Find this Joker's position
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    my_pos = i
                    break
                end
            end
            if my_pos then
                local neighbors = { G.jokers.cards[my_pos - 1], G.jokers.cards[my_pos + 1] }
                for _, neighbor in ipairs(neighbors) do
                    if neighbor and SMODS.pseudorandom_probability(card, 'bke_midas', 1, card.ability.extra.odds) then
                        SMODS.calculate_effect({ dollars = neighbor.sell_cost }, neighbor)
                    end
                end
            end
        end
    end,
})
