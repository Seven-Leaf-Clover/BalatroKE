---Registers a list of items in a custom order
---@param items table
---@param path string
function BalatroKE.file_loader(items, path)
    for i = 1, #items do
        SMODS.load_file(path .. "/" .. items[i] .. ".lua")()
    end
end

-- Weight Modification
SMODS.current_mod.optional_features = {
    object_weights = true,
}

-- Juice Up and Flip for Cards
function BalatroKE.juice_flip(used_tarot)
    G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.4,
        func = function()
            play_sound('tarot1')
            used_tarot:juice_up(0.3, 0.5)
            return true
        end
    }))
    for i = 1, #G.hand.cards do
        local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.15,
            func = function()
                G.hand.cards[i]:flip(); play_sound('card1', percent); G.hand.cards[i]:juice_up(0.3, 0.3); return true
            end
        }))
    end
end

-- Apply Eternal Sticker to a random Joker
-- Ignores Jokers created after this is called and Jokers being destroyed
function BalatroKE.random_eternal(card)
    -- Snapshot: only Jokers that exist right now
    local existing_jokers = {}
    for _, joker in ipairs(G.jokers.cards) do
        existing_jokers[#existing_jokers + 1] = joker
    end

    G.E_MANAGER:add_event(Event({
        trigger = 'after', delay = 0.7,
        func = function()
            -- Re-check the snapshot, since things may have changed
            local available_jokers = {}
            for _, joker in ipairs(existing_jokers) do
                if not joker.ability.perishable
                    and not joker.ability.eternal
                    and not joker.getting_sliced 
                    and not joker.REMOVED       
                    and joker.config.center.eternal_compat ~= false then
                    available_jokers[#available_jokers + 1] = joker
                end
            end

            local joker = pseudorandom_element(available_jokers, pseudoseed('bke_eternal'))
            if joker then
                joker:add_sticker('eternal', true)
                joker:juice_up()
                play_sound('tarot1')
            end
            return true
        end
    }))
end 

-- Magenta Stake Select Button Feedback
local MAGENTA = HEX('C75985')

--- Searches only inside one panel, so each blind finds its own button
local function find_by_id(node, id)
    if node.config and node.config.id == id then return node end
    for _, child in pairs(node.children or {}) do
        local found = find_by_id(child, id)
        if found then return found end
    end
end

local function big_blind_feedback_active()
    local states = G.GAME.round_resets.blind_states
    return G.GAME.modifiers.magenta_big_button
        and states.Small == 'Defeated'
        and states.Big ~= 'Defeated'
        and states.Big ~= 'Skipped'
end

local original_handler = G.FUNCS.blind_choice_handler

G.FUNCS.blind_choice_handler = function(e)
    original_handler(e)

    if e.config.id ~= 'Big' or not big_blind_feedback_active() then return end

    local select_button = find_by_id(e, 'select_blind_button')
    if not select_button then return end

    local is_run_info = e.config.ref_table and e.config.ref_table.run_info

    -- Run Info label has no 'button', so only require it on the select screen
    if is_run_info or select_button.config.button == 'select_blind' then
        select_button.config.colour = MAGENTA
    end
end

-- Disable hard-coded vanilla Joker behavior when taking owenership
local custom_owned = {
    j_glass = true,
    j_ticket = true,
    j_stone = true,
    j_steel_joker = true,
    j_drivers_license = true,
    j_midas_mask = true,
    j_acrobat = true,
    j_dusk = true,
    j_castle = true,
    j_fortune_teller = true,
    j_seance = true,
    j_bull = true,
    j_flash = true,
    j_trousers = true,
    j_ceremonial = true,
    j_matador = true,
    j_marble = true,
    j_wee = true,
    j_reserved_parking = true,
    j_square = true,
    j_loyalty_card = true,
    j_hit_the_road = true,
    j_idol = true,
}

local card_calculate_joker_ref = Card.calculate_joker
function Card:calculate_joker(context)
    local key = self.config and self.config.center_key
    if not (key and custom_owned[key] and self.ability) then
        return card_calculate_joker_ref(self, context)
    end

    local original_name = self.ability.name
    self.ability.name = '__custom_' .. key .. '__'

    local success, result = xpcall(function()
        return card_calculate_joker_ref(self, context)
    end, debug.traceback)

    self.ability.name = original_name

    if not success then
        error(result)
    end
    return result
end

-- Increase Cost of Enhanced and Sealed Playing Cards by +1 and +3 respectively
local card_set_cost_ref = Card.set_cost
function Card:set_cost(...)
    local ret = card_set_cost_ref(self, ...)

    local bump = 0
    if next(SMODS.get_enhancements(self)) then bump = bump + 1 end -- any enhancement
    if self.seal then bump = bump + 3 end                          -- any seal

    -- Skip free, couponed, or rental cards so they keep their special prices
    if bump > 0 and self.cost > 0 and not self.ability.couponed and not self.ability.rental then
        self.extra_cost = (self.extra_cost or 0) + bump
        self.cost = math.max(1, math.floor((self.base_cost + self.extra_cost + 0.5) *
            (100 - (G.GAME.discount_percent or 0)) / 100))
        self.sell_cost = math.max(1, math.floor(self.cost / 2)) + (self.ability.extra_value or 0)
        self.sell_cost_label = self.facing == 'back' and '?' or self.sell_cost
    end

    return ret
end
