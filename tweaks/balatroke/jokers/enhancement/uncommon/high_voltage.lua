SMODS.Joker {
    key = 'high_voltage',
    atlas = 'joker_atlas',
    pos = { x = 3, y = 2 },
    pixel_size = { h = 71 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'retrigger', 'chance', 'enhancements', 'position' },
    rarity = 2,
    cost = 7,
    enhancement_gate = 'm_mult',
    config = { extra = { odds = 2 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'ripple_effect')
        return { vars = { numerator, denominator } }
    end,
    
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            -- Find where the card being retriggered sits in the played hand
            local position = nil
            for i, played_card in ipairs(context.full_hand) do
                if played_card == context.other_card then
                    position = i
                    break
                end
            end
            if not position then return end

            local repetitions = 0
            -- Check the card on the left (-1) and on the right (1)
            for _, offset in ipairs({ -1, 1 }) do
                local neighbor = context.full_hand[position + offset]
                if neighbor
                    and not neighbor.debuff
                    and SMODS.in_scoring(neighbor, context.scoring_hand)
                    and SMODS.has_enhancement(neighbor, 'm_mult')
                    and SMODS.pseudorandom_probability(card, 'ripple_effect', 1, card.ability.extra.odds, 'ripple_effect') then
                    repetitions = repetitions + 1
                end
            end

            if repetitions > 0 then
                return {
                    repetitions = repetitions,
                    message = localize('k_again_ex'),
                    colour = G.C.RED,
                    message_card = context.other_card
                }
            end
        end
    end
}
