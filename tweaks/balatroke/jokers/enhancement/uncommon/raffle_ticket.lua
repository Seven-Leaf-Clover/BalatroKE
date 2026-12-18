SMODS.Joker {
    key = 'raffle_card',
    atlas = 'joker_atlas',
    pos = { x = 0, y = 3 },
    pixel_size = { h = 71 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements', 'chance', 'generation', 'tag' },
    rarity = 2,
    cost = 7,
    enhancement_gate = 'm_lucky',
    config = { extra = { odds = 8 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_lucky
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'bke_raff')
        return { vars = { numerator, denominator } }
    end,
}
