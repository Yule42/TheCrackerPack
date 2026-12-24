SMODS.Joker{ --Charcuterie Board
    key = "charcuterie_board",
    config = {
        extra = {
            chips = 250,
            odds = 250
        }
    },
    pos = {
        x = 0,
        y = 4
    },
    pools = {
        Food = true,
    },
    order = 23,
    attributes = { 'chips', 'chance', 'food' },
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    yes_pool_flag = 'saltine_cracker_eaten',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'gfsg', 'DistantMind'}, key = 'artist_credits_cracker'} end
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'cracker_Charcuterie Board')
        return {vars = {card.ability.extra.chips, numerator, denominator}}
    end,
    calculate = function(self, card, context)
        if context.after and not context.blueprint and not context.repetition then
            if SMODS.pseudorandom_probability(card, 'cracker_Charcuterie Board', 1, card.ability.extra.odds, 'cracker_Charcuterie Board') then
                SMODS.destroy_cards(card, { pinch_anim = true })
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.CHIPS
                }
            else
                return {
                    message = localize('k_safe_ex'),
                    colour = G.C.CHIPS
                }
            end
        elseif context.cardarea == G.jokers and context.joker_main and context.scoring_hand and card.ability.extra.chips > 0 then
            return {
                chips = card.ability.extra.chips, 
            }
        end
    end
}
