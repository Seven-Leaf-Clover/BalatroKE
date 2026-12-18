SMODS.Joker {
    key = 'hand_of_glory',
    atlas = 'joker_atlas',
    pos = { x = 1, y = 1 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements', 'discard' },
    rarity = 1,
    cost = 4,
    enhancement_gate = 'm_gold',
    config = { extra = { d_remaining = 0 } },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_gold
        return { vars = { card.ability.extra.d_remaining } }
    end,

    calculate = function(self, card, context)
        if context.drawing_cards and G.GAME.current_round.discards_left == card.ability.extra.d_remaining then
            local moved = 0

            for i = #G.deck.cards, 1, -1 do
                local _c = G.deck.cards[i]

                -- Only non-debuffed Gold cards get moved to the top of the deck
                if SMODS.has_enhancement(_c, 'm_gold') and not _c.debuff then
                    moved = moved + 1
                    table.remove(G.deck.cards, i)
                    table.insert(G.deck.cards, _c)
                end

                if moved == context.amount then
                    break
                end
            end

            if moved > 0 then
                return {
                    message = localize('bke_hog'),
                    colour = G.C.MONEY
                }
            end
        end
    end,
}
