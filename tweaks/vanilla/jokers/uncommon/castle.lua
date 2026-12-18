SMODS.Joker:take_ownership('j_castle', { 
    blueprint_compat = false,
    perishable_compat = true,
    attributes = { 'suit', 'debuff', 'passive' },
    config = { extra = { suit_1 = 'Spades', suit_2 = 'Hearts' } },
    
    loc_vars = function(self, info_queue, card)
        local s1, s2 = card.ability.extra.suit_1, card.ability.extra.suit_2
        return {
            vars = {
                localize(s1, 'suits_plural'),
                localize(s2, 'suits_plural'),
                colours = { G.C.SUITS[s1], G.C.SUITS[s2] }
            }
        }
    end,
    
    -- Runs when the Joker is created: pick the first pair of suits
    set_ability = function(self, card, initial, delay_sprites)
        local suits = { 'Spades', 'Hearts', 'Clubs', 'Diamonds' }
        local first, first_index = pseudorandom_element(suits, 'suit_ward_first')
        table.remove(suits, first_index)
        card.ability.extra.suit_1 = first
        card.ability.extra.suit_2 = pseudorandom_element(suits, 'suit_ward_second')
    end,
    
    calculate = function(self, card, context)
        -- Protect cards of the chosen suits from being debuffed
        if context.debuff_card and context.debuff_card.playing_card then
            if context.debuff_card:is_suit(card.ability.extra.suit_1, true) or
                context.debuff_card:is_suit(card.ability.extra.suit_2, true) then
                return { prevent_debuff = true }
            end
        end
        -- Choose a new pair of suits at the end of every round (can be the same ones again)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            local suits = { 'Spades', 'Hearts', 'Clubs', 'Diamonds' }
            local first, first_index = pseudorandom_element(suits, 'suit_ward_first')
            table.remove(suits, first_index)
            card.ability.extra.suit_1 = first
            card.ability.extra.suit_2 = pseudorandom_element(suits, 'suit_ward_second')
            return {
                message = localize('k_reset'),
                colour = G.C.BLUE
            }
        end
    end,
    
    -- Re-check debuffs when the Joker enters/leaves your Jokers mid-blind
    add_to_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                if G.GAME.blind then
                    for _, playing_card in ipairs(G.playing_cards or {}) do
                        G.GAME.blind:debuff_card(playing_card)
                    end
                end
                return true
            end
        }))
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                if G.GAME.blind then
                    for _, playing_card in ipairs(G.playing_cards or {}) do
                        G.GAME.blind:debuff_card(playing_card)
                    end
                end
                return true
            end
        }))
    end
})
