SMODS.Joker:take_ownership('j_marble', {
    attributes = { 'destroy_card', 'rank' },
    cost = 5,
    
    loc_vars = function(self, info_queue, card)
    end,
    
    calculate = function(self, card, context)
        if context.remove_playing_cards then
            -- Ignore the destruction caused by Marble itself (prevents an infinite loop)
            for _, removed_card in ipairs(context.removed) do
                if removed_card.marble_rework_destroyed then
                    return
                end
            end

            -- Collect every rank that was destroyed
            local destroyed_ranks = {}
            local is_removed = {}
            for _, removed_card in ipairs(context.removed) do
                is_removed[removed_card] = true
                if not SMODS.has_no_rank(removed_card) then
                    destroyed_ranks[removed_card:get_id()] = true
                end
            end

            -- Find cards sharing one of those ranks, split by location
            local deck_candidates = {}  -- Cards still in the deck (preferred)
            local other_candidates = {} -- Cards elsewhere, like your hand (fallback)
            for _, playing_card in ipairs(G.playing_cards) do
                if not is_removed[playing_card]
                    and not playing_card.marble_rework_destroyed
                    and not playing_card.getting_sliced
                    and not playing_card.shattered
                    and not SMODS.has_no_rank(playing_card)
                    and destroyed_ranks[playing_card:get_id()] then
                    if playing_card.area == G.deck then
                        deck_candidates[#deck_candidates + 1] = playing_card
                    else
                        other_candidates[#other_candidates + 1] = playing_card
                    end
                end
            end

            -- Prefer the deck; only use other cards if the deck has no match
            local candidates = #deck_candidates > 0 and deck_candidates or other_candidates

            -- No matching cards left: no destruction and no message
            if #candidates == 0 then
                return
            end

            local target = pseudorandom_element(candidates, 'marble_rework')
            local rank_name = localize(target.base.value, 'ranks') -- Get the rank name before destroying

            target.marble_rework_destroyed = true
            SMODS.destroy_cards(target)

            return {
                message = localize { type = 'variable', key = 'bke_marble', vars = { rank_name } },
                colour = G.C.GREY
            }
        end
    end,
})
