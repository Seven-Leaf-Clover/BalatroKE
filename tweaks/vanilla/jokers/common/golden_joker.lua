SMODS.Joker:take_ownership('j_golden', {
    blueprint_compat = true,
    attributes = { 'economy', 'skip' },
    cost = 5,
    config = { extra = { dollars = 3 } },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,
    
    calculate = function(self, card, context)
        if context.setting_blind then
            return {
                dollars = card.ability.extra.dollars
            }
        end

        if context.skip_blind then
            return {
                dollars = card.ability.extra.dollars
            }
        end
    end,
    
    -- Removes the old "earn $4 at end of round" payout
    calc_dollar_bonus = function(self, card)
        return nil
    end,
})
