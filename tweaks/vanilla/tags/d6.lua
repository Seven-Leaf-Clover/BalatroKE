SMODS.Tag:take_ownership("d_six", {
    in_pool = function()
        return (G.GAME.round_resets.ante >= 1 and G.GAME.round_resets.ante <= 4)
    end,
    
    apply = function(self, tag, context)
        if context.type == 'shop_start' then
            tag:yep('+', G.C.GREEN, function()
                G.GAME.current_round.free_rerolls = G.GAME.current_round.free_rerolls + 3
                calculate_reroll_cost(true)
                return true
            end)
            tag.triggered = true
            return true
        end
    end
})
