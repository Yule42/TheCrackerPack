local cracker_mod_id = SMODS.current_mod and SMODS.current_mod.id

SMODS.current_mod.custom_collection_tabs = function()
    local deck_voucher_pool = G.P_CENTER_POOLS and G.P_CENTER_POOLS.DeckVoucher or {}
    local tally = { tally = 0, of = 0 }
    local active_mod_id = (G.ACTIVE_MOD_UI and G.ACTIVE_MOD_UI.id) or cracker_mod_id
    for _, center in ipairs(deck_voucher_pool) do
        if type(center) == 'table' and center.mod and center.mod.id == active_mod_id then
            tally.of = tally.of + 1
            if center.discovered then
                tally.tally = tally.tally + 1
            end
        end
    end
    if tally.of <= 0 then
        return {}
    end

    return {
        UIBox_button({
            button = 'your_collection_deckvouchers',
            label = { localize('b_cracker_deck_vouchers') },
            count = tally,
            minw = 5,
            id = 'your_collection_deckvouchers'
        })
    }
end

G.FUNCS.your_collection_deckvouchers = function(e)
    G.SETTINGS.paused = true
    G.FUNCS.overlay_menu {
        definition = create_UIBox_your_collection_deckvouchers(),
    }
end

-- this is so stupid please figure out a better way to do this eventually
local function cracker_card_collection_UIBox_raw(_pool, rows, args) -- copied from smods code, modified for deck vouchers.
    args = args or {}
    args.w_mod = args.w_mod or 1
    args.h_mod = args.h_mod or 1
    args.card_scale = args.card_scale or 1
    local deck_tables = {}
    local pool = {}

    if type(_pool) == 'table' then
        for _, center in ipairs(_pool) do
            if not G.ACTIVE_MOD_UI or center.mod == G.ACTIVE_MOD_UI then
                pool[#pool + 1] = center
            end
        end
    end

    G.your_collection = {}
    local cards_per_page = 0
    local row_totals = {}
    for j = 1, #rows do
        if cards_per_page >= #pool and args.collapse_single_page then
            rows[j] = nil
        else
            row_totals[j] = cards_per_page
            cards_per_page = cards_per_page + rows[j]
            G.your_collection[j] = CardArea(
                G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2,
                G.ROOM.T.h,
                (args.w_mod * rows[j] + 0.25) * G.CARD_W,
                args.h_mod * G.CARD_H,
                { card_limit = rows[j], type = args.area_type or 'title', highlight_limit = 0, collection = true }
            )
            table.insert(deck_tables, {
                n = G.UIT.R,
                config = { align = 'cm', padding = 0.07, no_fill = true },
                nodes = {
                    { n = G.UIT.O, config = { object = G.your_collection[j] } }
                }
            })
        end
    end

    local options = {}
    local total_pages = math.max(1, math.ceil(#pool / math.max(1, cards_per_page)))
    for i = 1, total_pages do
        options[#options + 1] = localize('k_page') .. ' ' .. tostring(i) .. '/' .. tostring(total_pages)
    end

    G.FUNCS.cracker_deckvoucher_collection_page = function(e)
        if not e or not e.cycle_config then return end
        for j = 1, #G.your_collection do
            for i = #G.your_collection[j].cards, 1, -1 do
                local c = G.your_collection[j]:remove_card(G.your_collection[j].cards[i])
                c:remove()
                c = nil
            end
        end
        for j = 1, #rows do
            for i = 1, rows[j] do
                local center = pool[i + row_totals[j] + (cards_per_page * (e.cycle_config.current_option - 1))]
                if not center then break end
                local card = Card(
                    G.your_collection[j].T.x + G.your_collection[j].T.w / 2,
                    G.your_collection[j].T.y,
                    G.CARD_W * args.card_scale,
                    G.CARD_H * args.card_scale,
                    G.P_CARDS.empty,
                    (args.center and G.P_CENTERS[args.center]) or center
                )
                if args.modify_card then args.modify_card(card, center, i, j) end
                if not args.no_materialize then card:start_materialize(nil, i > 1 or j > 1) end
                G.your_collection[j]:emplace(card)
            end
        end
        INIT_COLLECTION_CARD_ALERTS()
    end


    G.FUNCS.cracker_deckvoucher_collection_page({ cycle_config = { current_option = 1 } })

    return create_UIBox_generic_options({
        colour = G.ACTIVE_MOD_UI and ((G.ACTIVE_MOD_UI.ui_config or {}).collection_colour or (G.ACTIVE_MOD_UI.ui_config or {}).colour),
        bg_colour = G.ACTIVE_MOD_UI and ((G.ACTIVE_MOD_UI.ui_config or {}).collection_bg_colour or (G.ACTIVE_MOD_UI.ui_config or {}).bg_colour),
        back_colour = G.ACTIVE_MOD_UI and ((G.ACTIVE_MOD_UI.ui_config or {}).collection_back_colour or (G.ACTIVE_MOD_UI.ui_config or {}).back_colour),
        outline_colour = G.ACTIVE_MOD_UI and ((G.ACTIVE_MOD_UI.ui_config or {}).collection_outline_colour or (G.ACTIVE_MOD_UI.ui_config or {}).outline_colour),
        back_func = (args and args.back_func) or G.ACTIVE_MOD_UI and 'openModUI_' .. G.ACTIVE_MOD_UI.id or 'your_collection',
        snap_back = args.snap_back,
        infotip = args.infotip,
        contents = {
            { n = G.UIT.R, config = { align = 'cm', r = 0.1, colour = G.C.BLACK, emboss = 0.05 }, nodes = deck_tables },
            (not args.hide_single_page or cards_per_page < #pool) and {
                n = G.UIT.R,
                config = { align = 'cm' },
                nodes = {
                    create_option_cycle({
                        options = options,
                        w = 4.5,
                        cycle_shoulders = true,
                        opt_callback = 'cracker_deckvoucher_collection_page',
                        current_option = 1,
                        colour = G.ACTIVE_MOD_UI and (G.ACTIVE_MOD_UI.ui_config or {}).collection_option_cycle_colour or G.C.RED,
                        no_pips = true,
                        focus_args = { snap_to = true, nav = 'wide' }
                    })
                }
            } or nil,
        }
    })
end

create_UIBox_your_collection_deckvouchers = function()
    return cracker_card_collection_UIBox_raw(G.P_CENTER_POOLS.DeckVoucher, {4, 4}, {
        area_type = 'voucher',
        back_func = 'your_collection_other_gameobjects',
        modify_card = function(card, center, i, j)
            card.ability.order = i + (j - 1) * 4
        end,
    })
end

function G.UIDEF.view_cracker_destroyed_cards()
    local deck_tables = {}
    remove_nils(G.cracker_destroyed_cards.cards)
    G.VIEWING_DECK = true
    view_deck_unplayed_only = unplayed_only
    table.sort(G.cracker_destroyed_cards.cards, function(a, b) return a:get_nominal('suit') > b:get_nominal('suit') end)
    local SUITS = {}
    local suit_map = {}
    for i = #SMODS.Suit.obj_buffer, 1, -1 do
        SUITS[SMODS.Suit.obj_buffer[i]] = {}
        suit_map[#suit_map + 1] = SMODS.Suit.obj_buffer[i]
    end
    for k, v in ipairs(G.cracker_destroyed_cards.cards) do
        if v.base.suit then table.insert(SUITS[v.base.suit], v) end
    end
    local num_suits = 0
    for j = 1, #suit_map do
        if SUITS[suit_map[j]][1] then num_suits = num_suits + 1 end
    end

    local visible_suit = {}
    for j = 1, #suit_map do
        if SUITS[suit_map[j]][1] then
            table.insert(visible_suit, suit_map[j])
        end
    end

    for j = 1, #visible_suit do
        if (j >= 1 and j <= 4) or num_suits <= 4 then
            if SUITS[visible_suit[j]][1] then
                local view_deck = CardArea(
                    G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h,
                    6.5 * G.CARD_W,
                    (0.6) * G.CARD_H,
                    {
                        card_limit = #SUITS[visible_suit[j]],
                        type = 'title',
                        view_deck = true,
                        highlight_limit = 0,
                        card_w = G
                            .CARD_W * 0.7,
                        draw_layers = { 'card' },
                        negative_info = 'playing_card'
                    })
                table.insert(deck_tables,
                    {n = G.UIT.R, config = {align = "cm", padding = 0}, nodes = {
                        {n = G.UIT.O, config = {object = view_deck}}}}
                )
                for i = 1, #SUITS[visible_suit[j]] do
                    if SUITS[visible_suit[j]][i] then
                        local greyed, _scale = nil, 0.7
                        if unplayed_only and not ((SUITS[visible_suit[j]][i].area and SUITS[visible_suit[j]][i].area == G.deck) or SUITS[visible_suit[j]][i].ability.wheel_flipped) then
                            greyed = true
                        end
                        local copy = copy_card(SUITS[visible_suit[j]][i], nil, _scale)
                        copy.greyed = greyed
                        copy.T.x = view_deck.T.x + view_deck.T.w / 2
                        copy.T.y = view_deck.T.y

                        copy:hard_set_T()
                        view_deck:emplace(copy)
                    end
                end
            end
        end
    end

    if not next(deck_tables) then
        local view_deck = CardArea(
            G.ROOM.T.x + 0.2*G.ROOM.T.w/2,G.ROOM.T.h,
            6.5*G.CARD_W,
            0.6*G.CARD_H,
            {card_limit = 1, type = 'title', view_deck = true, highlight_limit = 0, card_w = G.CARD_W*0.7, draw_layers = {'card'}, negative_info = 'playing_card'})
        table.insert(
            deck_tables,
            {n=G.UIT.R, config={align = "cm", padding = 0}, nodes={
                {n=G.UIT.O, config={object = view_deck}}
            }}
        )
    end

    local flip_col = G.C.WHITE

    local suit_tallies = {}
    local mod_suit_tallies = {}
    for _, v in ipairs(suit_map) do
        suit_tallies[v] = 0
        mod_suit_tallies[v] = 0
    end
    local rank_tallies = {}
    local mod_rank_tallies = {}
    local rank_name_mapping = SMODS.Rank.obj_buffer
    for _, v in ipairs(rank_name_mapping) do
        rank_tallies[v] = 0
        mod_rank_tallies[v] = 0
    end
    local face_tally = 0
    local mod_face_tally = 0
    local num_tally = 0
    local mod_num_tally = 0
    local ace_tally = 0
    local mod_ace_tally = 0
    local wheel_flipped = 0

    for k, v in ipairs(G.cracker_destroyed_cards.cards) do
        if v.ability.name ~= 'Stone Card' and (not unplayed_only or ((v.area and v.area == G.deck) or v.ability.wheel_flipped)) then
            if v.ability.wheel_flipped and not (v.area and v.area == G.deck) and unplayed_only then wheel_flipped = wheel_flipped + 1 end
            local v_nr, v_ns = SMODS.has_no_rank(v), SMODS.has_no_suit(v)
            --For the suits
            if v.base.suit and not v_ns then suit_tallies[v.base.suit] = (suit_tallies[v.base.suit] or 0) + 1 end
            for kk, vv in pairs(mod_suit_tallies) do
                mod_suit_tallies[kk] = (vv or 0) + (v:is_suit(kk) and 1 or 0)
            end

            --for face cards/numbered cards/aces
            local card_id = v:get_id()
            if v.base.value and not v_nr then face_tally = face_tally + ((SMODS.Ranks[v.base.value].face) and 1 or 0) end
            mod_face_tally = mod_face_tally + (v:is_face() and 1 or 0)
            if v.base.value and not v_nr and not SMODS.Ranks[v.base.value].face and card_id ~= 14 then
                num_tally = num_tally + 1
                if not v.debuff then mod_num_tally = mod_num_tally + 1 end
            end
            if card_id == 14 then
                ace_tally = ace_tally + 1
                if not v.debuff then mod_ace_tally = mod_ace_tally + 1 end
            end

            --ranks
            if v.base.value and not v_nr then rank_tallies[v.base.value] = rank_tallies[v.base.value] + 1 end
            if v.base.value and not v_nr and not v.debuff then mod_rank_tallies[v.base.value] = mod_rank_tallies[v.base.value] + 1 end
        end
    end
    local modded = face_tally ~= mod_face_tally
    for kk, vv in pairs(mod_suit_tallies) do
        modded = modded or (vv ~= suit_tallies[kk])
        if modded then break end
    end

    if wheel_flipped > 0 then flip_col = mix_colours(G.C.FILTER, G.C.WHITE, 0.7) end

    local rank_cols = {}
    local temp_cols = {}

    for i = #rank_name_mapping, 1, -1 do
        if rank_tallies[rank_name_mapping[i]] ~= 0 or SMODS.add_to_pool(SMODS.Ranks[rank_name_mapping[i]], { suit = '' }) then
            local mod_delta = mod_rank_tallies[rank_name_mapping[i]] ~= rank_tallies[rank_name_mapping[i]]
            temp_cols[#temp_cols + 1] = {n = G.UIT.R, config = {align = "cm", padding = 0.07}, nodes = {
                {n = G.UIT.C, config = {align = "cm", r = 0.1, padding = 0.04, emboss = 0.04, minw = 0.5, colour = G.C.L_BLACK}, nodes = {
                    {n = G.UIT.T, config = {text = SMODS.Ranks[rank_name_mapping[i]].shorthand, colour = G.C.JOKER_GREY, scale = 0.35, shadow = true}},}},
                {n = G.UIT.C, config = {align = "cr", minw = 0.4}, nodes = {
                    mod_delta and {n = G.UIT.O, config = {
                            object = DynaText({
                                string = { { string = '' .. rank_tallies[rank_name_mapping[i]], colour = flip_col }, { string = '' .. mod_rank_tallies[rank_name_mapping[i]], colour = G.C.BLUE } },
                                colours = { G.C.RED }, scale = 0.4, y_offset = -2, silent = true, shadow = true, pop_in_rate = 10, pop_delay = 4
                            })}}
                    or {n = G.UIT.T, config = {text = rank_tallies[rank_name_mapping[i]], colour = flip_col, scale = 0.45, shadow = true } },}}}}

            if #temp_cols >= 13 then
                rank_cols[#rank_cols + 1] = {
                    n = G.UIT.C,
                    config = { align = "cm" },
                    nodes = temp_cols
                }
                temp_cols = {}
            end
        end
    end

    if #temp_cols > 0 then
        rank_cols[#rank_cols + 1] = {
            n = G.UIT.C,
            config = { align = "cm" },
            nodes = temp_cols
        }
    end

    local tally_ui = {
        -- base cards
        {n = G.UIT.R, config = {align = "cm", minh = 0.05, padding = 0.07}, nodes = {
            {n = G.UIT.O, config = {
                    object = DynaText({
                        string = {
                            { string = localize('k_base_cards'), colour = G.C.RED },
                            modded and { string = localize('k_effective'), colour = G.C.BLUE } or nil
                        },
                        colours = { G.C.RED }, silent = true, scale = 0.4, pop_in_rate = 10, pop_delay = 4
                    })
                }}}},
        -- aces, faces and numbered cards
        {n = G.UIT.R, config = {align = "cm", minh = 0.05, padding = 0.1}, nodes = {
            tally_sprite(
                { x = 1, y = 0 },
                { { string = '' .. ace_tally, colour = flip_col }, { string = '' .. mod_ace_tally, colour = G.C.BLUE } },
                { localize('k_aces') }
            ), --Aces
            tally_sprite(
                { x = 2, y = 0 },
                { { string = '' .. face_tally, colour = flip_col }, { string = '' .. mod_face_tally, colour = G.C.BLUE } },
                { localize('k_face_cards') }
            ), --Face
            tally_sprite(
                { x = 3, y = 0 },
                { { string = '' .. num_tally, colour = flip_col }, { string = '' .. mod_num_tally, colour = G.C.BLUE } },
                { localize('k_numbered_cards') }
            ), --Numbers
        }},
    }
    -- add suit tallies
    local hidden_suits = {}
    for _, suit in ipairs(suit_map) do
        if suit_tallies[suit] == 0 and SMODS.Suits[suit].in_pool and not SMODS.add_to_pool(SMODS.Suits[suit], {rank=''}) then
            hidden_suits[suit] = true
        end
    end
    local i = 1
    local num_suits_shown = 0
    for i = 1, #suit_map do
        if not hidden_suits[suit_map[i]] then
            num_suits_shown = num_suits_shown+1
        end
    end
    local suits_per_row = 2
    local n_nodes = {}
    local visible_suits = {}
    local temp_list = {}
    while i <= math.min(4, #visible_suit) do
        if not hidden_suits[visible_suit[i]] then
            table.insert(n_nodes, tally_sprite(
                SMODS.Suits[visible_suit[i]].ui_pos,
                {
                    { string = '' .. suit_tallies[visible_suit[i]], colour = flip_col },
                    { string = '' .. mod_suit_tallies[visible_suit[i]], colour = G.C.BLUE }
                },
                { localize(visible_suit[i], 'suits_plural') },
                visible_suit[i]
            ))
            table.insert(visible_suits, i)
        end
        if #n_nodes == suits_per_row then
            table.insert(temp_list, n_nodes)
            n_nodes = {}
        end
        i = i + 1
    end
    if #n_nodes > 0 then
        table.insert(temp_list, n_nodes)
    end

    local index = 0
    local second_temp_list = {}
    for _, v in ipairs(temp_list) do
        local n = {n = G.UIT.R, config = {align = "cm", minh = 0.05, padding = 0.05}, nodes = v}
        table.insert(tally_ui, n)
    end

    local suit_options = {}
    for i = 1, math.ceil(#visible_suit / 4) do
        table.insert(suit_options,
            localize('k_page') .. ' ' .. tostring(i) .. '/' .. tostring(math.ceil(#visible_suit / 4)))
    end

    local object = {n = G.UIT.ROOT, config = {align = "cm", colour = G.C.CLEAR}, nodes = {
        {n = G.UIT.R, config = {align = "cm", padding = 0.05}, nodes = {}},
        {n = G.UIT.R, config = {align = "cm"}, nodes = {
            {n = G.UIT.C, config = {align = "cm", minw = 1.5, minh = 2, r = 0.1, colour = G.C.BLACK, emboss = 0.05}, nodes = {
                {n = G.UIT.C, config = {align = "tm", padding = 0.1}, nodes = {
                    {n = G.UIT.R, config = {align = "cm", r = 0.1, colour = G.C.L_BLACK, emboss = 0.05, padding = 0.15}, nodes = {
                        {n = G.UIT.R, config = {align = "cm"}, nodes = {
                            {n = G.UIT.O, config = {
                                    object = DynaText({ string = G.GAME.selected_back.loc_name, colours = {G.C.WHITE}, bump = true, rotate = true, shadow = true, scale = 0.6 - string.len(G.GAME.selected_back.loc_name) * 0.01 })
                                }},
                        }},
                        {n = G.UIT.R, config = {align = "cm", r = 0.1, padding = 0.1, minw = 2.5, minh = 1.3, colour = G.C.WHITE, emboss = 0.05}, nodes = {
                            {n = G.UIT.O, config = {
                                    object = UIBox {
                                        definition = G.GAME.selected_back:generate_UI(nil, 0.7, 0.5, G.GAME.challenge), config = {offset = { x = 0, y = 0 } }
                                    }
                                }}
                        }}
                    }},
                    {n = G.UIT.R, config = {align = "cm", r = 0.1, outline_colour = G.C.L_BLACK, line_emboss = 0.05, outline = 1.5}, nodes = tally_ui}
                }},
                {n = G.UIT.C, config = {align = "cm"}, nodes = rank_cols},
                {n = G.UIT.B, config = {w = 0.1, h = 0.1}},
            }},
            {n = G.UIT.B, config = {w = 0.2, h = 0.1}},
            {n = G.UIT.C, config = {align = "cm", padding = 0.1, r = 0.1, colour = G.C.BLACK, emboss = 0.05}, nodes = deck_tables}
        }},
        #visible_suit > 4 and {n = G.UIT.R, config = {align = "cm", padding = 0 }, nodes = {
            create_option_cycle({
                options = suit_options,
                w = 4.5,
                cycle_shoulders = true,
                opt_callback =
                'your_suits_page',
                focus_args = { snap_to = true, nav = 'wide' },
                current_option = 1,
                colour = G.C.RED,
                no_pips = true,
            })
        }} or nil,
        {n = G.UIT.R, config = {align = "cm", padding = 0}, nodes = {
            modded and {n = G.UIT.R, config = {align = "cm"}, nodes = {
                {n = G.UIT.C, config = {padding = 0.3, r = 0.1, colour = mix_colours(G.C.BLUE, G.C.WHITE, 0.7)}, nodes = {}},
                {n = G.UIT.T, config = {text = ' ' .. localize('ph_deck_preview_effective'), colour = G.C.WHITE, scale = 0.3}},}}
            or nil,
            wheel_flipped > 0 and {n = G.UIT.R, config = {align = "cm"}, nodes = {
                {n = G.UIT.C, config = {padding = 0.3, r = 0.1, colour = flip_col}, nodes = {}},
                {n = G.UIT.T, config = {
                        text = ' ' .. (wheel_flipped > 1 and
                            localize { type = 'variable', key = 'deck_preview_wheel_plural', vars = { wheel_flipped } } or
                            localize { type = 'variable', key = 'deck_preview_wheel_singular', vars = { wheel_flipped } }),
                        colour = G.C.WHITE, scale = 0.3
                    }},}}
            or nil,}}}}
    local t = {n = G.UIT.ROOT, config = {align = "cm", minw = 3, padding = 0.1, r = 0.1, colour = G.C.CLEAR}, nodes = {
        {n = G.UIT.O, config = {
                id = 'suit_list',
                object = UIBox {
                    definition = object, config = {offset = { x = 0, y = 0 }, align = 'cm'}
                }
            }}}}
    return t
end
