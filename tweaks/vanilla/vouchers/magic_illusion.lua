SMODS.Voucher:take_ownership('magic_trick', {
    in_pool = function()
        return (G.GAME.round_resets.ante >= 2)
    end,
    
    calculate = function(self, card, context)
        if context.modify_shop_card and
            (context.card.ability.set == 'Enhanced' or context.card.ability.set == 'Default')
            and G.playing_cards and #G.playing_cards > 0 then
            local source = pseudorandom_element(G.playing_cards, 'magic_trick_deck_copy')
            SMODS.copy_card(source, { new_card = context.card, playing_card = false })
            context.card:set_cost()
        end
    end
})

SMODS.Voucher:take_ownership('illusion', {
    calculate = function(self, card, context)
        if context.modify_shop_card and
            (context.card.ability.set == 'Enhanced' or context.card.ability.set == 'Default') then
            local shop_card = context.card

            -- Edition (30% chance), only if the copy has none
            if not shop_card.edition
                and pseudorandom('magic_illusion_edition_poll') > 0.7 then
                shop_card:set_edition(SMODS.poll_edition { key = 'magic_illusion_edition', no_negative = true, guaranteed = true })
            end

            -- Seal (30% chance), only if the copy has none
            if not shop_card.seal
                and pseudorandom('magic_illusion_seal_poll') > 0.7 then
                shop_card:set_seal(SMODS.poll_seal { key = 'magic_illusion_seal', guaranteed = true })
            end

            shop_card:set_cost()
        end
    end
})
