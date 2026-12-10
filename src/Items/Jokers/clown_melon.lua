SMODS.Joker{ -- Clown Melon
    key = "clown_melon",
    config = {
        extra = {
            slots = 2,
            cards = 5,
            cards_mod = 1,
        }
    },
    pos = {
        x = 5,
        y = 6,
    },
    attributes = { },
    cost = 5,
    rarity = 1,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'Jokers',
    loc_vars = function(self, info_queue, card)
        if card and card.area and card.area.config.collection then info_queue[#info_queue+1] = {set = 'Other', vars = {'F0rmer', 'sophiedeergirl'}, key = 'artist_credits_cracker'} end
        return {vars = {card.ability.extra.slots, card.ability.extra.cards}}
    end,
    add_to_deck = function(self, card, from_debuff)
        change_shop_size(card.ability.extra.slots)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.shop.joker_max = G.GAME.shop.joker_max - card.ability.extra.slots -- this makes it so the slot isnt actually removed immediately
    end,
    calculate = function(self, card, context)
        if context.buying_card and not context.blueprint and not (context.card == card) and not (context.card.ability.set == "Voucher") then
            if card.ability.extra.cards - card.ability.extra.cards_mod > 0 or Cracker.is_adjacent_to_freezer(card) then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "cards",
                    scalar_value = "cards_mod",
                    operation = "-",
                    scaling_message = {
                        message = ''..card.ability.extra.cards,
                        colour = G.C.ATTENTION
                    }
                })
                return nil, true
            else
                SMODS.destroy_cards(card, { pinch_anim = true })
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.ATTENTION
                }
            end
        end
    end
}
