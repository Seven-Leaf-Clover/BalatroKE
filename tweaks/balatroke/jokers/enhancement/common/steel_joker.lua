local function count_steel(area)
    local n = 0
    if area and area.cards then
        for _, c in ipairs(area.cards) do
            if SMODS.has_enhancement(c, 'm_steel') and not c.debuff then n = n + 1 end
        end
    end
    return n
end

SMODS.Joker:take_ownership('j_steel_joker', {
    blueprint_compat = true,
    attributes = { 'retrigger', 'enhancements', 'position' },
    rarity = 1,
    cost = 5,
    enhancement_gate = 'm_steel',
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return { vars = {  } }
    end,

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play
            and context.other_card == context.scoring_hand[#context.scoring_hand] then
            local steel_held = count_steel(G.hand)
            if steel_held > 0 then
                return { repetitions = steel_held }
            end
        end
    end
})
