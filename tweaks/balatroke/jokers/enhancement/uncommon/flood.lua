SMODS.Joker {
    key = 'flood',
    atlas = 'joker_atlas',
    pos = { x = 1, y = 0 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'hand_size', 'full_deck', 'enhancements' },
    rarity = 2,
    cost = 7,
    enhancement_gate = 'm_bonus',
    config = { extra = { h_size = 1, cards_needed = 4, applied = 0 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_bonus
        local bonus_tally = 0
        if G.playing_cards then
            for _, playing_card in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(playing_card, 'm_bonus') then bonus_tally = bonus_tally + 1 end
            end
        end
        return {
            vars = {
                card.ability.extra.h_size,
                card.ability.extra.cards_needed,
                card.ability.extra.h_size * math.floor(bonus_tally / card.ability.extra.cards_needed)
            }
        }
    end,
    
    add_to_deck = function(self, card, from_debuff)
        local bonus_tally = 0
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_bonus') then bonus_tally = bonus_tally + 1 end
        end
        local new_size = card.ability.extra.h_size * math.floor(bonus_tally / card.ability.extra.cards_needed)
        G.hand:change_size(new_size - card.ability.extra.applied)
        card.ability.extra.applied = new_size
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.hand:change_size(-card.ability.extra.applied)
        card.ability.extra.applied = 0
    end,
    
    update = function(self, card, dt)
        -- Only runs the check while the Joker is actually active in your Jokers
        if card.added_to_deck and G.playing_cards then
            local bonus_tally = 0
            for _, playing_card in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(playing_card, 'm_bonus') then bonus_tally = bonus_tally + 1 end
            end
            local new_size = card.ability.extra.h_size * math.floor(bonus_tally / card.ability.extra.cards_needed)
            if new_size ~= card.ability.extra.applied then
                G.hand:change_size(new_size - card.ability.extra.applied)
                card.ability.extra.applied = new_size
            end
        end
    end
}
