SMODS.Joker:take_ownership('ceremonial', {
    blueprint_compat = false,
    perishable_compat = true,
    attributes = { 'destroy_card', 'generation', 'tarot', 'consumable', 'position', 'skip' },
    cost = 5,
    config = {},
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_consumable', set = 'Edition', config = { extra = 1 } }
    end,
    
    calculate = function(self, card, context)
        if (context.setting_blind or context.skip_blind) and not context.blueprint then
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    my_pos = i
                    break
                end
            end
            local sliced_card = my_pos and G.jokers.cards[my_pos + 1]
            if sliced_card and not SMODS.is_eternal(sliced_card, card) and not sliced_card.getting_sliced then
                sliced_card.getting_sliced = true
                G.GAME.joker_buffer = G.GAME.joker_buffer - 1

                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.GAME.joker_buffer = 0
                        card:juice_up(0.8, 0.8)
                        sliced_card:start_dissolve({ HEX("57ecab") }, nil, 1.6)
                        play_sound('slice1', 0.96 + math.random() * 0.08)
                        SMODS.add_card {
                            set = 'Tarot',
                            edition = 'e_negative',
                            key_append = 'bke_ceremonial'
                        }
                        return true
                    end
                }))
                return {
                    message = localize('k_plus_tarot'),
                    colour = G.C.DARK_EDITION,
                    no_juice = true
                }
            end
        end
    end,
})
