-- Booster Pack Tags trigger on shop start
local shop_start_pack_tags = {
    tag_buffoon = true,
    tag_charm = true,
    tag_ethereal = true,
    tag_standard = true,
}

local pack_tag_watching = false -- only one watcher can exist at a time

local function start_pack_tag_watcher()
    if pack_tag_watching then return end
    pack_tag_watching = true
    local ready_at = nil

    G.E_MANAGER:add_event(Event({
        blocking = false,   -- never hold up the rest of the event queue
        blockable = false,
        func = function()
            -- Left the shop: stop watching, leftover tags trigger at the next Blind select
            if not G.shop then
                pack_tag_watching = false
                return true
            end

            -- Wait until we are back in the shop with no pack open
            if G.STATE ~= G.STATES.SHOP or G.booster_pack then
                ready_at = nil
                return false
            end

            -- Wait while any tag is still mid-trigger (its animation hasn't finished)
            for _, tag in ipairs(G.GAME.tags) do
                if tag.triggered then
                    ready_at = nil
                    return false
                end
            end

            -- Short pause so the shop has settled before the next pack
            ready_at = ready_at or (G.TIMERS.REAL + 0.6)
            if G.TIMERS.REAL < ready_at then return false end

            -- Open the next waiting pack tag, if any
            for _, tag in ipairs(G.GAME.tags) do
                if shop_start_pack_tags[tag.key] then
                    if tag:apply_to_run({ type = 'new_blind_choice' }) then
                        ready_at = nil
                        return false -- keep watching for the next one
                    end
                end
            end

            -- None left
            pack_tag_watching = false
            return true
        end
    }))
end

local tag_apply_to_run_ref = Tag.apply_to_run
function Tag:apply_to_run(_context)
    if _context.type == 'shop_start' and shop_start_pack_tags[self.key] then
        -- shop_start runs for every tag at once, so only the first pack tag may start
        if G.GAME.pack_tag_shop_round == G.GAME.round then return end
        local ret = tag_apply_to_run_ref(self, { type = 'new_blind_choice' })
        if ret then
            G.GAME.pack_tag_shop_round = G.GAME.round
            start_pack_tag_watcher() -- opens the rest one at a time
        end
        return ret
    end
    return tag_apply_to_run_ref(self, _context)
end

-- Immediate Tags trigger during blind and at shop start
local round_start_tags = {
    tag_economy = true,
    tag_orbital = true,
    tag_skip = true,
    tag_top_up = true,
    tag_garbage = true,
    tag_handy = true,
    tag_meteor = true,
}

local tag_apply_to_run_ref2 = Tag.apply_to_run
function Tag:apply_to_run(_context)
    if round_start_tags[self.key] and not self.triggered then
        if _context.type == 'immediate' then
            local skipping = G.CONTROLLER and G.CONTROLLER.locks and G.CONTROLLER.locks.skip_blind
            local in_blind = G.GAME.blind and G.GAME.blind.in_blind and G.STATE ~= G.STATES.ROUND_EVAL
            if skipping or in_blind then
                return tag_apply_to_run_ref2(self, _context) -- skips and mid-blind creation stay instant
            end
            return -- otherwise wait for the next trigger point
        elseif _context.type == 'round_start_bonus' or _context.type == 'shop_start' then
            return tag_apply_to_run_ref2(self, { type = 'immediate' })
        end
    end

    return tag_apply_to_run_ref2(self, _context)
end
