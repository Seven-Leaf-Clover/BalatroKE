-- Picks one card from the deck and stores it on the Joker itself
local function choose_idol_card(card)
    local valid_cards = {}
    for _, playing_card in ipairs(G.playing_cards or {}) do
        if not SMODS.has_no_suit(playing_card) and not SMODS.has_no_rank(playing_card) then
            valid_cards[#valid_cards + 1] = playing_card
        end
    end
    local chosen_card = pseudorandom_element(valid_cards, 'permanent_idol' .. G.GAME.round_resets.ante)
    if chosen_card then
        card.ability.extra.idol_rank = chosen_card.base.value
        card.ability.extra.idol_suit = chosen_card.base.suit
        card.ability.extra.idol_id = chosen_card.base.id
        card.ability.extra.chosen = true
    end
end

-- Tag Creation
local function idol_poll_tag(seed)
    local pool = get_current_pool('Tag')
    local tag_key = pseudorandom_element(pool, pseudoseed(seed))
    local attempt = 0

    while tag_key == 'UNAVAILABLE' do
        attempt = attempt + 1
        tag_key = pseudorandom_element(pool, pseudoseed(seed .. '_retry' .. attempt))
    end

    local tag = Tag(tag_key)

    return tag
end

local function idol_add_tag(tag)
    G.E_MANAGER:add_event(Event({
        func = function()
            add_tag(tag)
            play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
            return true
        end
    }))
end

SMODS.Joker:take_ownership('j_idol', { 
    attributes = { 'suit', 'rank', 'generation', 'tag' },
    cost = 5,
    config = { extra = { xmult = 2, idol_rank = 'Ace', idol_suit = 'Spades', idol_id = 14, chosen = false } },
    
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                localize(card.ability.extra.idol_rank, 'ranks'),
                localize(card.ability.extra.idol_suit, 'suits_plural'),
                colours = { G.C.SUITS[card.ability.extra.idol_suit] }
            }
        }
    end,
    
    set_ability = function(self, card, initial, delay_sprites)
        if initial and not card.ability.extra.chosen and G.playing_cards and G.GAME and G.GAME.round_resets then
            choose_idol_card(card)
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        if not from_debuff and not card.ability.extra.chosen then
            choose_idol_card(card)
        end
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and card.ability.extra.chosen and
            context.other_card:get_id() == card.ability.extra.idol_id and
            context.other_card:is_suit(card.ability.extra.idol_suit) then
            local seed = 'bke_the_idol_' ..
            G.GAME.round_resets.ante .. '_' .. tostring(context.other_card.ID)

            idol_add_tag(idol_poll_tag(seed))
            
            return {
                message = localize('bke_plus_tag'),
                colour = G.C.DARK_EDITION,
                message_card = card
            }
        end
        
        if context.end_of_round and context.game_over == false 
            and context.main_eval and not context.blueprint then
            choose_idol_card(card)
        end
    end,
})
