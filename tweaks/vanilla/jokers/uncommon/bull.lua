SMODS.Joker:take_ownership('j_bull', {
    blueprint_compat = false,
    attributes = { 'boss_blind', 'hand_type' },
    cost = 6,
    config = { extra = 2 },
    
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    
    calculate = function(self, card, context)
        if context.press_play and not context.blueprint
            and G.GAME.blind and G.GAME.blind.boss and not G.GAME.blind.disabled then
            local hands = evaluate_poker_hand(G.hand.highlighted)
            if next(hands['Straight']) then
                G.GAME.blind:disable()
                play_sound('timpani')
                return {
                    message = localize('bke_bull'),
                    colour = G.C.BLACK
                }
            end
        end
    end
})
