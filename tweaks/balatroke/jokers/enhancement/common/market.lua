SMODS.Joker {
    key = 'market',
    atlas = 'joker_atlas',
    pos = { x = 1, y = 2 },
    pixel_size = { h = 71 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'reroll', 'enhancements', 'shop', 'economy' },
    rarity = 1,
    cost = 4,
    enhancement_gate = 'm_glass',
    config = { extra = { rerolls = 0 } },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        return { vars = { card.ability.extra.rerolls } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card, 'm_glass') then
                card.ability.extra.rerolls = card.ability.extra.rerolls + 1
                return {
        	    message = localize('bke_plus_reroll'),
                    colour = G.C.GREEN
                }
            end
        end

        if context.starting_shop and not context.blueprint then
            G.GAME.current_round.free_rerolls = G.GAME.current_round.free_rerolls + card.ability.extra.rerolls
            calculate_reroll_cost(true)
            card.ability.extra.rerolls = 0
        end
    end    
}    
