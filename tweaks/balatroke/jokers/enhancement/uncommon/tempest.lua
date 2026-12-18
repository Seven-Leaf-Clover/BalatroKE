SMODS.Joker {
    key = 'tempest',
    atlas = 'joker_atlas',
    pos = { x = 0, y = 1 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements', 'chance', 'destroy_card' },
    rarity = 2,
    cost = 7,
    enhancement_gate = 'm_mult',
    config = { extra = { odds = 4 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'bke_storm')
        return { vars = { numerator, denominator } }
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and
            SMODS.has_enhancement(context.other_card, 'm_mult') and
            SMODS.pseudorandom_probability(card, 'bke_storm', 1, card.ability.extra.odds) then
            -- Gather every card in hand that can legally be destroyed
            local targets = {}
            for _, hand_card in ipairs(G.hand.cards) do
                if not SMODS.is_eternal(hand_card, card) and not hand_card.getting_sliced then
                    targets[#targets + 1] = hand_card
                end
            end
            local target = pseudorandom_element(targets, 'bke_storm_target')
            if target then
                SMODS.destroy_cards(target)
                return {
                    message = localize('bke_storm'),
                    message_card = target,
                    colour = G.C.RED
                }
            end
        end
    end
}
