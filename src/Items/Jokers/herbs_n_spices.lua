SMODS.Joker{ -- Herbs 'n Spices
    key = "herbs_n_spices",
    config = {
        extra = {
        }
    },
    pos = {
        x = 4,
        y = 7,
    },
    attributes = { },
    cost = 4,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {}, key = 'cracker_herbs_n_spices'} end
        return {vars = {}}
    end,
    in_pool = function(self, args)
        return false
    end,
    calculate = function(self, card, context)
    end
}
