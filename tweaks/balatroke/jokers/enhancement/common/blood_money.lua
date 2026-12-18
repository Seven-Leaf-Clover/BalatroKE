SMODS.Joker {
    key = 'blood_money',
    atlas = 'joker_atlas',
    pos = { x = 0, y = 0 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'mult', 'enhancements' },
    rarity = 1,
    cost = 5,
    enhancement_gate = 'm_gold',
    config = { extra = { mult = 2, dollars = 5 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_gold
        return { vars = { card.ability.extra.mult, card.ability.extra.dollars, card.ability.extra.mult * math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars) } }
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round then 
            if SMODS.has_enhancement(context.other_card, 'm_gold') and G.GAME.dollars >= 10 then
                if context.other_card.debuff then
                    return {
                            message = localize('k_debuffed'),
                            colour = G.C.RED
                    }
                else
                    return {
                            mult = card.ability.extra.mult * math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars)
                    }
                end
            end
        end
    end
}    
