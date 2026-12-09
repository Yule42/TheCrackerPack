SMODS.Joker{ -- Newspaper
    key = "newspaper",
    config = {
        extra = {
            mult = 0,
            mult_mod = 1,
        }
    },
    pos = {
        x = 1,
        y = 7,
    },
    attributes = { },
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = false,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'F0rmer', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        local hands = {}
        for hand, v in pairs(G.GAME.hands) do
            if v.played_this_round > 0 then
                hands[#hands + 1] = localize(hand, 'poker_hands')
            end
        end
        table.sort(hands)
        return {vars = {card.ability.extra.mult, card.ability.extra.mult_mod, #hands > 0 and table.concat(hands, ', ') or 'None'}}
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        elseif context.before and not context.blueprint and G.GAME.hands[context.scoring_name] and G.GAME.hands[context.scoring_name].played_this_round == 1 then 
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = 'mult',
                scalar_value = 'mult_mod',
                message_colour = G.C.MULT
            })
            return nil, true
        end
    end
}
