SMODS.Joker{ --Chocolate Coin
    key = "chocolatecoin",
    config = {
        extra = {
            cards = 10,
            cards_left = 10,
            uses = 2
        }
    },
    pos = {
        x = 1,
        y = 0
    },
    pools = {
        Food = true,
    },
    order = 25,
    attributes = { 'modify_card', 'hands', 'food' },
    cost = 3,
    rarity = 1,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'lumahoneyy', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        info_queue[#info_queue + 1] = G.P_SEALS.Gold
        return {vars = {card.ability.extra.cards_left, card.ability.extra.cards, card.ability.extra.uses}}
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            for _, scored_card in ipairs(context.scoring_hand) do
                card.ability.extra.cards_left = card.ability.extra.cards_left - 1
                if card.ability.extra.cards_left <= 0 then
                    card.ability.extra.cards_left = card.ability.extra.cards
                    scored_card:set_seal('Gold', nil, nil)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                    card.ability.extra.uses = card.ability.extra.uses - 1
                    if card.ability.extra.uses <= 0 then
                        SMODS.destroy_cards(card, { pinch_anim = true })
                        return {
                            message = localize('k_eaten_ex'),
                            colour = G.C.ATTENTION
                        }
                    else
                        return {
                            message = localize('k_cracker_sealed'),
                            colour = G.C.ATTENTION
                        }
                    end
                end
            end
        end
    end
}
