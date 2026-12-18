SMODS.Tag:take_ownership('charm', {
    config = { packs = 3 },
    
    in_pool = function()
        return (G.GAME.round_resets.ante >= 4 and G.GAME.round_resets.ante <= 7)
    end,
    
    loc_vars = function(self, info_queue, tag)
        info_queue[#info_queue + 1] = G.P_CENTERS.p_arcana_normal_1
        return { vars = { tag.config.packs } }
    end,
    
    apply = function(self, tag, context)
        if context.type == 'voucher_add' and G.GAME.shop then
            tag:yep('+', G.C.PURPLE, function()
                if G.shop_booster then
                    G.shop_booster.config.card_limit = G.shop_booster.config.card_limit + tag.config.packs
                    local pack_keys = { 'p_arcana_normal_1', 'p_arcana_normal_2', 'p_arcana_normal_3', 'p_arcana_normal_4' }
                    for _ = 1, tag.config.packs do
                        local key = pseudorandom_element(pack_keys, pseudoseed('charm_tag_pack'))
                        local booster = Card(
                            G.shop_booster.T.x + G.shop_booster.T.w / 2, G.shop_booster.T.y,
                            G.CARD_W * 1.27, G.CARD_H * 1.27,
                            G.P_CARDS.empty, G.P_CENTERS[key],
                            { bypass_discovery_center = true, bypass_discovery_ui = true }
                        )
                        create_shop_card_ui(booster, 'Booster', G.shop_booster)
                        booster.ability.booster_pos = #G.shop_booster.cards + 1
                        G.shop_booster:emplace(booster)
                        booster:juice_up()
                    end
                end
                return true
            end)
            tag.triggered = true
            return true
        end
    end
})
