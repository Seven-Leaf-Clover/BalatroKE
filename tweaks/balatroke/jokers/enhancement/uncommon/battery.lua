SMODS.Joker {
    key = 'battery',
    atlas = 'joker_atlas',
    pos = { x = 2, y = 1 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = false,
    attributes = { 'xmult', 'enhancements', 'scaling' },
    rarity = 2,
    cost = 6,
    enhancement_gate = 'm_mult',
    config = { extra = { xmult = 0, xmult_mod = 0.05 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        return { vars = { 1 + card.ability.extra.xmult, card.ability.extra.xmult_mod } }
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and
            SMODS.has_enhancement(context.other_card, 'm_mult') and not context.blueprint then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult",
                scalar_value = "xmult_mod",
            })
        end
        
        if context.joker_main then
	    return {
		xmult = 1 + card.ability.extra.xmult
	    }
        end
    end    
}    
