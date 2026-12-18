SMODS.Joker {
    key = 'thousand_cuts',
    atlas = 'joker_atlas',
    pos = { x = 4, y = 1 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'xmult', 'enhancements', 'modify_card' },
    rarity = 2,
    cost = 7,
    enhancement_gate = 'm_bonus',
    config = { extra = { div = 10 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_bonus
        return { vars = { card.ability.extra.div } }
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and
            SMODS.has_enhancement(context.other_card, 'm_bonus') then
                local rank = context.other_card:get_id()
                if rank == 11 or rank == 12 or rank == 13 then rank = 10 end
                if rank == 14 then rank = 11 end
                local new_xmult = rank / card.ability.extra.div
                return {
                    xmult = 1 + new_xmult,
                    card = card
                }        
        end
    end    
}    
