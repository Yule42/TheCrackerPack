SMODS.Joker{ -- Hunter
    key = "hunter",
    config = {
        extra = {
            x_mult = 2.5
        }
    },
    pos = {
        x = 0,
        y = 6
    },
    attributes = { 'xmult', 'rank' },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',

    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'Le Ginger', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        return {vars = {card.ability.extra.x_mult}}
    end,
    
    calculate = function(self, card, context)
        if context.joker_main then
            local found = false
            for _, destroyed_card in ipairs(G.cracker_destroyed_cards.cards) do
                for _, scoring_card in ipairs(context.scoring_hand) do
                    if SMODS.Ranks[scoring_card.base.value].key == SMODS.Ranks[destroyed_card.base.value].key then
                        found = true
                        break
                    end
                end

                if found then break end
            end
            return {
                xmult = card.ability.extra.x_mult,
                colour = G.C.MULT
            }
        end
    end
}
