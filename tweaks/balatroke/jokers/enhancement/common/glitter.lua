SMODS.Joker {
    key = 'glitter',
    atlas = 'joker_atlas',
    pos = { x = 3, y = 0 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'editions', 'enhancements', 'modify_card' },
    rarity = 1,
    cost = 5,
    enhancement_gate = 'm_stone',

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
    end,

    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            local stone_cards = 0

            for _, scored_card in ipairs(context.scoring_hand) do
                -- Only Stone cards that have no edition and aren't debuffed
                if SMODS.has_enhancement(scored_card, 'm_stone')
                    and not scored_card.edition
                    and not scored_card.debuff then
                    stone_cards = stone_cards + 1

                    scored_card:set_edition('e_polychrome', nil, true)

                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                end
            end

            if stone_cards > 0 then
                return {
                    message = localize('bke_glitter'),
                    colour = G.C.DARK_EDITION
                }
            end
        end
    end
}
