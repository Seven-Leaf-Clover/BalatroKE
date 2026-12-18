SMODS.Tag:take_ownership("meteor", {
    config = { type = 'immediate' },
    in_pool = function()
        return (G.GAME.round_resets.ante >= 1 and G.GAME.round_resets.ante <= 2)
    end,

    loc_vars = function() return {} end,

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            tag:yep('+', G.C.SECONDARY_SET.Planet, function()
                return true
            end)
            
            local available_hands = {}
            local random_hands = {}
            for _, k in ipairs(G.handlist) do
                local v = G.GAME.hands[k]
                if v.visible then
                    available_hands[#available_hands + 1] = k
                end
            end

            -- Keep a backup for when the pool runs out
            local starting_hands = {}
            for i = 1, #available_hands do
                starting_hands[i] = available_hands[i]
            end

            for i = 1, 5 do
                if #available_hands == 0 then
                    for j = 1, #starting_hands do
                        available_hands[j] = starting_hands[j]
                    end
                end

                local random_hand = pseudorandom_element(available_hands, pseudoseed('bke_ftl')) or "High Card"
                table.insert(random_hands, random_hand)

                for j = #available_hands, 1, -1 do
                    if available_hands[j] == random_hand then
                        table.remove(available_hands, j)
                    end
                end
            end

            local levels = 1
            update_hand_text({sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3}, {
                handname = localize('bke_meteor'),
                chips = "...",
                mult = "...",
                level = "..."
            })

            for i = 1, #random_hands do
                level_up_hand(nil, random_hands[i], true, levels)
            end

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    play_sound('tarot1')
                    G.TAROT_INTERRUPT_PULSE = true
                    return true
                end
            }))

            update_hand_text({delay = 0}, {mult = "+", StatusText = true})

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.9,
                func = function()
                    play_sound('tarot1')
                    return true
                end
            }))

            update_hand_text({delay = 0}, {chips = "+", StatusText = true})

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.9,
                func = function()
                    play_sound('tarot1')
                    G.TAROT_INTERRUPT_PULSE = nil
                    return true
                end
            }))

            update_hand_text({sound = 'button', volume = 0.7, pitch = 0.9, delay = 0}, {level = "+" .. levels})
            delay(1.3)
            update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
            tag.triggered = true
            return true
        end
    end,
})
