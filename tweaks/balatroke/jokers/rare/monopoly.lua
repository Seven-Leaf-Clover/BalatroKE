-- True when a shop area has no cards left in it.
-- `ignore` (optional) is a card to leave out of the count, e.g. a pack that is being opened.
local function area_is_empty(area, ignore)
    if not area or not area.cards then return true end
    for _, c in ipairs(area.cards) do
        if c ~= ignore then return false end
    end
    return true
end

-- True when every shop area (cards, vouchers, packs) is empty
local function shop_is_empty(ignore)
    return area_is_empty(G.shop_jokers, ignore)
        and area_is_empty(G.shop_vouchers, ignore)
        and area_is_empty(G.shop_booster, ignore)
end

SMODS.Joker {
    key = 'monopoly',
    atlas = 'joker_atlas',
    pos = { x = 2, y = 2 },
    pixel_size = { h = 71 },
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    attributes = { 'xmult', 'shop' },
    rarity = 3,
    cost = 8,
    config = { extra = { xmult = 3, active = false } },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.xmult,
                localize {
                    type = 'variable',
                    key = (card.ability.extra.active and 'bke_poly_active' or 'bke_poly_inactive'),
                    vars = {}
                }
            }
        }
    end,

    calculate = function(self, card, context)
        -- Jiggle while in the shop and the shop hasn't been emptied yet
	if (context.starting_shop or context.buying_self) and not context.blueprint then
    	    local eval = function(card)
                return G.shop and not card.REMOVED and not card.ability.extra.active
    	    end
    	    juice_card_until(card, eval, true)
	end
        -- Turn on: the last thing bought was a card, a pack, or the shop is empty as you leave
        if not context.blueprint and not card.ability.extra.active then
            local emptied = false

            if context.buying_card and shop_is_empty() then
                emptied = true
            elseif context.open_booster and G.shop and shop_is_empty(context.card) then
                emptied = true -- a pack was opened from the shop and nothing else is left
            elseif context.ending_shop and shop_is_empty() then
                emptied = true -- safety net for anything that didn't trigger the contexts above
            end

            if emptied then
                card.ability.extra.active = true
                return {
                    message = localize('bke_full'),
                    colour = G.C.MULT
                }
            end
        end

        if context.end_of_round
            and context.game_over == false
            and context.main_eval
            and context.beat_boss
            and not context.blueprint
            and card.ability.extra.active
        then
            card.ability.extra.active = false
            return {
                message = localize('bke_empty'),
                colour = G.C.MULT
            }
        end

        if context.joker_main and card.ability.extra.active then
            return { xmult = card.ability.extra.xmult }
        end
    end
}
