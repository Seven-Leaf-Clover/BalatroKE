SMODS.Joker {
    key = 'big_ear',
    atlas = 'joker_atlas',
    pos = { x = 3, y = 1 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements', 'planet', 'consumable', 'generation', 'hand_type', 'space' },
    rarity = 1,
    cost = 6,
    enhancement_gate = 'm_steel',

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.individual and context.cardarea == G.hand
            and SMODS.has_enhancement(context.other_card, 'm_steel') then

            -- Debuffed Steel cards should show a message when they can't trigger
            -- but for some reason that doesn't work on this joker
            -- maybe because it's end of round. Leaving this here in case anyone wants to fix it.
            if context.other_card.debuff then
                return {
                    message = localize('k_debuffed'),
                    colour = G.C.RED
                }
            end

            if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                -- Find the Planet card matching the last played poker hand
                local _planet = nil
                for _, planet_center in pairs(G.P_CENTER_POOLS.Planet) do
                    if planet_center.config.hand_type == G.GAME.last_hand_played then
                        _planet = planet_center.key
                        break
                    end
                end

                if _planet then
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            SMODS.add_card({
                                set = 'Planet',
                                key = _planet,
                                area = G.consumeables,
                                key_append = 'bke_big_ear',
                            })
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                    return {
                        message = localize('k_plus_planet'),
                        colour = G.C.SECONDARY_SET.Planet
                    }
                end
            end
        end
    end
}
