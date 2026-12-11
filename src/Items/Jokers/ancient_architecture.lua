SMODS.Joker{ -- Ancient Architecture
    key = "ancient_architecture",
    config = {
        extra = {
            mult_gain = 3,
            mult = 0,
        }
    },
    pos = {
        x = 7,
        y = 6,
    },
    attributes = { },
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {}, key = 'cracker_ancient_architecture'} end
        return {vars = {card.ability.extra.mult, card.ability.extra.mult_gain}}
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        elseif context.hand_drawn and not context.blueprint then
            for _, drawn_card in ipairs(context.hand_drawn) do
                if drawn_card:get_id() == 7 then
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "mult",
                        scalar_value = "mult_gain",
                        operation = "+",
                        no_message = true
                    })
                end
            end
            return nil, true
        elseif context.other_drawn and not context.blueprint then
            for _, drawn_card in ipairs(context.hand_drawn) do
                if drawn_card:get_id() == 7 then
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "mult",
                        scalar_value = "mult_gain",
                        operation = "+",
                        no_message = true
                    })
                end
            end
            return nil, true
        elseif context.end_of_round and context.main_eval and not context.blueprint then
            card.ability.extra.mult = 0
        end
    end
}
