SMODS.Joker:take_ownership('j_to_the_moon', {
    blueprint_compat = true,
    eternal_compat = false,
    attributes = { 'economy', 'on_sell' },
    cost = 7,
    config = { extra = 0 },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.v_seed_money
        info_queue[#info_queue + 1] = G.P_CENTERS.v_money_tree
        return {
            vars = {
                localize { type = 'name_text', set = 'Voucher', key = 'v_seed_money' },
                localize { type = 'name_text', set = 'Voucher', key = 'v_money_tree' },
            }
        }
    end,
    
    calculate = function(self, card, context)
        if context.selling_self and G.GAME.blind and G.GAME.blind.in_blind then
            -- Pick which voucher to redeem
            local voucher_key
            if not G.GAME.used_vouchers.v_seed_money then
                voucher_key = 'v_seed_money'
            elseif not G.GAME.used_vouchers.v_money_tree then
                voucher_key = 'v_money_tree'
            end

            -- Already own both, so nothing to redeem
            if not voucher_key then
                return { message = localize('bke_on_moon'),
                         colour = G.C.MONEY              
                }
            end

            -- Redeem silently: mark it as owned and apply its interest cap directly
            G.GAME.used_vouchers[voucher_key] = true
            G.GAME.interest_cap = G.P_CENTERS[voucher_key].config.extra

            return {
                message = localize { type = 'name_text', set = 'Voucher', key = voucher_key },
                colour = G.C.MONEY,
                sound = 'coin1'
            }
        end
    end
})
