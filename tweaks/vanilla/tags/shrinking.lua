SMODS.Tag:take_ownership('standard', {
    min_ante = 4,
    config = { percent = 70 },
    
    loc_vars = function(self, info_queue, tag)
        return { vars = { tag.config.percent } }
    end,
    
    apply = function(self, tag, context)
        -- Fires right before the game picks what each shop card will be
        if context.type == 'store_joker_create' and not tag.triggered then
            local factor = 1 - tag.config.percent / 100
            -- Must change the rate NOW, not inside the yep event, or the first cards are already picked
            G.GAME.joker_rate = G.GAME.joker_rate * factor
            G.GAME.joker_rate_tag_factor = (G.GAME.joker_rate_tag_factor or 1) * factor
            tag:yep('+', G.C.SECONDARY_SET.Spectral, function()
                return true
            end)
            tag.triggered = true
            -- No return value: the shop still creates its own card normally
        end
    end
})

-- Removes the extra slots when you leave the shop, so it only lasts one shop
SMODS.current_mod.calculate = function(self, context)
    if context.ending_shop and (G.GAME.joker_rate_tag_factor or 1) ~= 1 then
        G.GAME.joker_rate = G.GAME.joker_rate / G.GAME.joker_rate_tag_factor
        G.GAME.joker_rate_tag_factor = 1
    end
end
