-- Picks two different random suits and stores them on the card
local function pick_loyalty_suits(card)
    local pool = { 'Spades', 'Hearts', 'Clubs', 'Diamonds' }
    local first, index = pseudorandom_element(pool, 'loyalty_suit_1')
    table.remove(pool, index)
    card.ability.extra.suit1 = first
    card.ability.extra.suit2 = pseudorandom_element(pool, 'loyalty_suit_2')
end

-- Makes sure the card has all the values this Joker needs
local function ensure_loyalty_state(card)
    if type(card.ability.extra) ~= 'table' then
        card.ability.extra = {}
    end
    local extra = card.ability.extra
    if extra.valid == nil then extra.valid = true end
    if extra.pending == nil then extra.pending = false end
    if not extra.suit1 or not extra.suit2 then
        pick_loyalty_suits(card)
    end
end

SMODS.Joker:take_ownership('j_loyalty_card', {
    attributes = { 'suit', 'shop', 'generation' },
    cost = 6,
    config = { extra = { suit1 = 'Spades', suit2 = 'Hearts', valid = true, pending = false, Xmult = 4, every = 5, remaining = "5 remaining" } },
    
    loc_vars = function(self, info_queue, card)
        ensure_loyalty_state(card)
        local suit1 = card.ability.extra.suit1
        local suit2 = card.ability.extra.suit2
        return {
            vars = {
                localize(suit1, 'suits_plural'),
                localize(suit2, 'suits_plural'),
                colours = { G.C.SUITS[suit1], G.C.SUITS[suit2] }
            }
        }
    end,
    
    add_to_deck = function(self, card, from_debuff)
        ensure_loyalty_state(card)
        -- If we're already in a blind, start juicing right away
        if not from_debuff and G.GAME.blind and G.GAME.blind.in_blind then
            local eval = function()
                return card.ability.extra.valid and G.GAME.blind and G.GAME.blind.in_blind and not G.RESET_JIGGLES
            end
            juice_card_until(card, eval, true)
        end
    end,
    
    calculate = function(self, card, context)
        ensure_loyalty_state(card) -- must stay the very first line

        -- First hand of the blind is drawn: juice while the effect is still active
        if context.first_hand_drawn and not context.blueprint then
            local eval = function()
                return card.ability.extra.valid and not G.RESET_JIGGLES
            end
            juice_card_until(card, eval, true)
        end

        -- Check every scoring card: any other suit ruins it for this round
        if context.before and not context.blueprint and card.ability.extra.valid then
            for _, scored_card in ipairs(context.scoring_hand) do
                if not (scored_card:is_suit(card.ability.extra.suit1) or scored_card:is_suit(card.ability.extra.suit2)) then
                    card.ability.extra.valid = false
                    return {
                        message = localize('bke_failed'),
                        colour = G.C.RED
                    }
                end
            end
        end

        -- Blind defeated: reward if clean, then new suits for the next round
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            local earned = card.ability.extra.valid
            card.ability.extra.valid = true
            pick_loyalty_suits(card)
            if earned then
                card.ability.extra.pending = true
                return {
                    message = localize('bke_loyal'),
                    colour = G.C.GREEN
                }
            end
        end

        -- Shop opens: add the voucher
        if context.starting_shop and card.ability.extra.pending then
            return {
                message = localize('bke_plus_voucher'),
                colour = G.C.FILTER,
                func = function() -- This is for timing purposes, everything here runs after the message
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_voucher_to_shop(nil, true) -- true = only for this shop
                            return true
                        end
                    }))
                end
            }
        end

        -- Shop closes: the original card clears the reward
        if context.ending_shop and not context.blueprint then
            card.ability.extra.pending = false
        end
    end
})
