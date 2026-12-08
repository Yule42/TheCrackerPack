SMODS.Joker{ -- Photo Album
    key = "photo_album",
    config = {
        extra = {
        }
    },
    pos = {
        x = 3,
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
        return {vars = {}}
    end,
    in_pool = function(self, args)
        return false
    end,
    calculate = function(self, card, context)
    end
}
