-- Uncommons

SMODS.Joker:take_ownership('j_space', { 
    cost = 8,
    config = {extra = 3}
})

SMODS.Joker:take_ownership('j_card_sharp', { 
    config = {extra = {Xmult = 2.5}}
})

SMODS.Joker:take_ownership('j_hack', { 
    cost = 7
})

SMODS.Joker:take_ownership('j_flower_pot', { 
    cost = 5
})

SMODS.Joker:take_ownership('j_rocket', { 
    config = {extra = {dollars = 2, increase = 2}}
})


SMODS.Joker:take_ownership('j_mime', { 
    cost = 6,
    in_pool = function(self, args)
     if G.playing_cards then
      for _, card in ipairs(G.playing_cards) do
       if SMODS.has_enhancement(card, 'm_gold') or SMODS.has_enhancement(card, 'm_steel') then
       return true
       end
      end
     end
    end,
})

SMODS.Joker:take_ownership('j_astronomer', { 
    in_pool = function()
        return (G.GAME.round_resets.ante >= 3)
    end,
})

SMODS.Joker:take_ownership('j_onyx_agate', { 
    config = {extra = 6}
})

SMODS.Joker:take_ownership('j_arrowhead', { 
    config = {extra = 40}
})
