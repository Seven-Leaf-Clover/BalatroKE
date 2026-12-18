-- Helper: finds the lowest level among the 9 basic poker hands
local function interstellar_min_level()
    local basic_hands = {
        'High Card', 'Pair', 'Two Pair', 'Three of a Kind', 'Straight',
        'Flush', 'Full House', 'Four of a Kind', 'Straight Flush'
    }
    if not (G.GAME and G.GAME.hands) then return 1 end
    local min_level = math.huge
    for _, hand_name in ipairs(basic_hands) do
        local hand = G.GAME.hands[hand_name]
        if hand and hand.level < min_level then
            min_level = hand.level
        end
    end
    return min_level == math.huge and 1 or min_level
end


SMODS.Joker:take_ownership('j_drivers_license', {
    attributes = { 'xmult', 'hand_level', 'hand_type' },
    config = { extra = 3, xmult_per_level = 1 },
    
    loc_vars = function(self, info_queue, card)
        local levels_over_one = math.max(0, interstellar_min_level() - 1)
        return {
            vars = { card.ability.xmult_per_level, 1 + card.ability.xmult_per_level * levels_over_one } }
    end,
    
    calculate = function(self, card, context)
        if context.joker_main then
            local levels_over_one = math.max(0, interstellar_min_level() - 1)
            if levels_over_one > 0 then
                return {
                    xmult = 1 + card.ability.xmult_per_level * levels_over_one
                }
            end
        end
    end
})
