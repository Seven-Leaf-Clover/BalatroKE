SMODS.Joker {
    key = 'lucky',
    atlas = 'joker_atlas',
    pos = { x = 6, y = 1 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'chance', 'enhancements', 'generation', 'spectral' },
    rarity = 2,
    cost = 7,
    enhancement_gate = 'm_lucky',
    config = { extra = {odds = 8} },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_lucky
        info_queue[#info_queue + 1] = G.P_CENTERS.c_deja_vu
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'bke_deja')
        return { vars = { numerator, denominator } }  
    end,    
}    
