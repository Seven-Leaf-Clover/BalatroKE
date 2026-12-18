SMODS.Joker:take_ownership('j_seance', {
    blueprint_compat = false,
    cost = 7,
    
    add_to_deck = function(self, card, from_debuff)
	G.GAME.spectral_rate = G.GAME.spectral_rate + 2.7
    end,

    remove_from_deck = function(self, card, from_debuff)
	G.GAME.spectral_rate = G.GAME.spectral_rate - 2.7
    end
})
