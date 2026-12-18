SMODS.Joker {
    key = 'clarity',
    atlas = 'joker_atlas',
    pos = { x = 5, y = 1 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'generation', 'enhancements', 'tarot', 'scaling' },
    rarity = 1,
    cost = 6,
    enhancement_gate = 'm_wild',
    config = { extra = { start_wilds = 3, wild_cards = 3, wild_threshold = 0 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
        return { vars = { card.ability.extra.start_wilds,
                          card.ability.extra.wild_cards, 
                          card.ability.extra.wild_threshold
               } }
    end,
    
    calculate = function(self, card, context)      
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card, 'm_wild') then
                card.ability.extra.wild_cards = card.ability.extra.wild_cards - 1
                if card.ability.extra.wild_cards <= card.ability.extra.wild_threshold then
                    if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                        G.E_MANAGER:add_event(Event({
                            func = (function()
                                SMODS.add_card {
                                    set = 'Tarot',
                                    key_append = 'bke_insight',
                                }
                                G.GAME.consumeable_buffer = 0
                                return true
                            end)
                        }))    
                        card.ability.extra.wild_cards = card.ability.extra.start_wilds
                        return {
                            message = localize('k_plus_tarot'),
                            colour = G.C.SECONDARY_SET.Tarot
                        }
                    else  
                        card.ability.extra.wild_cards = card.ability.extra.start_wilds
                    end    
                end
            end
        end
    end    
}    
