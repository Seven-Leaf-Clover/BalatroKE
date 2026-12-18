SMODS.Joker:take_ownership('j_acrobat', { 
    attributes = { 'xmult', 'discard', 'hands' },
    cost = 7,
    config = { extra = { xmult = 2, primed = false } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,
    
    calculate = function(self, card, context)
        -- A discard happened: remember it
        if context.discard and not context.blueprint and not card.ability.extra.primed then
            card.ability.extra.primed = true
            local eval = function(card) return card.ability.extra.primed and not G.RESET_JIGGLES end
            juice_card_until(card, eval, true)
        end

        -- Hand is scoring: give the X Mult if we were primed by a discard
        if context.joker_main and card.ability.extra.primed then
            return {
                xmult = card.ability.extra.xmult
            }
        end

        -- After the hand is done: reset
        if context.after and not context.blueprint then
            card.ability.extra.primed = false
        end

        -- Safety reset at the start of each blind
        if context.setting_blind and not context.blueprint then
            card.ability.extra.primed = false
        end
    end
})
