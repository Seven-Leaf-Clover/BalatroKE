SMODS.Joker {
    key = 'skip_stones',
    atlas = 'joker_atlas',
    pos = { x = 0, y = 2 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'enhancements', 'discard' },
    rarity = 1,
    cost = 5,
    enhancement_gate = 'm_stone',

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
    end,

    calculate = function(self, card, context)
        -- pre_discard fires once per discard action (not once per card),
        -- and not.hook ignores forced discards from The Hook boss blind
        if context.pre_discard and not context.hook then
            local stone_count = 0
            for _, discarded_card in ipairs(context.full_hand) do
                if not discarded_card.debuff
                    and SMODS.has_enhancement(discarded_card, 'm_stone') then
                    stone_count = stone_count + 1
                end
            end

            if stone_count > 0 then
                return {
                    message = localize('bke_swoosh'),
                    colour = G.C.RED,
                    func = function()
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                ease_discard(1)
                                return true
                            end
                        }))
                    end
                }
            end
        end
    end
}
