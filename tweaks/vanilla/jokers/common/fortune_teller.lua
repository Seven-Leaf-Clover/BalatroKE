SMODS.Joker:take_ownership('j_fortune_teller', {
    blueprint_compat = false,
    attributes = { 'shop', 'tarot', 'consumable', 'passive' },
    rarity = 2,

    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,

    add_to_deck = function(self, card, from_debuff)
        -- If acquired outside the shop, enable the effect for the next shop.
        if G.STATE ~= G.STATES.SHOP then
            G.GAME.tarot_shop_initial_stock = true
        end
    end,

    remove_from_deck = function(self, card, from_debuff)
        if #SMODS.find_card('j_tarot_shop') == 0 then
            G.GAME.tarot_shop_initial_stock = false
        end
    end,

    calculate = function(self, card, context)
        local set = context.set
        local is_playing_card =
            set == 'Base'
            or set == 'Enhanced'
            or set == 'playing_card'
            or set == 'Default'
        local is_consumable = set and SMODS.ConsumableTypes[set]

        if context.create_shop_card
            and G.GAME.tarot_shop_initial_stock
            and (set == 'Joker' or is_consumable or is_playing_card) then
            return {
                shop_create_flags = {
                    set = 'Tarot',
                    key = false,
                    key_append = 'bke_fortune_teller',
                },
            }
        end

        -- Re-enable the effect for the next shop after leaving this one.
        if context.ending_shop and not context.blueprint then
            G.GAME.tarot_shop_initial_stock = true
        end
    end,
})

-- Clear the flag before reroll card generation.
local reroll_shop_ref = G.FUNCS.reroll_shop
G.FUNCS.reroll_shop = function(e)
    if G.GAME and G.GAME.tarot_shop_initial_stock then
        G.GAME.tarot_shop_initial_stock = false
    end
    return reroll_shop_ref(e)
end
