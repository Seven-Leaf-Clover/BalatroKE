SMODS.Joker:take_ownership('j_stone', {
    blueprint_compat = true,
    attributes = { 'hand_size', 'enhancements' },
    rarity = 1,
    cost = 5,
    enhancement_gate = 'm_stone',

    config = { extra = 0, gained = 0 },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        return { vars = { card.ability.gained or 0 } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and
            SMODS.has_enhancement(context.other_card, 'm_stone') then
            card.ability.gained = (card.ability.gained or 0) + 1
            G.hand:change_size(1)
            return {
                message = localize { type = 'variable', key = 'a_handsize', vars = { 1 } },
                colour = G.C.UI.TEXT_INACTIVE,
                message_card = card
            }
        end

        if context.setting_blind and not context.blueprint then
            local gained = card.ability.gained or 0
            if gained > 0 then
                G.hand:change_size(-gained)
                card.ability.gained = 0
                return {
                    message = localize { type = 'variable', key = 'a_handsize_minus', vars = { gained } },
                    colour = G.C.UI.TEXT_INACTIVE,
                    message_card = card
                }

            end
        end
    end,

    remove_from_deck = function(self, card, from_debuff)
        local gained = card.ability.gained or 0
        if gained > 0 then
            G.hand:change_size(-gained)
            card.ability.gained = 0
        end
    end
})
