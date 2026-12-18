SMODS.Joker:take_ownership('j_square', {
    blueprint_compat = false,
    perishable_compat = true,
    attributes = { 'economy', 'reroll', 'shop', 'passive' },
    config = { extra = { reroll_discount = 1, shop_slots = 1, expanded = false } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.reroll_discount, card.ability.extra.shop_slots } }
    end,
    
    calculate = function(self, card, context)
        -- First reroll of the shop: grow the shop
        if context.reroll_shop and not context.blueprint and not card.ability.extra.expanded then
            card.ability.extra.expanded = true
            change_shop_size(card.ability.extra.shop_slots) -- also fills the new slots with cards
        end
        if context.ending_shop and not context.blueprint and card.ability.extra.expanded then
            card.ability.extra.expanded = false
            G.GAME.shop.joker_max = G.GAME.shop.joker_max - card.ability.extra.shop_slots
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.reroll_cost = G.GAME.round_resets.reroll_cost - card.ability.extra.reroll_discount
        G.GAME.current_round.reroll_cost = math.max(0,
            G.GAME.current_round.reroll_cost - card.ability.extra.reroll_discount)
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.reroll_cost = G.GAME.round_resets.reroll_cost + card.ability.extra.reroll_discount
        G.GAME.current_round.reroll_cost = G.GAME.current_round.reroll_cost + card.ability.extra.reroll_discount
        -- If sold or debuffed while its extra slots are active, shrink the shop back
        if card.ability.extra.expanded then
            card.ability.extra.expanded = false
            change_shop_size(-card.ability.extra.shop_slots)
        end
    end,
})
