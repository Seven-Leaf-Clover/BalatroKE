-- Double Feature
local double_feature_key = 'j_' .. SMODS.current_mod.prefix .. '_double_feature'

-- Finds the upgrade of a voucher (the voucher whose `requires` includes it)
local function get_voucher_upgrade(voucher_key)
    for _, voucher in ipairs(G.P_CENTER_POOLS.Voucher) do
        if voucher.requires then
            local needs_bought = false
            local others_met = true
            for _, req in ipairs(voucher.requires) do
                if req == voucher_key then
                    needs_bought = true
                elseif not G.GAME.used_vouchers[req] then
                    others_met = false
                end
            end
            if needs_bought and others_met then
                return voucher.key
            end
        end
    end
    return nil
end

SMODS.Joker {
    key = 'double_feature',
    atlas = 'joker_atlas',
    pos = { x = 4, y = 2 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'economy', 'shop', 'passive' },
    rarity = 3,
    cost = 9,
    config = { extra = { dollars = 5 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,

    calculate = function(self, card, context)
        if context.buying_card and not context.blueprint
            and context.card.ability.set == 'Voucher' then

            local bought_card = context.card
            local upgrade_key = get_voucher_upgrade(bought_card.config.center.key)

            -- Already an upgrade (or nothing upgrades it): do nothing
            if upgrade_key and not G.GAME.used_vouchers[upgrade_key] then
                G.E_MANAGER:add_event(Event({
                    blocking = false,
                    blockable = false,
                    func = function()
                        -- Wait for the bought voucher's redemption to finish
                        if not bought_card.REMOVED
                            or G.STATE == G.STATES.SMODS_REDEEM_VOUCHER then
                            return false
                        end

                        -- Re-check in case something else redeemed it meanwhile
                        if not G.GAME.used_vouchers[upgrade_key] then
                            local upgrade_card = SMODS.create_card {
                                set = 'Voucher',
                                key = upgrade_key,
                                area = G.hand,
                                key_append = 'bke_double_feature',
                            }
                            G.hand:emplace(upgrade_card)
                            upgrade_card.cost = 0
                            G.STATE = G.STATES.SHOP
                            G.FUNCS.use_card({
                                config = { ref_table = upgrade_card }
                            })
                        end
                        return true
                    end
                }))
            end
        end
    end,

    add_to_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                for _, other_card in pairs(G.I.CARD) do
                    if other_card.set_cost then
                        other_card:set_cost()
                    end
                end
                return true
            end
        }))
    end,

    remove_from_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                for _, other_card in pairs(G.I.CARD) do
                    if other_card.set_cost then
                        other_card:set_cost()
                    end
                end
                return true
            end
        }))
    end
}

local double_feature_set_cost_value_ref = Card.set_cost_value
function Card:set_cost_value(...)
    local ret = double_feature_set_cost_value_ref(self, ...)
    local jokers = SMODS.find_card(double_feature_key)
    if self.ability.set == 'Voucher' and jokers[1] then
        self.cost = self.cost + jokers[1].ability.extra.dollars
    end
    return ret
end
