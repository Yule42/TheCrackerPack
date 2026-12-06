Cracker.vanilla_food = {
    j_gros_michel = true,
    j_ice_cream = true,
    j_cavendish = true,
    j_turtle_bean = true,
    j_diet_cola = true,
    j_popcorn = true,
    j_ramen = true,
    j_selzer = true,
    j_egg = true,
}

-- Initialize pool of food jokers if it doesn't exist already, which may be created by other mods.
-- Any joker can add itself to this pool by adding pools = { Food = true } to its code
-- Credits to Cryptid for the idea and Paperback for this code
if not SMODS.ObjectTypes.Food then
    SMODS.ObjectType {
        key = 'Food',
        default = 'j_joker',
        cards = copy_table(Cracker.vanilla_food)
    }
end

SMODS.ObjectType {
    key = 'DeckVoucher',
    default = 'v_pw_erratic',
    cards = {}
}

Cracker.money_tags = Cracker.money_tags or {}

Cracker.money_tags.tag_investment = true
Cracker.money_tags.tag_handy = true
Cracker.money_tags.tag_garbage = true
Cracker.money_tags.tag_skip = true
Cracker.money_tags.tag_economy = true
Cracker.money_tags.tag_cracker_rocket = true
Cracker.money_tags.tag_cracker_crystal = true

Cracker.immutable_food = Cracker.immutable_food or {}

Cracker.immutable_food.j_cracker_alcoholicsoda = true

function Cracker.mostplayedhand() -- Balatro doesn't update G.GAME.current_round.most_played_poker_hand so
    local _hand, _tally = 'High Card', 0
    for _, handname in ipairs(G.handlist) do
        if SMODS.is_poker_hand_visible(handname) and G.GAME.hands[handname].played > _tally then
            _hand = handname
            _tally = G.GAME.hands[handname].played
        end
    end
    return _hand
end

function Cracker.get_non_stone_enhancements()
    local pool = {}
    for i, key in ipairs(get_current_pool('Enhanced')) do
        if key ~= "UNAVAILABLE" and not G.P_CENTERS[key].overrides_base_rank then
            pool[#pool + 1] = key
        end
    end
    return pool
end

function Cracker.is_in_consumeables(key)
    for _, card in ipairs(G.consumeables.cards) do
        if card.config.center_key == key then
            return true
        end
    end
    return false
end

function Cracker.is_adjacent_joker(joker, other_joker)
    if joker and other_joker and G.jokers then
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i] == joker then
                if other_joker == G.jokers.cards[i + 1] or other_joker == G.jokers.cards[i - 1] then
                    return true
                end
            end
        end
    end
    return false
end

function Cracker.is_adjacent_to_freezer(self)
    if self and G.jokers then
        for _, joker in ipairs(G.jokers.cards) do
            if joker.config.center.key == 'j_cracker_freezer' then
                if Cracker.is_adjacent_joker(self, joker) then
                    return true
                end
            end
        end
    end
    return false
end

function Cracker.is_in_array(key, current_index, array)
    if array then
        for k, v in ipairs(array) do
            if k ~= current_index and v == key then
                return true
            end
        end
    end
    return false
end


-- Code modified from Paperback 
---@param card table | string a center key or a card
---@return boolean
function Cracker.is_food(card)
    if not card then
        return false
    else
        local center = type(card) == "string"
            and G.P_CENTERS[card]
            or (card.config and card.config.center)

        if not center then
            if SMODS.has_attribute(card, "food") then
                return true
            end
            return false
        end
        if (center.pools and center.pools.Food) or G.P_CENTERS[center] and SMODS.has_attribute(G.P_CENTERS[center], "food") then
            return true
        end
    end
end

function Cracker.show_card_binder()
    if next(SMODS.find_card("j_cracker_card_binder")) then
        return true
    end
end


function Cracker.binder_queue(card, _c, first_pass)
    local info_queue = {}
    if card.ability.set == 'Joker' and first_pass and Cracker.show_card_binder() then
        if G.GAME.Cracker.triggered_jokers[card.config.center_key] then
            info_queue[#info_queue+1] = {key = "cracker_activated", set = "Other", vars = {}}
        end
    end
    return info_queue
end

function Cracker.get_voucher_extra(voucher_key) --AAAAAAAAAAAA
    if not G.GAME.used_vouchers[voucher_key] then return nil end
    local voucher = nil
    for _, card in ipairs(G.vouchers.cards) do
        if card.config.center.key == voucher_key then
            voucher = card
            break
        end
    end

    if voucher then
        return voucher.ability.extra
    end
    return nil
end

function Cracker.dx_blinds_enabled()
    return G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect.center.key == 'b_cracker_showdown'
end

function Cracker.force_dx_blind()
    return G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect.center.key == 'b_cracker_showdown'
end

function Cracker.tag_is_in_shop(tag)
    if not tag or not G.shop_jokers then return false end
    for _, card in ipairs(G.shop_jokers.cards or {}) do
        if card.tag == tag or (card.config.center and card.config.center.key == tag.key) then
            return true
        end
    end
    return false
end

function Cracker.load_files(path, files)
    for i = 1, #files do
        assert(SMODS.load_file(path .. "/" .. files[i] .. ".lua"))()
    end
end

-- Tailsman Compat (fake)

to_big = to_big or function(x)
  return x
end

to_number = to_number or function(n)
  return n
end

--

local igo = Game.init_game_object
Game.init_game_object = function(self)
    local ret = igo(self)
    ret.Cracker = ret.Cracker or {}
    ret.Cracker.tags_in_shop = 0
    ret.Cracker.food_jokers_destroyed = 0
    ret.Cracker.wheel_options = { 'e_foil', 'e_holo', 'e_polychrome' }
    ret.Cracker.triggered_jokers_count = 0
    ret.Cracker.triggered_jokers = ret.Cracker.triggered_jokers or {}
    
    return ret
end

local calculate_seal_ref = Card.calculate_seal
function Card:calculate_seal(context, ...)
    local ret, ret2 = calculate_seal_ref(self, context, ...)
    if (ret or ret2) and (self.seal ~= "Red" or not context.repetition) then
        SMODS.calculate_context({cardarea = G.jokers, cracker_seal_trigger = true, seal = self.seal or nil, other_card = self})
    end
    return ret, ret2
end

local create_tabs_ref = create_tabs
function create_tabs(args)
    if args.tabs then
        for _, v in ipairs(args.tabs) do
            if v.label == localize('b_full_deck') then
                args.tabs[#args.tabs+1] = {
                    label = localize("b_cracker_destroyed_cards"),
                    tab_definition_function = G.UIDEF.view_cracker_destroyed_cards
                }
            end
        end
    end
    return create_tabs_ref(args)
end


local start_dissolve_ref = Card.start_dissolve
function Card:start_dissolve(...)
    if self.playing_card and G.cracker_destroyed_cards then
        local card = copy_card(self)
        card.playing_card = self.playing_card
        card.cracker_destroyed_card = true
        G.cracker_destroyed_cards:emplace(card)
    end

    return start_dissolve_ref(self, ...)
end
