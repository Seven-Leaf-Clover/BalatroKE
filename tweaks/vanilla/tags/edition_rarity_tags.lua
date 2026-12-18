local DISCOUNT = 0.75 -- each tag keeps 75% of the price (25% off)

-- Removes Eternal / Perishable / Rental (and modded stickers) from a Joker.
-- Eternal is kept on the all_eternal challenge, like in your old files.
function BalatroKE.strip_stickers(card)
    for key in pairs(SMODS.Stickers) do
        local keep = key == "eternal" and G.GAME.modifiers.all_eternal
        if card.ability[key] and not keep then
            card:remove_sticker(key)
        end
    end
    card:set_cost() -- Rental forces the price to $1, so recalculate it
end

-- Takes 25% off the card's CURRENT price and remembers it as a fixed dollar amount
function BalatroKE.add_tag_discount(card)
    card:set_cost() -- make sure card.cost is up to date (edition cost, earlier discounts)
    local before = card.cost
    if before <= 0 then return end -- already free (Coupon Tag, etc.)
    local after = math.max(1, math.floor(before * DISCOUNT))
    card.ability.bke_tag_offset = (card.ability.bke_tag_offset or 0) + (after - before)
    card:set_cost()
end

-- Post-hook: runs after vanilla has calculated the price, then subtracts the stored discounts
local set_cost_ref = Card.set_cost
function Card:set_cost(...)
    local ret = set_cost_ref(self, ...)
    local offset = self.ability and self.ability.bke_tag_offset
    if offset and self.cost > 0 then
        self.cost = math.max(1, self.cost + offset)
    end
    return ret
end

-- Creates the Joker for Uncommon/Rare tags
local function create_tag_joker(context, rarity, key_append)
    local card = SMODS.create_card {
        set = "Joker",
        rarity = rarity,
        area = context.area,
        key_append = key_append, -- same seed keys as vanilla ("uta" / "rta")
    }
    BalatroKE.strip_stickers(card)
    create_shop_card_ui(card, "Joker", context.area)
    card.states.visible = false
    return card
end

-- Builds the apply function shared by Foil, Holographic, Polychrome and Negative
local function edition_apply(edition_key)
    return function(self, tag, context)
        if context.type ~= "store_joker_modify" or tag.triggered then return end
        local card = context.card
        if card.edition or card.temp_edition or card.ability.set ~= "Joker" then return end

        local lock = tag.ID
        G.CONTROLLER.locks[lock] = true
        card.temp_edition = true
        BalatroKE.strip_stickers(card)
        tag:yep("+", G.C.DARK_EDITION, function()
            card.temp_edition = nil
            card:set_edition(edition_key, true)
            BalatroKE.add_tag_discount(card)
            G.CONTROLLER.locks[lock] = nil
            return true
        end)
        tag.triggered = true
        return true
    end
end

-- Uncommon
SMODS.Tag:take_ownership("uncommon", {
    in_pool = function(self, args)
        local ante = G.GAME.round_resets.ante
        return ante >= 1 and ante <= 4
    end,
    apply = function(self, tag, context)
        if context.type ~= "store_joker_create" or tag.triggered then return end
        tag.triggered = true
        local card = create_tag_joker(context, "Uncommon", "uta")
        tag:yep("+", G.C.GREEN, function()
            card:start_materialize()
            BalatroKE.add_tag_discount(card)
            return true
        end)
        return card
    end
})

-- Rare
SMODS.Tag:take_ownership("rare", {
    in_pool = function(self, args)
        local ante = G.GAME.round_resets.ante
        return ante >= 4 and ante <= 6 and G.P_CENTERS["j_blueprint"].discovered
    end,
    apply = function(self, tag, context)
        if context.type ~= "store_joker_create" or tag.triggered then return end
        tag.triggered = true

        -- Count the different Rares the player owns, so the tag can't run out of Jokers to make
        local owned, owned_count = {}, 0
        for _, joker in ipairs(G.jokers.cards) do
            local center = joker.config.center
            if center.rarity == 3 and not owned[center.key] then
                owned[center.key] = true
                owned_count = owned_count + 1
            end
        end

        if #G.P_JOKER_RARITY_POOLS[3] > owned_count then
            local card = create_tag_joker(context, "Rare", "rta")
            tag:yep("+", G.C.RED, function()
                card:start_materialize()
                BalatroKE.add_tag_discount(card)
                return true
            end)
            return card
        else
            tag:nope()
        end
    end
})

-- Holographic
SMODS.Tag:take_ownership("holo", {
    in_pool = function(self, args)
        return G.GAME.round_resets.ante <= 2 and G.P_CENTERS["e_holo"].discovered
    end,
    apply = edition_apply("e_holo"),
})

-- Foil, Polychrome and Negative keep their vanilla availability
SMODS.Tag:take_ownership("polychrome", {
    in_pool = function(self, args)
        return G.GAME.round_resets.ante <= 3 and G.P_CENTERS["e_polychrome"].discovered
    end,
    apply = edition_apply("e_polychrome"),
})

SMODS.Tag:take_ownership("foil", {
    in_pool = function(self, args)
        local ante = G.GAME.round_resets.ante
        return ante >= 4 and ante <= 6 and G.P_CENTERS["e_foil"].discovered
    end,
    apply = edition_apply("e_foil"),
})

SMODS.Tag:take_ownership("negative", { apply = edition_apply("e_negative") })
