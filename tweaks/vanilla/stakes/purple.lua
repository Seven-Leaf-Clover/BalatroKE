SMODS.Stake:take_ownership('stake_purple', {          
    modifiers = function()
        G.GAME.modifiers.scaling = (G.GAME.modifiers.scaling or 1) + 0.7
    end,    
})
