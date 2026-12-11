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
    blueprint_compat = false,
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
        if context.before and not context.blueprint then
            local most_played_count = 0

            for _, hand in pairs(G.GAME.hands) do
                most_played_count = math.max(most_played_count, hand.played)
            end

            if G.GAME.hands[context.scoring_name].played < most_played_count then
                local hand = G.GAME.hands[context.scoring_name]

                hand.chips = hand.chips + 3 * hand.l_chips
                hand.mult = hand.mult + 3 * hand.l_mult
                G.GAME.cracker_temp_hand_level = {
                    hand = context.scoring_name,
                    chips = 3 * hand.l_chips,
                    mult = 3 * hand.l_mult
                }
            end
        elseif context.after and G.GAME.cracker_temp_hand_level and not context.blueprint then
            local temp = G.GAME.cracker_temp_hand_level
            local hand = G.GAME.hands[temp.hand]
            hand.chips = hand.chips - temp.chips
            hand.mult = hand.mult - temp.mult
            G.GAME.cracker_temp_hand_level = nil
        end
    end
}
