SMODS.Joker:take_ownership('j_wee', {
    blueprint_compat = false,
    perishable_compat = true,
    attributes = { 'shop', 'joker', 'passive' },
    config = { extra = { rate = 0.5 } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { (1 - card.ability.extra.rate) * 100 } }
    end,
    -- Empty on purpose: this stops the vanilla Wee Joker chip scaling from running
    calculate = function(self, card, context)
    end,
    
    add_to_deck = function(self, card, from_debuff)
        G.GAME.joker_rate = G.GAME.joker_rate * card.ability.extra.rate
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.joker_rate = G.GAME.joker_rate / card.ability.extra.rate
    end,
})
