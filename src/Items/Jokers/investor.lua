SMODS.Joker{ -- Investor
    key = "investor",
    config = {
        extra = {
            rounds_max = 3,
            rounds = 0,
            debt = 5,
            debt_increase = 5
        }
    },
    pos = {
        x = 9,
        y = 5
    },
    attributes = { 'passive', 'economy' },
    cost = 5,
    rarity = 1,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',

    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'Le Ginger', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        return {vars = {card.ability.extra.debt, card.ability.extra.debt_increase, card.ability.extra.rounds_max, card.ability.extra.rounds}}
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.bankrupt_at = G.GAME.bankrupt_at - card.ability.extra.debt
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.bankrupt_at = G.GAME.bankrupt_at + card.ability.extra.debt
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and not context.blueprint then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "debt",
                scalar_table = card.ability.extra,
                scalar_value = "debt_increase",
                operation = function(ref_table, ref_value, initial, change)
                    ref_table[ref_value] = initial + change
                    G.GAME.bankrupt_at = G.GAME.bankrupt_at - change
                end,
            })
            --[[card.ability.extra.debt = card.ability.extra.debt + card.ability.extra.debt_increase
            G.GAME.bankrupt_at = G.GAME.bankrupt_at - card.ability.extra.debt_increase]]
            if G.GAME.dollars < 0 then
                card.ability.extra.rounds = card.ability.extra.rounds + 1
                if card.ability.extra.rounds >= card.ability.extra.rounds_max then
                    SMODS.destroy_cards(card, nil, nil, true)
                    return {
                        message = localize('k_cracker_divested_ex')
                    }
                else
                    return {
                        message = card.ability.extra.rounds..'/'..card.ability.extra.rounds_max
                    }
                end
            else
                card.ability.extra.rounds = 0
            end
        end
    end
}
