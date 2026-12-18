-- Title Logo
SMODS.Atlas({
    key = 'balatro',
    prefix_config = {key = false},
    path = 'balatro.png',
    px = 333, py = 216
})

-- Splash Art Colours
local main_menu = Game.main_menu
function Game:main_menu(change_context)
    main_menu(self, change_context)

    
    local splash_args = {mid_flash = change_context == 'splash' and 1.6 or 0.}
    ease_value(splash_args, 'mid_flash', -(change_context == 'splash' and 1.6 or 0), nil, nil, nil, 4)

    G.SPLASH_BACK:define_draw_steps({{
        shader = 'splash',
        send = {
            {name = 'time', ref_table = G.TIMERS, ref_value = 'REAL_SHADER'},
            {name = 'vort_speed', val = 0.4},
            {name = 'colour_1', ref_table = G.C, ref_value = 'MONEY'},
            {name = 'colour_2', ref_table = G.C, ref_value = 'GREY'},
            {name = 'mid_flash', ref_table = splash_args, ref_value = 'mid_flash'},
            {name = 'vort_offset', val = 0},
        }
    }})
end
