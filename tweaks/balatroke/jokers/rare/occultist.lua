SMODS.Joker {
    key = 'occultist',
    atlas = 'joker_atlas',
    pos = { x = 6, y = 2 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'tarot', 'spectral', 'shop', 'consumable', 'passive' },
    rarity = 3,
    cost = 9,
    
    calculate = function(self, card, context)
        local fortune_teller_initial_stock =
            G.GAME.tarot_shop_initial_stock
            and (G.GAME.current_round.reroll_count or 0) == 0
            and #SMODS.find_card('j_fortune_teller') > 0

        if context.create_shop_card and not context.blueprint
            and (context.set == 'Tarot' or fortune_teller_initial_stock) then
            return {
                shop_create_flags = {
                    set = 'Spectral',
                    key = false,
                    soulable = false,
                    key_append = 'bke_occultist',
                }
            }
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        -- Only when actually acquired (not re-enabled after a debuff) and while a shop exists
        if from_debuff or not G.shop_jokers or not G.shop_jokers.cards then return end

        G.E_MANAGER:add_event(Event({
            func = function()
                -- Loop backwards because we remove cards from the list as we go
                for i = #G.shop_jokers.cards, 1, -1 do
                    local shop_card = G.shop_jokers.cards[i]
                    if shop_card.ability.set == 'Tarot' then
                        local new_card = SMODS.create_card {
                            set = 'Spectral',
                            area = G.shop_jokers,
                            key = false,
                            soulable = false,
                            key_append = 'bke_occultist',
                        }
                        create_shop_card_ui(new_card, 'Spectral', G.shop_jokers)
                        shop_card:remove()
                        G.shop_jokers:emplace(new_card)
                    end
                end
                return true
            end
        }))
    end
}
