SMODS.Joker {
    key = 'not_a_toy',
    atlas = 'joker_atlas',
    pos = { x = 6, y = 0 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements' },
    rarity = 1,
    cost = 5,
    enhancement_gate = 'm_steel',
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
    end, 
    
    calculate = function(self, card, context)
        if context.drawing_cards and G.STATE ~= G.STATES.SMODS_BOOSTER_OPENED then
            local moved = 0

            for i = #G.deck.cards, 1, -1 do
                local _c = G.deck.cards[i]

                -- Only non-debuffed Steel cards get moved to the top of the deck
                if SMODS.has_enhancement(_c, 'm_steel') and not _c.debuff then
                    moved = moved + 1
                    table.remove(G.deck.cards, i)
                    table.insert(G.deck.cards, _c)
                end

                if moved == context.amount then
                    break
                end
            end

            if moved > 0 then
                local message = localize('bke_toy_1')

                if moved <= 3 then
                    message = localize('bke_toy_2')
                elseif moved <= 6 then
                    message = localize('bke_toy_3')
                end

                return {
                    message = message,
                    colour = G.C.UI.TEXT_INACTIVE
                }
            end
        end
    end,
}
