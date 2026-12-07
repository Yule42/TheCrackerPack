SMODS.Joker{ -- Clown Melon
    key = "clown_melon",
    config = {
        extra = {
        }
    },
    pos = {
        x = 5,
        y = 6,
    },
    attributes = { },
    cost = 4,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'F0rmer', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        return {vars = {}}
    end,
    in_pool = function(self, args)
        return false
    end,
    calculate = function(self, card, context)
    end
}
