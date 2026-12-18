-- Tag creation
local function matador_poll_tag(seed)
    local pool = get_current_pool('Tag')
    local tag_key = pseudorandom_element(pool, pseudoseed(seed))
    local attempt = 0

    while tag_key == 'UNAVAILABLE' do
        attempt = attempt + 1
        tag_key = pseudorandom_element(pool, pseudoseed(seed .. '_retry' .. attempt))
    end

    return Tag(tag_key)
end

local function matador_add_tag(tag, silent)
    G.E_MANAGER:add_event(Event({
        func = function()
            add_tag(tag)
            if not silent then
                play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
            end
            return true
        end
    }))
end

SMODS.Joker:take_ownership('j_matador', {
    attributes = { 'xblindsize', 'boss_blind', 'generation', 'tag' },
    config = { extra = { xblind = 1.5, tags = 2 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xblind, card.ability.extra.tags } }
    end,

    calculate = function(self, card, context)
        -- Increase the Boss Blind's chip requirement when it is selected
        if context.setting_blind and not context.blueprint and context.blind.boss then
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.blind.chips = G.GAME.blind.chips * card.ability.extra.xblind
                    G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
                    G.HUD_blind:get_UIE_by_ID("HUD_blind_count"):juice_up()
                    card:juice_up(0.8, 0.8)
                    return true
                end
            }))
            return {
                message = localize('bke_matador'),
                colour = G.C.RED
            }
        end
        -- Give Tags when the Boss Blind is beaten
        if context.end_of_round and context.game_over == false and context.main_eval
            and context.beat_boss then
            for i = 1, card.ability.extra.tags do
                local seed = 'matador_tag_' .. G.GAME.round_resets.ante .. '_' .. i
                matador_add_tag(matador_poll_tag(seed), i > 1)
            end
            return {
                message = '+' .. card.ability.extra.tags .. ' Tags',
                colour = G.C.FILTER
            }
        end
    end,
})
