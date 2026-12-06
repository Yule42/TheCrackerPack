SMODS.Joker{ -- Booster Index
    key = "booster_index",
    config = {
        extra = {
            x_mult = 3,
            requirement = 10,
        }
    },
    pos = {
        x = 2,
        y = 6
    },
    attributes = { 'xmult' },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',

    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        return {vars = {card.ability.extra.x_mult, math.max(0, card.ability.extra.requirement * G.GAME.round_resets.ante), card.ability.extra.requirement}}
    end,
    calculate = function(self, card, context)
        if context.joker_main and math.max(0, (G.GAME.dollars + (G.GAME.dollar_buffer or 0))) > math.max(0, card.ability.extra.requirement * G.GAME.round_resets.ante) then
            return {
                xmult = card.ability.extra.x_mult,
                colour = G.C.MULT
            }
        end
    end
}
