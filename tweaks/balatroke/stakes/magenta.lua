SMODS.Stake {
    name = "Magenta Stake",
    key = "magenta",
    unlocked_stake = 'gold',
    applied_stakes = { "orange" },
    above_stake = 'orange',
    prefix_config = {above_stake = {mod = false}, applied_stakes = {mod = false}},
    loc_vars = function(self, info_queue)
        info_queue[#info_queue + 1] = { key = 'eternal', set = 'Other' }
        return { vars = {} }
    end,
    modifiers = function()
        G.GAME.modifiers.magenta_big_button = true
    end,
    calculate = function(self, context)
        if context.setting_blind and not context.blind.boss then
            if G.GAME.magenta_eternal then
               BalatroKE.random_eternal(card)
               G.GAME.magenta_eternal = false
            else
                G.GAME.magenta_eternal = true
            end
        end

        if context.skip_blind or (context.setting_blind and context.blind.boss) then
            G.GAME.magenta_eternal = false
        end
    end, 
    colour = HEX('c75985'),
    shiny = false,
    pos = { x = 1, y = 0 },
    sticker_pos = { x = 1, y = 0 },
    atlas = 'stake_atlas',
    sticker_atlas = 'stake_sticker_atlas'
}

SMODS.Stake:take_ownership('gold', {
    applied_stakes = {'bke_magenta'},
    above_stake = 'bke_magenta'
},true)
