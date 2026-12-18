SMODS.Joker {
    key = 'emporium',
    atlas = 'joker_atlas',
    pos = { x = 4, y = 0 },
    pixel_size = { h = 51 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements', 'booster', 'shop' },
    rarity = 1,
    cost = 4,
    enhancement_gate = 'm_glass',
    config = { extra = { boosters = 0 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        return { vars = { card.ability.extra.boosters } }
    end,
    
    calculate = function(self, card, context)      
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card, 'm_glass') then
                card.ability.extra.boosters = card.ability.extra.boosters + 1
                return {
        	    message = localize('bke_plus_booster'),
                    colour = G.C.DARK_EDITION
                }  
            end
        end
        
        if context.starting_shop and not context.blueprint then
            for i = 1, card.ability.extra.boosters do
                local pack = SMODS.create_card({ set = 'Booster', 
                                                 key_append = 'bke_emporium'..G.GAME.round_resets.ante })
                pack.T.w = G.CARD_W * 1.27
                pack.T.h = G.CARD_H * 1.27
  
                G.shop_booster:emplace(pack)

                create_shop_card_ui(pack, 'Booster', G.shop_booster)
                pack:start_materialize()
                pack:set_card_area(G.shop_booster)
                pack:juice_up()
            end    
            card.ability.extra.boosters = 0
        end    
    end
}    
