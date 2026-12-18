SMODS.Joker {
    key = 'ninth_pocket',
    atlas = 'joker_atlas',
    pos = { x = 5, y = 0 },
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements', 'full_deck', 'consumable', 'consumable_slot' },
    rarity = 1,
    cost = 6,
    enhancement_gate = 'm_wild',
    config = { extra = { wilds = 2, slots = 1, applied = 0 } },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
        local wild_tally = 0
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_wild') then wild_tally = wild_tally + 1 end
        end
        return {
            vars = {
                card.ability.extra.slots,
                card.ability.extra.wilds,
                math.floor(wild_tally / card.ability.extra.wilds) * card.ability.extra.slots
            }
        }
    end,
    
    add_to_deck = function(self, card, from_debuff)
        -- Reset first so copies of this Joker don't inherit slots they never applied
        card.ability.extra.applied = 0
        self:sync_slots(card)
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.consumeables:change_size(-card.ability.extra.applied)
        card.ability.extra.applied = 0
    end,
    
    update = function(self, card, dt)
        if card.added_to_deck and G.playing_cards then
            self:sync_slots(card)
        end
    end,
    
    -- Helper: compares the slots we should give with the ones already given
    sync_slots = function(self, card)
        local wild_tally = 0
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_wild') then wild_tally = wild_tally + 1 end
        end
        local target = math.floor(wild_tally / card.ability.extra.wilds) * card.ability.extra.slots
        local difference = target - card.ability.extra.applied
        if difference ~= 0 then
            G.consumeables:change_size(difference)
            card.ability.extra.applied = target
        end
    end
}
