SMODS.Joker:take_ownership('j_trousers', {
    blueprint_compat = false,
    perishable_compat = true,
    attributes = { 'hand_type', 'rank' },
    config = { extra = { poker_hand = 'Two Pair' } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { localize(card.ability.extra.poker_hand, 'poker_hands') } }
    end,
    
    calculate = function(self, card, context)
        if context.before and next(context.poker_hands[card.ability.extra.poker_hand]) then
            -- Collect the ranks of the scored cards
            local scored_ranks = {}
            for _, scored_card in ipairs(context.scoring_hand) do
                if not SMODS.has_no_rank(scored_card) then
                    scored_ranks[scored_card:get_id()] = true
                end
            end

            -- Split the deck into cards that match those ranks and cards that don't
            local others, matching = {}, {}
            for _, deck_card in ipairs(G.deck.cards) do
                if not SMODS.has_no_rank(deck_card) and scored_ranks[deck_card:get_id()] then
                    matching[#matching + 1] = deck_card
                else
                    others[#others + 1] = deck_card
                end
            end

            if #matching > 0 then
                -- The TOP of the deck is the END of the G.deck.cards table,
                -- so we put the matching cards last, keeping their relative order
                local new_order = {}
                for _, c in ipairs(others) do new_order[#new_order + 1] = c end
                for _, c in ipairs(matching) do new_order[#new_order + 1] = c end
                for i = 1, #new_order do
                    G.deck.cards[i] = new_order[i]
                end
                G.deck:set_ranks()

                return {
                    message = localize('bke_spares'),
                    colour = G.C.FILTER
                }
            end
        end
    end,
})
