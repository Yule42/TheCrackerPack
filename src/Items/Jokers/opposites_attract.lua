SMODS.Joker{ -- Opposites Attract
    key = "opposites_attract",
    config = {
        extra = {
            chips = 8,
            mult = 5
        }
    },
    pos = {
        x = 1,
        y = 6,
    },
    attributes = { 'chips', 'mult', 'rank', 'king', 'two' },
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'Le Ginger', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        return {vars = {card.ability.extra.chips, card.ability.extra.mult}}
    end,    
    calculate = function(self, card, context)
       if context.individual and context.cardarea == G.play and (context.other_card:get_id() == 2 or context.other_card:get_id() == 13) then
            return {
                chips = card.ability.extra.chips,
                mult = card.ability.extra.mult
            }
        end
    end
}
