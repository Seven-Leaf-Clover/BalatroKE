-- Tag Creation
local function raffle_poll_tag(seed)
    local pool = get_current_pool('Tag')
    local tag_key = pseudorandom_element(pool, pseudoseed(seed))
    local attempt = 0

    while tag_key == 'UNAVAILABLE' do
        attempt = attempt + 1
        tag_key = pseudorandom_element(pool, pseudoseed(seed .. '_retry' .. attempt))
    end

    return Tag(tag_key)
end

local function raffle_add_tag(tag)
    G.E_MANAGER:add_event(Event({
        func = function()
            add_tag(tag)
            -- play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
            play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
            return true
        end
    }))
end

-- Keep a reference to Lucky's original calculate so the vanilla effects still run
local lucky_calculate_ref = G.P_CENTERS.m_lucky.calculate

SMODS.Enhancement:take_ownership('m_lucky', {
    calculate = function(self, card, context)
        local ret, retrigger
        if lucky_calculate_ref then
            ret, retrigger = lucky_calculate_ref(self, card, context)
        end

        if context.main_scoring and context.cardarea == G.play then
            -- Raffle Card: chance to create a Tag
            for _, raffle in ipairs(SMODS.find_card('j_bke_raffle_card')) do
                if SMODS.pseudorandom_probability(raffle, 'bke_raff', 1, raffle.ability.extra.odds) then
                    card.lucky_trigger = true -- Lucky Cat counts this as a Lucky trigger
                    local seed = 'bke_raffle_card_' .. G.GAME.round_resets.ante .. '_' .. tostring(card.ID)

                    raffle_add_tag(raffle_poll_tag(seed))
                    SMODS.calculate_effect({
                        message = localize('bke_plus_tag'),
                        colour = G.C.DARK_EDITION,
                    }, raffle)    
                end
            end

            -- Lucky joker: chance to create Deja Vu
            for _, lucky_joker in ipairs(SMODS.find_card('j_bke_lucky')) do
                if SMODS.pseudorandom_probability(lucky_joker, 'bke_deja', 1, lucky_joker.ability.extra.odds) and
                    #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                    card.lucky_trigger = true
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1

                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card {
                                set = 'Spectral',
                                key = 'c_deja_vu',
                                key_append = 'bke_deja_vu',
                            }
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                    SMODS.calculate_effect({
                        message = localize('k_plus_spectral'),
                        colour = G.C.SECONDARY_SET.Spectral,
                    }, lucky_joker)
                end
            end
        end

        return ret, retrigger
    end
}, true)
