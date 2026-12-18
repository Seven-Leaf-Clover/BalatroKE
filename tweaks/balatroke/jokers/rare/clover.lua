-- Rolls every effect in a random order and returns the name of the first one that succeeds.
-- Shuffling means no effect is favoured just because it is listed first.
-- Returns nil if nothing succeeds, so at most ONE effect can happen per area.
local function clover_pick_effect(card, effects, area)
    pseudoshuffle(effects, pseudoseed('bke_clover_order_' .. area))
    for _, effect in ipairs(effects) do
        if SMODS.pseudorandom_probability(card, 'bke_clover_' .. area .. '_' .. effect.name, 1, effect.odds) then
            return effect.name
        end
    end
    return nil
end

local function clover_has_consumable_room()
    return #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit
end

-- Creates a consumable of the given set (with the buffer handled so we never overfill the slots)
local function clover_create_consumable(set, key_append)
    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
    G.E_MANAGER:add_event(Event({
        func = function()
            SMODS.add_card {
                set = set,
                key_append = key_append
            }
            G.GAME.consumeable_buffer = 0
            return true
        end
    }))
end

SMODS.Joker {
    key = 'clover',
    atlas = 'joker_atlas',
    pos = { x = 5, y = 2 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'mult', 'chips', 'xmult', 'chance', 'generation', 'tarot', 'spectral', 'consumable', 'joker', 'joker_slot', 'economy', 'shop', 'reroll', 'booster', 'skip' },
    rarity = 3,
    cost = 9,
    config = {
        extra = {
            odds = 5,           -- the "1 in 5" effects
            rare_odds = 10,     -- the "1 in 10" effects
            mult = 25,
            chips = 120,
            xmult = 2.5,
            free_rerolls = 2,
            extra_packs = 2,
        }
    },
    calculate = function(self, card, context)
        local extra = card.ability.extra

        -- JOKER SCORING PHASE
        if context.joker_main then
            local effects = {
                { name = 'mult', odds = extra.odds },
                { name = 'chips', odds = extra.odds },
                { name = 'xmult', odds = extra.odds },
            }
            -- The Tarot effect only joins the roll if there is room
            if clover_has_consumable_room() then
                effects[#effects + 1] = { name = 'tarot', odds = extra.odds }
            end

            local result = clover_pick_effect(card, effects, 'scoring')

            -- These three keep the default "+25 Mult" style messages
            if result == 'mult' then
                return { mult = extra.mult }
            elseif result == 'chips' then
                return { chips = extra.chips }
            elseif result == 'xmult' then
                return { xmult = extra.xmult }
            elseif result == 'tarot' then
                clover_create_consumable('Tarot', 'bke_clover_tarot')
                return {
                    message = localize('bke_clover'),
                    colour = G.C.GREEN
                }
            end
        end

        -- BLIND SELECTED OR SKIPPED
        if context.setting_blind or context.skip_blind then
            local effects = {
                -- Negative, so it doesn't need Joker room
                { name = 'joker', odds = extra.rare_odds },
            }
            -- Tarot and Spectral only join the roll if there is room
            if clover_has_consumable_room() then
                effects[#effects + 1] = { name = 'spectral', odds = extra.odds }
                effects[#effects + 1] = { name = 'tarot', odds = extra.odds }
            end

            local result = clover_pick_effect(card, effects, 'blind')

            if result == 'spectral' then
                clover_create_consumable('Spectral', 'bke_clover_blind_spectral')
                return {
                    message = localize('bke_clover'),
                    colour = G.C.GREEN
                }
            elseif result == 'tarot' then
                clover_create_consumable('Tarot', 'bke_clover_blind_tarot')
                return {
                    message = localize('bke_clover'),
                    colour = G.C.GREEN
                }
            elseif result == 'joker' then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local new_joker = SMODS.add_card {
                            set = 'Joker',
                            rarity = 'Common',
                            edition = 'e_negative',
                            key_append = 'bke_clover_joker'
                        }
                        if new_joker.config.center.perishable_compat then
                            new_joker:add_sticker('perishable', true)
                        end    
                        return true
                    end
                }))
                return {
                    message = localize('bke_clover'),
                    colour = G.C.GREEN
                }
            end
        end

        -- ENTERING THE SHOP
        if context.starting_shop then
            local effects = {
                { name = 'rerolls', odds = extra.odds },
                { name = 'packs', odds = extra.odds },
                { name = 'voucher', odds = extra.rare_odds },
                { name = 'free_shop', odds = extra.rare_odds },
            }

            local result = clover_pick_effect(card, effects, 'shop')

            if result == 'rerolls' then
                -- Only touches this shop's rerolls (current_round), not the permanent amount
                G.GAME.current_round.free_rerolls = G.GAME.current_round.free_rerolls + extra.free_rerolls
                calculate_reroll_cost(true)
            elseif result == 'packs' then
                for _ = 1, extra.extra_packs do
                    SMODS.add_booster_to_shop()
                end
            elseif result == 'voucher' then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local voucher = SMODS.add_voucher_to_shop(nil, true)
                        if voucher then voucher.from_tag = true end -- same as the Voucher Tag
                        return true
                    end
                }))
            elseif result == 'free_shop' then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        -- Jokers and booster packs only, vouchers keep their price
                        for _, area in ipairs({ G.shop_jokers, G.shop_booster }) do
                            for _, shop_card in ipairs(area.cards) do
                                shop_card.ability.couponed = true
                                shop_card:set_cost()
                            end
                        end
                        return true
                    end
                }))
            end

            if result then
                return {
                    message = localize('bke_clover'),
                    colour = G.C.GREEN
                }
            end
        end
    end
}
