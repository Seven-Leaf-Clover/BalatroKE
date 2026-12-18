SMODS.Joker:take_ownership('j_glass', {
    atlas = 'v_joker_atlas',
    pos = { x = 0, y = 0 },
    blueprint_compat = true,
    attributes = { 'economy', 'enhancements' },
    rarity = 1,
    cost = 4,
    enhancement_gate = 'm_glass',
    config = { extra = 0.75, Xmult = 1, dollars = 1 },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        return { vars = { card.ability.dollars } }
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            local glass_count = 0
            for _, scored_card in ipairs(context.scoring_hand) do
                if SMODS.has_enhancement(scored_card, 'm_glass') then
                    glass_count = glass_count + 1
                end
            end
            if glass_count > 0 then
                local earned = card.ability.dollars * glass_count
                G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + earned
                return {
                    dollars = earned,
                    func = function() -- This is for timing purposes, it runs after the dollar manipulation
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                G.GAME.dollar_buffer = 0
                                return true
                            end
                        }))
                    end
                }
            end
        end
    end
})
