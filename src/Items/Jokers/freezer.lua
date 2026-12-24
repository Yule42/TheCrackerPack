SMODS.Joker{ --Freezer
    key = "freezer",
    config = {
        extra = {
        }
    },
    pos = {
        x = 4,
        y = 1
    },
    order = 9,
    attributes = { 'passive', 'joker', 'mod_chance' },
    cost = 4,
    rarity = 2,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'palestjade','sophiedeergirl'}, key = 'artist_credits_cracker'} end
        info_queue[#info_queue+1] = { set = 'Other', key = 'food_cracker'}
        return {vars = {}}
    end,
    calculate = function(self, card, context)
        if context.mod_probability and not context.blueprint and Cracker.is_food(context.trigger_obj) and not Cracker.immutable_food[context.trigger_obj.config.center_key] then
            if Cracker.is_adjacent_joker(card, context.trigger_obj) then
                return {
                    numerator = 0
                }
            end
        elseif context.scaling_card and not context.blueprint then
            return {
                override_scalar = 0,
                override_message = {
                    message = localize('k_cracker_frozen_ex'),
                }
            }
        end
    end,
}
