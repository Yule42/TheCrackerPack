## v0.1.1.7
### Fixes
- Decks can now be selected without Vanilla Run Select or Unlock All
- The Falcon no longer displays strangely before being discovered
- Stickers now fit properly on Goodie Bag
- Fix Wheel Tag sometimes not generating properly from random tag generation.

## v0.1.1.6
### Additions
#### Jokers
- Mathematician (Common): *This Joker gains +4 Chips when a [rank is scored], numbered rank changes at end of round*
- Critic (Common): *This Joker gains +8 Chips at end of round for each held Food Joker*
- Investor (Common): *Go -$5 in debt for each round this Joker is held, destroyed if in debt for 3 consecutive rounds*
- Hunter (Uncommon): *X2.5 Mult if poker hand contains the same rank as a card destroyed this run*
- Opposites Attract (Common): *Each played King and 2 gives +8 Chips and +5 Mult when scored*
### Changes
- Everything is now undiscovered by default
#### Challenges
- Mail Call now bans objects that rely on Interest
### Fixes
- Fixed Erratic Deck Voucher not showing the correct description in the Collection
- Fixed Rebate Deck crashing sometimes with other mods
- Fixed Loan Tag crashing sometimes with other mods

## v0.1.1.5
### Fixes
- Fixed the localization crashing

## v0.1.1.4
### Changes
#### Jokers
- Chocolate Coin has now been entirely reworked: Every 10th scoring card gains a Gold Seal, up to 2 times before the card is destroyed. Previously gave $3 at end of round for 5 rounds.
### Fixes
- Fixed Sane Joker not giving its Mult correctly, and changed localization.
- Fixed Nigiri and Miner not having the correct sprites.

## v0.1.1.3
### Additions
#### Jokers
- Nigiri (Common): *The next 20 scored cards permanently give +1 Mult*
- Miner (Uncommon): *Held in hand effects also trigger on cards in poker hand*
#### Challenges
- Clown Shoe: Deck is 8x as large
### Changes
#### Jokers
- Saltine Cracker now gains +25 Chips per hand instead of +30.
- Charcuterie Board now gives +250 Chips, and has a 1 in 250 chance of being destroyed, instead of +300 and 1 in 300.
- Darkroom now creates a Negative Joker instead of a Negative Tag, and has a starting requirement of 3 instead of 2.
### Fixes
- Fixed Illusionist sometimes not adding an enhancement when it should have.
- Blitz Deck no longer crashes when entering Ante 9.
- Erratic Deck Voucher shows its effect in the Collection.
- Fixed All In Jest's Crossmod Fabled Deck Voucher crashing when a Legendary Joker is purchased.
- Fixed crashes with log "attempt to index field 'ability'"

## v0.1.1.2
### Additions
#### Jokers
- Illusionist (Common): *If poker hand contains 5 cards, the third played card is enhanced*
### Changes
#### Jokers
- Decreased Card Binder to only gain +3 Mult instead of +4.
### Fixes
- Fixed the activation condition of various jokers for Card Binder.
- Fixed Rainbow Card disabling when you "buy and use" a consumable in shop.
- Added JokerDisplay support for Circuit Board, Painter, and Tax Collector.
- Fixed Lucky Cards crashing when Freezer is held sometimes.
- Debuffed Food Jokers still count as Food Jokers now.

## v0.1.1.1
### Additions
#### Jokers
- Painter (Common): *+10 Mult per hand size above 7*
- Tax Collector (Common): *Played cards that are not part of the poker hand give half of their Chips as Mult*
### Fixes
- Fixed Spider accidentally drawing cards when a Straight Flush isn't in hand.
- Fixed an accidental debug print.
- Fixed copying The Falcon possibly resulting in multiple destroyed messages on the same card.
- Fixed copying Goodie Bag resulting in messages being shown on the bag itself and not the copier.

## v0.1.1.0
### Additions
#### Jokers
- Knight (Common): *All face cards score*
- U.F.O. (Uncommon): *Every 3 hands, decrease level of played poker hand and add 3X the lost Mult to this Joker*
- Sailor (Common): *Retrigger every third used planet*
- Spider (Uncommon): *If played hand contains a Straight Flush, immediately draw 13 cards*
- Circuit Board (Rare): *Copy the Joker in slot N, slot set on appearence*
### Changes
#### Jokers
- Card Binder rework: Now gives +4 Mult for every Joker activated this run. Previously gave +20 Mult for every 9 enhanced cards in the full deck.
- High Roller now gains X0.25 Mult for each Lucky Card trigger instead of X0.5.
- Darkroom is now Blueprint compatible.
- Freezer is now Perishable compatible.
### Fixes
- Fixed Patchwork Deck not having a proper Solar Deck Voucher
- Fixed Gift Tag being able to give a Voucher that is already in shop.
- Loan Tag should only be able to appear through "Skip Blind", so other mods that adds random tag generation will not have it appear.

## v0.1.0.8
### Changes
#### Jokers
- Snail rework: Gains +8 Mult when big blind is selected, previously gained +2 Mult at end of round
- Thrifty Joker is now Uncommon instead of Common and gives +10 Mult per voucher instead of +6 Mult per voucher
- Decreased Tsukemen to 20 cards instead of 25 cards
#### Tags
- Gift Tag now redeems immediately instead of adding to shop
- Wheel Tag now shows what edition it will add, and has equal odds for each edition
- Increased Crystal Tag to $2 per tarot instead of $1
- Increased Rocket Tag to $3 per planet instead of $1
### Fixes
- Fixed Cracker Barrel on latest SMODS
- Fixed various localization issues

## v0.1.0.7
### Changes
#### Jokers
- Changed Tsukemen: Now only works for 25 cards discarded instead of 30, applies +5 Mult instead of +3
### Fixes
- Fixed some localizations
