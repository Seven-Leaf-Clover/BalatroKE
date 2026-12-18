SMODS.Tag:take_ownership("top_up", {
    atlas = 'tag_atlas',
    pos = { x = 0, y = 0 },
    min_ante = 1,
    in_pool = function()
        return (G.GAME.round_resets.ante <= 2)
    end,

    loc_vars = function(self, info_queue, tag)
        return { vars = {} }
    end,

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            tag:yep('+', G.C.PURPLE, function()
                -- Slots that are free, counting cards already promised by earlier tags
                local to_fill = G.consumeables.config.card_limit - #G.consumeables.cards - G.GAME.consumeable_buffer
                if to_fill > 0 then
                    -- Reserve these slots so other tags can't claim them
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + to_fill
                    for i = 1, to_fill do
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                SMODS.add_card({
                                    set = 'Tarot',
                                    area = G.consumeables,
                                    key_append = 'bke_top_up'
                                })
                                -- Release one reserved slot now that the card exists
                                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                                return true
                            end
                        }))
                    end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        end
    end
})
