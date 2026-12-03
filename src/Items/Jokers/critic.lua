SMODS.Joker{ -- Critic
    key = "critic",
    config = {
        extra = {
            chips = 0,
            chips_gain = 8,
        }
    },
    pos = {
        x = 8,
        y = 5
    },
    attributes = { 'chips', 'scaling', 'joker' },
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = false,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',

    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'Le Ginger', 'elpapud6'}, key = 'artist_credits_cracker'} end
        return {vars = {card.ability.extra.chips_gain, card.ability.extra.chips}}
    end,
    
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                chips = card.ability.extra.chips,
            }
        elseif context.end_of_round and context.main_eval and not context.blueprint then
            local num = 0
            for _, joker in ipairs(G.jokers.cards) do
                if joker:has_attribute("food") then
                    num = num + 1
                end
            end
            if num > 0 then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "chips",
                    scalar_table = card.ability.extra,
                    scalar_value = "chips_gain",
                    operation = function(ref_table, ref_value, initial, change)
                        ref_table[ref_value] = initial + change*num
                    end,
                    scaling_message = {
                        message = localize { type = 'variable', key = 'a_chips', vars = { card.ability.extra.chips_gain * num } },
                        colour = G.C.CHIPS
                    }
                })
            end
        end
    end
}

local function reset_cracker_math_rank()
    G.GAME.current_round.cracker_math_card = { rank = '10' }
    local valid_math_cards = {}
    for _, playing_card in ipairs(G.playing_cards) do
        if not SMODS.has_no_rank(playing_card) and not (SMODS.Ranks[playing_card.base.value] and SMODS.Ranks[playing_card.base.value].face) and not (playing_card.base.value == 'Ace') then
            valid_math_cards[#valid_math_cards + 1] = playing_card
        end
    end
    local math_card = pseudorandom_element(valid_math_cards, 'cracker_math'..G.GAME.round_resets.ante)
    if math_card then
        G.GAME.current_round.cracker_math_card.rank = math_card.base.value
        G.GAME.current_round.cracker_math_card.id = math_card.base.id
    end
end

function SMODS.current_mod.reset_game_globals(run_start)
    reset_cracker_math_rank()
end
