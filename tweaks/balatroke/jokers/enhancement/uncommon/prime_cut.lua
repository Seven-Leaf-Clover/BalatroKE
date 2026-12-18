SMODS.Joker {
    key = 'prime_cut',
    atlas = 'joker_atlas',
    pos = { x = 1, y = 3 },
    pixel_size = { h = 78 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'retrigger', 'enhancements' },
    rarity = 2,
    cost = 8,
    enhancement_gate = 'm_bonus',
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_bonus
    end,
    
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and
            SMODS.has_enhancement(context.other_card, 'm_bonus') then
            local unscored = #context.full_hand - #context.scoring_hand
            if unscored > 0 then
                return {
                    repetitions = unscored
                }
            end
        end
    end
}
