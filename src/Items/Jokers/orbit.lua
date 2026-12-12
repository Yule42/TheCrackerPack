SMODS.Joker{ -- Orbit
    key = "orbit",
    config = {
        extra = {
            levels = 3,
        }
    },
    pos = {
        x = 3,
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
    calculate = function(self, card, context)
        if context.initial_scoring_step then
            local most_played = true
            local play_more_than = (G.GAME.hands[context.scoring_name].played or 0)
            for handname, values in pairs(G.GAME.hands) do
                if handname ~= context.scoring_name and values.played >= play_more_than and SMODS.is_poker_hand_visible(handname) then
                    most_played = false
                    break
                end
            end
            if not most_played then
                return {
                    chips = G.GAME.hands[context.scoring_name].l_chips * 3,
                    mult = G.GAME.hands[context.scoring_name].l_mult * 3,
                }
            end
        end
    end
}
