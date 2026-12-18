SMODS.Joker:take_ownership('j_dusk', {
    attributes = { 'retrigger', 'discard', 'hands' },
    cost = 6,
    config = { extra = 1, repetitions = 1, active = false },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.repetitions } }
    end,
    
    calculate = function(self, card, context)
        -- Using your last discard arms the Joker
        if context.pre_discard and not context.blueprint and not context.hook
            and G.GAME.current_round.discards_left == 1 and not card.ability.active then
            card.ability.active = true
            local eval = function(c) return c.ability.active and not G.RESET_JIGGLES end
            juice_card_until(card, eval, true)
            return {
                message = localize('k_active_ex')
            }
        end

        -- Retrigger all played cards while armed
        if context.repetition and context.cardarea == G.play and card.ability.active then
            return {
                repetitions = card.ability.repetitions
            }
        end

        -- Disarm once that hand has finished scoring
        if context.after and not context.blueprint and card.ability.active then
            card.ability.active = false
        end

        -- Safety reset for the next round
        if context.setting_blind and not context.blueprint and card.ability.active then
            card.ability.active = false
        end
    end,
})
