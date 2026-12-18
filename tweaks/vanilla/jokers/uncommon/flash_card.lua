SMODS.Joker:take_ownership('j_flash', {
    attributes = { 'xmult', 'scaling', 'shop', 'reroll' },
    config = { extra = { xmult = 1, xmult_gain = 0.1 } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult_gain, card.ability.extra.xmult } }
    end,
    
    calculate = function(self, card, context)
        if context.reroll_shop and not context.blueprint then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra, -- the table holding the value we're scaling
                ref_value = "xmult",            -- the value that grows
                scalar_value = "xmult_gain",    -- how much it grows by (read from ref_table)
            })
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult
            }
        end
    end
})
