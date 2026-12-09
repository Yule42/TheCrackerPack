return {
    descriptions = {
        Back = {
            b_cracker_golden = {
                name = 'Golden Deck',
                text = {
                    'Economic {C:attention}Skip Tags{} appear',
                    '{C:attention}3X{} more frequently,',
                    'Enter the shop',
                    'after {C:attention}skipping',
                },
                unlock = {
                    "Win a run with any",
                    "deck on at least",
                    "{V:1}#1#{} difficulty",
                }
            },
            b_cracker_rebate = {
                name = 'Rebate Deck',
                text = {
                    'If {C:money}$#1#{} {C:inactive}[#2#]{} is spent',
                    'during a single ante, create a',
                    'free {C:attention}Jumbo{} Booster Pack',
                },
                unlock = {
                    "Spend {C:money}$#1#",
                    "in a single shop",
                }
            },
            b_cracker_rebate_collection = {
                name = 'Rebate Deck',
                text = {
                    'If {C:money}$#1#{} is spent',
                    'during a single ante, create a',
                    'free {C:attention}Jumbo{} Booster Pack',
                },
                unlock = {
                    "Spend {C:money}$#1#",
                    "in a single shop",
                }
            },
            b_cracker_blitz = {
                name = 'Blitz Deck',
                text = {
                    'Start with {C:attention,T:v_overstock_plus}#1#',
                    'and {C:attention,T:v_reroll_glut}#2#{},',
                    'Win in Ante {C:attention}6{},',
                    'Required score and blind size',
                    'scales much faster'
                },
                unlock = {
                    "Win a run with",
                    "{C:attention}#1#{}",
                    "on any difficulty",
                }
            },
            b_cracker_patchwork = {
                name = 'Patchwork Deck',
                text = {
                    '{C:attention}Deck Vouchers{} appear',
                    'instead of {C:attention}Vouchers',
                    '{C:attention}Deck Vouchers{} restock',
                    'every {C:attention}other{} Ante',
                },
                unlock = {
                    "Win a run while having",
                    "{C:attention}every other{} deck unlocked",
                }
            },
            b_cracker_catalog = {
                name = 'Catalog Deck',
                text = {
                    'Start with {C:attention,T:v_overstock_norm}#1#',
                    '{C:attention}+1{} Voucher slot',
                    '{C:attention}-1{} Booster Pack slot',
                },
                unlock = {
                    "Discover at least",
                    "{C:attention}#1#{} items from",
                    "your collection",
                }
            },
            b_cracker_showdown = {
                name = 'Showdown Deck',
                text = {
                    'Blind rewards are increased by {C:money}$1',
                    'Every odd ante\'s boss blind is {C:attention}Major Blind',
                    'Every even ante\'s boss blind',
                    'is an {C:attention}upgraded{} Boss Blind'
                }
            },
            b_cracker_solar = {
                name = 'Solar Deck',
                text = {
                    '{C:planet}Planet{} cards are stronger',
                }
            },
            b_cracker_white = {
                name = 'White Deck',
                text = {
                    'Recieve a {C:tarot}Tarot{} card when',
                    '{C:attention}Blind{} is selected',
                    '{C:inactive}(Must have room)'
                }
            },
            b_cracker_void = {
                name = 'Void Deck',
                text = {
                    'Recieve a {C:dark_edition}Negative {C:spectral}Spectral{} card',
                    'when {C:attention}Boss Blind{} is selected',
                    '{C:blue}-1{} hand every round',
                    '{C:red}+1{} discard every round'
                }
            },
        },
        Blind = {
            bl_cracker_ox_dx = {
				name = "The Ox DX",
				text = {
					"Playing a hand containing",
					"#1# sets money to $-5"
				},
			},
			bl_cracker_hook_dx = {
				name = "The Hook DX",
				text = {
					"Discards 2 random cards per",
					"hand and discard played"
				},
			},
            bl_cracker_house_dx = {
				name = "The House DX",
				text = {
					"Cards drawn face down",
					"until 0 discards remaning"
				},
			},
            bl_cracker_wall_dx = {
				name = "The Wall DX",
				text = {
					"Very large blind",
				},
			},
            bl_cracker_wheel_dx = {
				name = "The Wheel DX",
				text = {
					"#1# in #2# cards drawn face down,",
                    "+1 chance per 3 [#3#] cards played",
				},
			},
            bl_cracker_arm_dx = {
				name = "The Arm DX",
				text = {
					"Decrease level of played",
                    "poker hand by 2,",
                    "to a minimum of 0",
				},
			},
            bl_cracker_club_dx = {
				name = "The Club DX",
				text = {
					"Scoring a Club card",
                    "sets Mult to 1"
				},
			},
            bl_cracker_fish_dx = {
				name = "The Fish DX",
				text = {
					"Cards drawn face down",
                    "after each hand played",
                    "and every 2 [#1#] discards",
				},
			},
            bl_cracker_pyschic_dx = {
				name = "The Pyschic DX",
				text = {
					"Must play or discard",
                    "5 cards",
				},
			},
            bl_cracker_goad_dx = {
				name = "The Goad DX",
				text = {
					"Playing a scoring Spade card",
                    "sets hand level to 1",
				},
			},
            bl_cracker_water_dx = {
				name = "The Water DX",
				text = {
					"Uses discards",
                    "on random cards",
				},
			},
            bl_cracker_window_dx = {
				name = "The Window DX",
				text = {
					"-$5 when a Diamond",
                    "card is scored",
				},
			},
            bl_cracker_manacle_dx = {
				name = "The Manacle DX",
				text = {
					"-1 Hand Size,",
                    "-1 Hand Size per discard used",
				},
			},
            bl_cracker_eye_dx = {
				name = "The Eye DX",
				text = {
					"No hand types",
                    "played this ante",
				},
			},
            bl_cracker_mouth_dx = {
				name = "The Mouth DX",
				text = {
					"Play only first hand type",
                    "played this ante",
				},
			},
            bl_cracker_plant_dx = {
				name = "The Plant DX",
				text = {
					"Set final score to 1",
                    "if a face card is scored",
				},
			},
            bl_cracker_serpent_dx = {
				name = "The Serpent DX",
				text = {
					"Draws a third of your deck,",
                    "discards the rest",
				},
			},
            bl_cracker_pillar_dx = {
                name = "The Pillar DX",
                text = {
                    "Cards played previously",
                    "are debuffed",
                },
            },
            bl_cracker_needle_dx = {
                name = "The Needle DX",
                text = {
                    "Start with 2 hands",
                    "and 0 discards",
                },
            },
            bl_cracker_head_dx = {
                name = "The Head DX",
                text = {
                    "Each scored Heart card",
                    "disables a random Joker",
                },
            },
            bl_cracker_tooth_dx = {
                name = "The Tooth DX",
                text = {
                    "Lose $1 per card",
                    "played and discarded",
                },
            },
            bl_cracker_flint_dx = {
                name = "The Flint DX",
                text = {
                    "Scoring Mult, Chips, and XMult",
                    "is halved"
                },
            },
            bl_cracker_mark_dx = {
                name = "The Mark DX",
                text = {
                    "Kings, Queens, and Jacks",
                    "are discarded",
                },
            },
            bl_cracker_major = {
                name = "Major Blind",
                text = {
                },
            },
            bl_cracker_final_acorn_dx = {
                name = "Amber Acorn DX",
                text = {
                    "Flips and shuffles all Joker cards,",
                    "Joker effects are hidden",
                },
            },
            bl_cracker_final_leaf_dx = {
                name = "Verdant Leaf DX",
                text = {
                    "All Jokers are debuffed,",
                    "selling a Joker will remove",
                    "debuffs for one hand"
                },
            },
            bl_cracker_final_vessel_dx = {
                name = "Violet Vessel DX",
                text = {
                    "Titanic blind"
                },
            },
            bl_cracker_final_heart_dx = {
                name = "Crimson Heart DX",
                text = {
                    "Debuffs leftmost and rightmost",
                    "jokers each hand",
                },
            },
            bl_cracker_final_bell_dx = {
                name = "Cerulean Bell DX",
                text = {
                    "Forces 2 cards to",
                    "always be selected",
                },
            },
            bl_cracker_aij_the_heart_dx = {
                name = "The Heart DX",
                text = {
                    'Must play a hand',
                    'containing a #1#',
                    'before hands score'
                },
            },
            bl_cracker_aij_the_rains_dx = {
                name = "The Rains DX",
                text = {
                    'If played hand wins',
                    'the blind, played and',
                    'held in hand cards lose',
                    'all enhancements, editions, and seals'
                },
            },
            bl_cracker_aij_the_child_dx = {
                name = "The Child DX",
                text = {
                    'Randomize the rank',
                    'of all scoring cards'
                },
            },
            bl_cracker_aij_the_moon_dx = {
                name = "The Moon DX",
                text = {
                    'Every other card',
                    'in deck is debuffed'
                },
            },
            bl_cracker_aij_the_shell_dx = {
                name = "The Shell DX",
                text = {
                    '#1# in #2# cards',
                    'in deck are drawn',
                    'face down and debuffed,',
                    '#3# in #4# cards are discarded'
                },
            },
            bl_cracker_aij_the_earth_dx = {
                name = "The Earth DX",
                text = {
                    'Shuffle a deck',
                    'of Stone Cards',
                    'into your deck',
                    'for this Blind'
                },
            },
            bl_cracker_aij_the_dragon_dx = {
                name = "The Dragon DX",
                text = {
                    'Discard all but',
                    '#1# cards',
                },
            },
            bl_cracker_aij_the_mountain_dx = {
                name = "The Mountain DX",
                text = {
                    'Titanic Blind',
                    '+2 Hand Size',
                },
            },
            bl_cracker_aij_the_conflagration_dx = {
                name = "The Conflagration DX",
                text = {
                    'All cards drawn',
                    'will be destroyed',
                    'at end of round'
                },
            },
            bl_cracker_aij_the_umbilical_dx = {
                name = "The Umbilical DX",
                text = {
                    'Mark three random cards',
                    'in your deck,',
                    'marked cards cannot',
                    'be played or discarded'
                },
            },
            bl_cracker_aij_the_divine_dx = {
                name = "The Divine DX",
                text = {
                    'Can only play enhanced',
                    'cards every odd hand,',
                    'Cannot play enhanced',
                    'cards every even hand'
                },
            },
            bl_cracker_aij_the_bird_dx = {
                name = "The Bird DX",
                text = {
                    'Shuffles two Jokers',
                    'and turns them face down,',
                    'cannot view Joker effects',
                    'during this Blind'
                },
            },
            bl_cracker_aij_the_arrow_dx = {
                name = "The Arrow DX",
                text = {
                    'Played hand must',
                    'have highest score',
                    'this run',
                },
            },
            bl_cracker_aij_the_brilliance_dx = {
                name = "The Brilliance DX",
                text = {
                    'Must meet the score',
                    'requirement twice',
                },
            },
        },
        Joker = {
            j_cracker_saltinecracker = {
                name = 'Saltine Cracker',
                text = {
                    '{C:chips}+#1#{} Chips per hand',
                    'played this {C:attention}round',
                    '{C:green}#2# in #3#{} chance this',
                    'card is destroyed',
                    'when hand is played',
                }
            },
            j_cracker_chocolatecoin = {
                name = 'Chocolate Coin',
                text = {
                    'The {C:attention}#2#th{} {C:inactive}[#1#]{}',
                    'scoring card played',
                    'gains a {C:money}Gold Seal',
                    '{C:inactive}(#3# left)'
                }
            },
            j_cracker_grahamcracker = {
                name = 'Graham Cracker',
                text = {
                    'This Joker gains {X:mult,C:white} X#1# {} Mult',
                    'every {C:attention}#2#{C:inactive} [#3#]{} scoring cards played',
                    '{S:1.1,C:red,E:2}Self destructs{} after',
                    'reaching {X:mult,C:white} X#5# {} Mult',
                    '{C:inactive}(Currently {X:mult,C:white} X#4#{C:inactive} Mult)',
                }
            },
            j_cracker_thrifty_joker = {
                name = 'Thrifty Joker',
                text = {
                    '{C:red}+#1#{} Mult per {C:voucher}Voucher{}',
                    'gained this run',
                    '{C:inactive}(Currently {C:red}+#2#{C:inactive} Mult)',
                },
                unlock = {
                    "Discover at least",
                    "{C:attention}#1#{} Vouchers from",
                    "your collection",
                }
            },
            j_cracker_cheese = {
                name = 'Cheese',
                text = {
                    '{X:mult,C:white}X#1#{} Mult, decreases by',
                    '{X:mult,C:white}X#2#{} every hand played',
                    'that does not win',
                    '{s:0.8}resets at end of round,',
                    '{s:0.8}destroyed at {X:mult,C:white,s:0.8}X#3#{}{s:0.8} Mult'
                }
            },
            j_cracker_crackerbarrel = {
                name = 'Cracker Barrel',
                text = {
                    'When {C:attention}Blind{} is selected,',
                    'create {C:attention}#1# Food Joker',
                    '{C:inactive}({}{C:attention}#2#{}{C:inactive} Food Jokers left)',
                    '{C:inactive}(Must have room)',
                }
            },
            j_cracker_sacramentalkatana = {
                name = 'Sacramental Katana',
                text = {
                    'When {C:attention}Boss Blind{} is defeated,',
                    '{S:1.1,C:red,E:2}sacrifice{} and destroy Joker',
                    'to the right and add',
                    '{X:mult,C:white}X#2#{} Mult to this Joker,',
                    'otherwise {C:attention}debuff{} this Joker',
                    '{C:inactive}(Currently {X:mult,C:white} X#1#{C:inactive} Mult)',
                }
            },
            j_cracker_freezer = {
                name = 'Freezer',
                text = {
                    '{C:attention}Adjacent{} Food Jokers',
                    'cannot scale or decay',
                }
            },
            j_cracker_lifesupport = {
                name = 'Life Support',
                text = {
                    'On {C:attention}final hand{} of the round,',
                    'set {C:chips}Chips{} and {C:mult}Mult{} to the higher value',
                    'and lose {C:money}$#1#',
                    '{S:1.1,C:red,E:2}Self destructs{} if cost puts you in debt',
                    '{C:inactive}(Money lost doubles each use)',
                },
                unlock = {
                    'Lose {C:money}$#1#{}',
                    'or more at once',
                }
            },
            j_cracker_curry = {
                name = 'Curry',
                text = {
                    '{C:red}+#1#{} Mult',
                    'before cards are scored',
                    '{C:red}-#2#{} Mult per round played',
                }
            },
            j_cracker_knifethrower = {
                name = 'Knife Thrower',
                text = {
                    '{C:blue}+#1#{} hand each round',
                }
            },
            j_cracker_northstar = {
                name = 'Northern Star',
                text = {
                    '{C:green}#1# in #2#{} chance to upgrade level of',
                    '{C:attention}most played poker hand',
                    'when {C:attention}Booster Pack{} is skipped',
                }
            },
            j_cracker_thedealer = {
                name = 'The Dealer',
                text = {
                    '{C:green}#1# in #2#{} chance',
                    'to retrigger each',
                    '{C:attention}played card',
                }
            },
            j_cracker_bomb = {
                name = 'Bomb Joker',
                text = {
                    '{C:attention}Blows up{} in {C:attention}#1#{} rounds',
                    'Ticks down when {C:attention}Blind{} is selected',
                }
            },
            --[[j_cracker_cybernana = {
                name = 'Cybernana MK920',
                text = {
                    'This Joker gains {X:mult,C:white}X#1#{} Mult',
                    'per round played',
                    '{C:green}#2# in #3#{} chance this card',
                    'is destroyed at end of round',
                    '{C:inactive}(Currently {X:mult,C:white} X#4#{C:inactive} Mult)'
                }
            },]]
            j_cracker_buttpopcorn = {
                name = 'Buttered Popcorn',
                text = {
                    '{C:mult}+#1#{} Mult',
                    '{C:mult}-#2#{} Mult per round played',
                }
            },
            j_cracker_sundae_chips = {
                name = 'Sundae',
                text = {
                    'Cycles between {C:chips}+#1#{} Chips,',
                    '{C:inactive}+#2# Mult{}, and {C:inactive}creating a random',
                    '{C:inactive} Planet card{} after each hand',
                    'Destroyed after creating',
                    '{C:attention}#3#{} Planet cards'
                }
            },
            j_cracker_sundae_mult = {
                name = 'Sundae',
                text = {
                    'Cycles between {C:inactive}+#1# Chips{},',
                    '{C:mult}+#2#{} Mult, and {C:inactive}creating a random',
                    '{C:inactive} Planet card{} after each hand',
                    'Will dissapear after creating',
                    '{C:attention}#3#{} Planet cards'
                }
            },
            j_cracker_sundae_planet = {
                name = 'Sundae',
                text = {
                    'Cycles between {C:inactive}+#1# Chips{},',
                    '{C:inactive}+#2# Mult{}, and creating a random',
                    '{C:planet}Planet{} card after each hand',
                    'Will dissapear after creating',
                    '{C:attention}#3#{} Planet cards',
                    '{C:inactive}(Must have room)',
                }
            },
            j_cracker_alcoholicsoda = {
                name = 'Alcoholic Soda',
                text = {
                    'Retrigger all played cards,',
                    '{C:green}#1# in #2#{} playing cards are',
                    '{C:attention}debuffed{} during {C:attention}Blinds'
                }
            },
            --[[j_cracker_canofbeans = {
                name = 'Can of Beans',
                text = {
                    '{C:attention}+#3#{} hand size',
                    'for the next',
                    '{C:attention}#1#{} rounds',
                }
            },]]
            j_cracker_tsukemen = {
                name = 'Tsukemen',
                text = {
                    'The next {C:attention}#2#{} discarded',
                    'cards permanently gain {C:mult}+#1#{} Mult'
                }
            },
            j_cracker_membershipcard = {
                name = 'Membership Card',
                text = {
                    'This Joker gains',
                    '{C:money}$#1#{} of {C:attention}sell value{} when',
                    'a {C:attention}purchase{} is made in shop',
                }
            },
            j_cracker_card_binder = {
                name = 'Card Binder',
                text = {
                    '{C:mult}+#1#{} Mult for every {C:attention}unique{} Joker',
                    '{C:attention}activated{} this run',
                    '{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult){}',
                }
            },
            j_cracker_baserunner = {
                name = 'Baserunner',
                text = {
                    'This Joker gains',
                    '{X:mult,C:white}X#2#{} Mult when any',
                    '{C:attention}Booster Pack{} is skipped,',
                    'resets after {C:attention}#3#{} {C:inactive}[#4#]{} skips',
                    '{C:inactive}(Currently {X:mult,C:white} X#1#{C:inactive} Mult){}',
                }
            },
            --[[j_cracker_pinkcard = {
                name = 'Pink Card',
                text = {
                    'This Joker gains {C:attention}+#1#{} hand size',
                    'when {C:attention}Booster Pack{} is skipped',
                    '{C:inactive}(Currently {C:attention}+#2#{C:inactive} hand size)',
                    '{s:0.8}Resets at end of round',
                }
            },]]
            j_cracker_goodie_bag = {
                name = 'Goodie Bag',
                text = {
                    'When {C:attention}Booster Pack{} is skipped,',
                    'creates a random card',
                    'from {C:attention}type of pack skipped{}',
                    '{C:inactive}(Must have room)',
                }
            },
            j_cracker_paycheck = {
                name = 'Paycheck',
                text = {
                    'Earn {C:money}$#1#{} after',
                    'defeating the Boss Blind',
                    'if a {C:attention}Blind{} was skipped',
                    'during the ante',
                }
            },
            j_cracker_darkroom = {
                name = 'Darkroom',
                text = {
                    'Creates a {C:dark_edition}Negative{} Joker every',
                    '{C:attention}#2# {C:inactive}[#1#] {C:attention}Booster Packs{} opened,',
                    'requirement increases for every {C:dark_edition}Negative{} Joker',
                    'and when a Booster Pack is {C:attention}skipped',
                }
            },
            --[[j_cracker_whitecard = {
                name = 'White Card',
                text = {
                    'Creates a copy of {C:tarot}The Fool{} after the {C:attention}shop',
                    'for each {C:attention}card{} sold this round',
                    '{C:inactive}(Must have room, {C:attention}#1#{}{C:inactive} cards)'
                }
            },]]
            j_cracker_rainbowcard = {
                name = 'Rainbow Card',
                text = {
                    'Retrigger {C:attention}played{} and {C:attention}held in hand{} cards',
                    'if no cards were taken from {C:attention}Booster Packs',
                    'opened in shop {C:attention}last round',
                }
            },
            j_cracker_royaldecree = {
                name = 'Royal Decree',
                text = {
                    'A {C:attention}Straight{} that contains an',
                    '{C:attention}Ace{} and a {C:attention}face card{}',
                    'is a {C:attention}Royal Flush{}',
                }
            },
            j_cracker_snail = {
                name = 'Snail',
                text = {
                    'This Joker gains {C:mult}+#2#{} Mult',
                    'when {C:attention}Big Blind{} is selected',
                    '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)',
                }
            },
            j_cracker_prosopagnosia = {
                name = 'Prosopagnosia',
                text = {
                    'This Joker gains {X:mult,C:white}X#2#{} Mult',
                    'when a {C:attention}face{} card is scored,',
                    'face cards are drawn face down',
                    '{C:inactive}(Currently {X:mult,C:white}X#1#{}{C:inactive} Mult)',
                }
            },
            j_cracker_shrimpcocktail = {
                name = 'Shrimp Cocktail',
                text = {
                    'When {C:attention}Blind{} is selected,',
                    'gain {C:red}+#1#{} discard#3#',
                    'This Joker loses {C:red}#2#{} discard',
                    'when more than {C:attention}#4#{} discards are',
                    'used in a single round'
                }
            },
            j_cracker_hamburger = {
                name = 'Hamburger',
                text = {
                    '{C:blue}+#1#{} hand#3# each round',
                    'This Joker loses {C:blue}#2#{} hand',
                    'every {C:attention}#4# {C:inactive}[#5#]{} cards discarded',
                }
            },
            j_cracker_potatochips = {
                name = 'Potato Chips',
                text = {
                    '{C:blue}+#1#{} Chips',
                    '{C:blue}-#2#{} Chips if {C:attention}first played hand of round',
                    'wins Blind',
                }
            },
            j_cracker_ants = {
                name = 'Ants',
                text = {
                    '{X:mult,C:white}X#2#{} Mult for each',
                    '{C:attention}Food Joker{} destroyed this run',
                    '{C:inactive}(Currently {X:mult,C:white} X#1#{C:inactive} Mult){}',
                }
            },
            j_cracker_highroller = {
                name = 'High Roller',
                text = {
                    'Played {C:attention}Lucky Cards{} give',
                    '{X:mult,C:white}X#1#{} Mult when scored,',
                    'increases by {X:mult,C:white}X#2#{} when a',
                    '{C:attention}Lucky Card {C:green}successfully{} triggers',
                    '{C:inactive}(Resets every round){}',
                }
            },
            j_cracker_thefalcon = {
                name = 'The Falcon',
                text = {
                    '{C:green}#1# in #2#{} chance for',
                    'each discarded card to be destroyed'
                }
            },
            j_cracker_postman = {
                name = 'Postman',
                text = {
                    'Seals earn',
                    '{C:money}$#1#{} when triggered'
                },
            },
            j_cracker_charcuterie_board = {
                name = 'Charcuterie Board',
                text = {
                    '{C:chips}+#1#{} Chips',
                    '{C:green}#2# in #3#{} chance this',
                    'card is destroyed',
                    'when hand is played',
                },
            },
            j_cracker_knight = {
                name = 'Knight',
                text = {
                    '{C:attention}Face{} cards always score'
                }
            },
            j_cracker_skillet = {
                name = 'Skillet',
                text = {
                    '{C:attention}Food{} Jokers',
                    'each give {X:mult,C:white} X#1# {} Mult'
                }
            },
            j_cracker_sophia = {
                name = 'Sophia',
                text = {
                    'This Joker gains {X:mult,C:white}X#2#{} Mult',
                    'when an {C:attention}enhanced{} card is scored',
                    '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}',
                }
            },
            j_cracker_testLegendary = {
                name = 'Lolbit why not atp',
                text = {
                    'Retrigger all cards {C:attention}#1#{} time#5#,',
                    'increases by #4# every',
                    '{C:attention}#2#{C:inactive} [#3#]{} cards in poker hand,',
					'requirement increases by 10'
                }
            },
            j_cracker_ufo = {
                name = "U.F.O.",
                text = {
                    "On {C:attention}first hand{} of round,",
                    "{C:attention}decrease{} level of played {C:attention}poker hand{},",
                    "add {C:attention}3X{} the lost {C:red}Mult{} to this Joker",
                    "{C:inactive}(Currently {C:red}+#1#{C:inactive} Mult{C:inactive})"
                }
            },
            j_cracker_raffle_ticket = {
                name = "Raffle Ticket",
                text = {
                    "After {C:attention}#2#{} round,",
                    "sell this card to",
                    "make all {C:attention}Booster Packs{}",
                    "in shop {C:money}free{} and {C:attention}Mega{}-size",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive}/#2#)"
                }
            },
            j_cracker_sailor = {
                name = "Sailor",
                text = {
                    "{C:attention}Retrigger{} every",
                    "third used {C:planet}Planet",
                    "{C:inactive}(#1#/#2#)"
                }
            },
            j_cracker_spider = {
                name = "Spider",
                text = {
                    "If played hand contains",
                    "a {C:attention}#2#{},",
                    "immediately draw",
                    "{C:attention}#1#{} cards"
                }
            },
            j_cracker_circuit_board = {
                name = "Circuit Board",
                text = {
                    "Copies the Joker",
                    "in slot {C:attention}#1#{}",
                    "{C:inactive}(Slot set on appearence)"
                }
            },
            j_cracker_painter = {
                name = "Painter",
                text = {
                    "{C:mult}+#1#{} Mult per",
                    "hand size {C:attention}above #2#",
                    "{C:inactive}(Currently {C:mult}+#3#{C:inactive} Mult)"
                }
            },
            j_cracker_tax_collector = {
                name = "Tax Collector",
                text = {
                    "Played cards that are",
                    "{C:attention}not part of the poker hand{}",
                    "give half of their {C:chips}Chips{}",
                    "as {C:mult}Mult"
                }
            },
            j_cracker_illusionist = {
                name = "Illusionist",
                text = {
                    "If {C:attention}poker hand",
                    "contains {C:attention}#1#{} cards,",
                    "the {C:attention}third{} played card",
                    "is {C:attention}enhanced"
                }
            },
            j_cracker_sultan = {
                name = "Sultan",
                text = {
                    "This Joker gains {X:mult,C:white} X#2# {} Mult",
                    "per {C:attention}consecutive{} hand that",
                    "contains {C:attention}#3#{} cards",
                    "{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}",
                }
            },
            j_cracker_sane_joker = {
                name = "Sane Joker",
                text = {
                    "If {C:attention}poker hand is a {C:attention}#3#{},",
                    "destroy a played card and gain {C:mult}+#2#{} Mult",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
                    "{s:0.8}Poker hand changes at end of round",
                }
            },
            j_cracker_nigiri = {
                name = "Nigiri",
                text = {
                    "The next {C:attention}#2#",
                    "scored cards",
                    "permanently give",
                    "{C:mult}+#1#{} Mult",
                }
            },
            j_cracker_miner = {
                name = "Miner",
                text = {
                    "{C:attention}Held in hand",
                    "effects also trigger",
                    "on cards in poker hand",
                }
            },
            j_cracker_mathematician = {
                name = "Mathematician",
                text = {
                    "This Joker gains {C:blue}+#1#{} Chips",
                    "when a {C:attention}#3#{} is scored",
                    "{C:inactive}(Currently {C:blue}+#2#{C:inactive} Chips)",
                    "{s:0.8}Numbered rank changes at end of round"
                }
            },
            j_cracker_critic = {
                name = "Critic",
                text = {
                    "This Joker gains",
                    "{C:blue}+#1#{} Chips at {C:attention}end of round",
                    "for each held {C:attention}Food Joker",
                    "{C:inactive}(Currently {C:blue}+#2#{C:inactive} Chips)",
                }
            },
            j_cracker_investor = {
                name = "Investor",
                text = {
                    "Go up to {C:red}-$#1#{} in debt",
                    "for each round this Joker is held,",
                    "destroyed if in debt for",
                    "{C:attention}#3#{} {C:inactive}[#4#]{} consecutive rounds",
                    "{C:inactive}(Currently {C:red}-$#1#{C:inactive})"
                }
            },
            j_cracker_hunter = {
                name = "Hunter",
                text = {
                    "{X:mult,C:white}X#1# {} Mult if poker hand",
                    "contains the {C:attention}same rank",
                    "as a card {C:attention}destroyed{} this run",
                }
            },
            j_cracker_opposites_attract = {
                name = "Opposites Attract",
                text = {
                    "Each played {C:attention}King{} or {C:attention}2",
                    "gives {C:chips}+#1#{} Chips and",
                    "{C:mult}+#2#{} Mult when scored",
                }
            },
            j_cracker_booster_index = {
                name = "Booster Index",
                text = {
                    "{X:mult,C:white}X#1# {} Mult if",
                    "you have at least {C:money}$#2#{},",
                    "{C:attention}+$#3#{} requirement per Ante",
                }
            },
            j_cracker_orbit = {
                name = "Orbit",
                text = {
                    "If {C:attention}poker hand",
                    "is not {C:attention}most played{},",
                    "it is played as if it",
                    "had {C:attention}3{} more levels",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_bucket_list = {
                name = "Bucket List",
                text = {
                    "{C:chips}+10{} Chips per {C:attention}unique",
                    "poker hand played this run",
                    "{C:inactive}(Currently {C:chips}+0{C:inactive} Chips)",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_clown_melon = {
                name = "Clown Melon",
                text = {
                    "{C:attention}+2{} card slots in shop,",
                    "destroyed after {C:attention}5{}",
                    "cards are purchased",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_painted_joker = {
                name = "Painted Joker",
                text = {
                    "{C:chips}+25{} Chips per {C:attention}unique suit",
                    "scored this round",
                    "{C:inactive}(Currently {C:chips}+0{C:inactive} Chips)",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_ancient_architecture = {
                name = "Ancient Architecture",
                text = {
                    "Gives {C:mult}+3{} Mult",
                    "per {C:attention}7{} drawn this round",
                    "{C:inactive}(Currently {C:mult}+0{C:inactive} Mult)",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_inn = {
                name = "Inn",
                text = {
                    "This Joker gains {C:chips}+2{} Chips",
                    "per {C:attention}unique suit{} in discard",
                    "{C:inactive}(Currently {C:chips}+0{C:inactive} Chips)",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_rookie = {
                name = "Rookie",
                text = {
                    "Played cards give",
                    "{C:mult}+2{} Mult when scored",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_lollipop = {
                name = "Lollipop",
                text = {
                    "{C:chips}+50{} Chips,",
                    "scoring an {C:attention}enhanced{} card",
                    "permanently adds {C:chips}+15{} chips",
                    "to it and this Joker",
                    "loses {C:chips}5{} chips",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_newspaper = {
                name = "Newspaper",
                text = {
                    "This Joker gains {C:mult}+#2#{} Mult if",
                    "played {C:attention}poker hand{} has not",
                    "already been played this round",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
                    "{C:inactive}(Hands played: #3#)",
                }
            },
            j_cracker_collector = {
                name = "Collector",
                text = {
                    "Vouchers are guaranteed",
                    "to be {C:attention}upgraded{},",
                    "if one is avaliable",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_photo_album = {
                name = "Photo Album",
                text = {
                    "Held Jokers appear",
                    "{C:attention}3X{} more often",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_herbs_n_spices = {
                name = "Herbs 'n Spices",
                text = {
                    "Reroll Boss Blind at no cost,",
                    "up to {C:attention}5{} times",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_ringmaster = {
                name = "Ringmaster",
                text = {
                    "Retrigger {C:attention}first",
                    "held in hand card {C:attention}3{} times",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_spectrum = {
                name = "Spectrum",
                text = {
                    "If played hand contains a {C:attention}Straight",
                    "and at least {C:attention}3{} suits,",
                    "give the Chips and Mult of {C:attention}Straight Flush",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_advisor = {
                name = "Advisor",
                text = {
                    "Earn {C:money}$2{}",
                    "when a Joker {C:attention}scales",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_cutting_room = {
                name = "Cutting Room",
                text = {
                    "{C:chips}+8{} Chips for",
                    "every card {C:attention}destroyed{} this run",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_shredder = {
                name = "Shredder",
                text = {
                    "When {C:attention}Booster Pack{} is skipped,",
                    "destroy {C:attention}2{} random unenhanced",
                    "cards in full deck",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_house_rulebook = {
                name = "House Rulebook",
                text = {
                    "{C:attention}Stone Cards{} count",
                    "as {C:attention}their own rank",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_sorcerer = {
                name = "Sorcerer",
                text = {
                    "A {C:attention}selected{} card",
                    "gains {C:mult}+3{} Mult and {C:chips}+15{} Chips",
                    "when any {C:tarot}Tarot{} card is used",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_crowd = {
                name = "Crowd",
                text = {
                    "When round begins,",
                    "a random card in hand",
                    "becomes a playing card {C:attention}scored",
                    "during the {C:attention}last round",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_joker_card = {
                name = "Joker Card",
                text = {
                    "Poker hands that require {C:attention}duplicate ranks",
                    "require {C:attention}one less{} card to make",
                    "{C:inactive}(ex: {C:attention}10 10 4 4{C:inactive} -> {C:attention}Full House{C:inactive})",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_peanut_brittle = {
                name = "Peanut Brittle",
                text = {
                    "Sell this card to destroy all cards",
                    "in deck with {C:attention}highest or lowest",
                    "rank in full deck",
                    "{C:inactive}(Chosen on spawn)",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_treasure_chest = {
                name = "Treasure Chest",
                text = {
                    "Gives {X:mult,C:white}X0.2{} Mult",
                    "for each {C:money}$1{} earned",
                    "this {C:attention}Blind",
                    "{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_watermelon = {
                name = "Watermelon",
                text = {
                    "{C:attention}+4{} hand size, reduces by {C:attention}1{}",
                    "if poker hand contains less than {C:attention}5{} cards,",
                    "then decrease requirement by {C:attention}1",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
            j_cracker_pomegranate = {
                name = "Pomegranate",
                text = {
                    "The next {C:attention}10{} {C:attention}listed",
                    "{C:green,E:1,S:1.1}probabilities{} are {C:attention}guaranteed",
                    "{C:red}(NOT IMPLEMENTED)",
                }
            },
        },
        Edition = {
            e_cracker_prismatic = {
                name = "Prismatic",
                text = {
                    "{C:attention}+#1#{} hand size",
                },
            },
        },
        Voucher = {
            v_cracker_silver_spoon = {
                name = 'Silver Spoon',
                text = {
                    'Earn {C:money}$#1#{}',
                    'at end of round',
                }
            },
            v_cracker_heirloom = {
                name = 'Heirloom',
                text = {
                    'Earn {C:money}$#1#{}',
                    'at end of round',
                }
            },
            v_cracker_clowncar = {
                name = 'Clown Car',
                text = {
                    '{C:green}Uncommon Jokers{}',
                    'appear more often',
                }
            },
            v_cracker_busfullofclowns = {
                name = 'Bus Full o\' Clowns',
                text = {
                    '{C:red}Rare Jokers{}',
                    'appear more often',
                }
            },
            v_cracker_cheese_touch = {
                name = 'Cheese Touch',
                text = {
                    'Permanently',
                    'gain {C:blue}+#1#{} hand',
                    'per round',
                }
            },
            v_cracker_dumpster = {
                name = 'Dumpster',
                text = {
                    'Permanently',
                    'gain {C:red}+#1#{} discard',
                    'each round',
                }
            },
            v_cracker_card_pack = {
                name = 'Card Pack',
                text = {
                    'Has a unique',
                    'effect based on',
                    'the {C:attention}current deck'
                },
            },
            v_cracker_card_pack_b_red = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Red Deck)',
                    'Can {C:red}discard {C:attention}1',
                    'additional card',
                },
            },
            v_cracker_card_pack_b_blue = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Blue Deck)',
                    'Can {C:blue}play {C:attention}1',
                    'additional card',
                },
            },
            v_cracker_card_pack_b_yellow = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Yellow Deck)',
                    'For every {C:money}$#1#{}',
                    'earned at end of round,',
                    'earn an extra {C:money}$#2#'
                },
            },
            v_cracker_card_pack_b_green = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Green Deck)',
                    'Extra {C:red}Discards{} carry',
                    'over to the next round,',
                    'resets after {C:attention}Boss Blind{}'
                },
            },
            v_cracker_card_pack_b_black = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Black Deck)',
                    '{C:attention}+#1#{} Discard when {C:attention}Blind{}',
                    'is selected for each',
                    '{C:attention}#2#{} non-{C:attention}Common{} Jokers held'
                },
            },
            v_cracker_card_pack_b_plasma = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Plasma Deck)',
                    'Sets {C:attention}25%{} of {C:chips}Chips',
                    'and {C:mult}Mult to the higher',
                    'value before balancing'
                },
            },
            v_cracker_card_pack_b_magic = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Magic Deck)',
                    'Choose {C:attention}#1#{} extra',
                    'option in {C:tarot}Arcana Packs',
                },
            },
            v_cracker_card_pack_b_nebula = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Nebula Deck)',
                    '{C:attention}Celestial Packs{} always',
                    'contain the {C:planet}Planet',
                    'card for the last',
                    'played {C:attention}poker hand'
                },
            },
            v_cracker_card_pack_b_ghost = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Ghost Deck)',
                    '{C:spectral}Spectral{} cards appear',
                    '{C:attention}X2{} more frequently',
                    'in the shop',
                },
            },
            v_cracker_card_pack_b_abandoned = {
                name = 'Card Pack',
                text = {
                    '{C:inactive}(Abandoned Deck)',
                    'Recieve {C:tarot}The Hanged Man',
                    'when a {C:attention}playing card',
                    'is added to deck',
                    '{C:inactive}(Must have room)'
                },
            },
            v_pw_red = {
                name = "Red Deck",
                text = {
                    'Permanently',
                    'gain {C:red}+#1#{} discards',
                    'each round',
                },
            },
            v_pw_blue = {
                name = "Blue Deck",
                text = {
                    'Permanently',
                    'gain {C:blue}+#1#{} hands',
                    'per round',
                },
            },
            v_pw_yellow = {
                name = "Yellow Deck",
                text = {
                    'When redeemed:',
                    '{C:attention}Everything{} in shop',
                    'becomes free this Ante',
                    '{C:inactive}(Excludes rerolls)'
                    
                },
            },
            v_pw_green = {
                name = "Green Deck",
                text = {
                    "At end of round, earn an additional",
                    "{C:money}$#1#{s:0.85} per remaining {C:blue}Hand,",
                    "and {C:money}$#2#{s:0.85} per remaining {C:red}Discard",
                },
            },
            v_pw_black = {
                name = "Black Deck",
                text = {
                    '{C:attention}+1{} Joker Slot',
                },
            },
            v_pw_magic = {
                name = "Magic Deck",
                text = {
                    "Get {C:tarot,T:v_crystal_ball}#1#{} and {C:attention}2{} copies",
                    "of {C:tarot,T:c_fool}#3#",
                    "{C:inactive}(Gives upgrade if voucher already owned)",
                    "{C:inactive}(Must have room)",
                }
            },
            v_pw_nebula = {
                name = "Nebula Deck",
                text = {
                    "Get {C:planet,T:v_telescope}#1#{},",
                    "{C:attention}+#2#{} consumable slot",
                    "{C:inactive}(Gives upgrade if voucher already owned)",
                },
            },
            v_pw_ghost = {
                name = "Ghost Deck",
                text = {
                    "{C:spectral}Spectral{} cards may",
                    "appear in the shop,",
                    "recieve {C:spectral,T:c_hex}#1#",
                    "{C:inactive}(Must have room)",
                },
            },
            v_pw_abandoned = {
                name = "Abandoned Deck",
                text = {
                    "Destroy all {C:attention}Face Cards",
                    "in deck",
                },
            },
            v_pw_checkered = {
                name = "Checkered Deck",
                text = {
                    "Convert all {C:clubs}Clubs{} to {C:spades}Spades",
                    "and all {C:diamonds}Diamonds{} to {C:hearts}Hearts",
                },
            },
            v_pw_zodiac = {
                name = "Zodiac Deck",
                text = {
                    "Redeem {C:tarot,T:v_tarot_merchant}#1#{},",
                    "{C:planet,T:v_planet_merchant}#2#{},",
                    "and {C:attention,T:v_overstock_norm}#3#",
                    "{C:inactive}(Gives upgrade if voucher already owned)",
                },
            },
            v_pw_painted = {
                name = "Painted Deck",
                text = {
                    "{C:attention}+#1#{} Hand Size",
                },
            },
            v_pw_anaglyph = {
                name = "Anaglyph Deck",
                text = {
                    "After defeating each",
                    "{C:attention}Boss Blind{}, gain a",
                    "{C:attention,T:tag_double}#1#{},",
                    "gain a {C:attention,T:tag_double}#1#{}",
                    "for every {C:attention}Ante{} when redeemed"
                },
            },
            v_pw_plasma = {
                name = "Plasma Deck",
                text = {
                    "Balance {C:blue}Chips{} and",
                    "{C:red}Mult{} when calculating",
                    "score for played hand",
                    "{C:red}X1.5{} base Blind size",
                },
            },
            v_pw_erratic = {
                name = "Erratic Deck",
                text = {
                    "Redeem {C:attention}#1#{} Vouchers",
                    "{C:inactive}(#2#, #3#, #4#)",
                },
            },
            v_pw_erratic_collection = {
                name = "Erratic Deck",
                text = {
                    "Redeem {C:attention}#1#{} Vouchers"
                },
            },
            v_cracker_pw_golden = {
                name = "Golden Deck",
                text = {
                    'Economic {C:attention}Skip Tags{} appear',
                    '{C:attention}3X{} more frequently,',
                    'Enter the shop',
                    'after {C:attention}skipping',
                },
            },
            v_cracker_pw_rebate = {
                name = 'Rebate Deck',
                text = {
                    'If {C:money}$#1#{} {C:inactive}[#2#]{} is spent',
                    'during a single ante, create a',
                    'free {C:attention}Jumbo{} Booster Pack',
                }
            },
            v_cracker_pw_blitz = {
                name = "Blitz Deck",
                text = {
                    '{C:attention}-1{} Ante Requirement,',
                    'Redeem {C:attention,T:v_overstock_norm}#1#',
                    'and {C:attention,T:v_reroll_surplus}#2#',
                },
            },
            v_cracker_pw_catalog = {
                name = 'Catalog Deck',
                text = {
                    'Redeem {C:attention,T:v_overstock_norm}#1#',
                    '{C:attention}+1{} Voucher slot',
                    "{C:inactive}(Gives upgrade if voucher already owned)"
                }
            },
            v_cracker_pw_solar = {
                name = 'Solar Deck',
                text = {
                    '{C:planet}Planet{} cards are stronger',
                }
            },
            v_cracker_pw_white = {
                name = 'White Deck',
                text = {
                    'Recieve a {C:tarot}Tarot{} card when',
                    '{C:attention}Blind{} is selected',
                    '{C:inactive}(Must have room)'
                }
            },
            v_cracker_pw_void = {
                name = 'Void Deck',
                text = {
                    'Recieve a {C:dark_edition}Negative {C:spectral}Spectral{} card',
                    'when {C:attention}Boss Blind{} is selected'
                }
            },
            v_aij_pw_fabled = {
                name = 'Fabled Deck',
                text = {
                    '{C:legendary,E:1}Legendary{} Jokers may',
                    'appear in the {C:attention}Shop',
                }
            },
            v_aij_pw_branching = {
                name = 'Branching Deck',
                text = {
                    'Skips offer a choice',
                    'between {C:attention}3{} Tags',
                }
            },
            v_aij_pw_patchwork = {
                name = {
                    'Patchwork Deck (But not that one)',
                },
                text = {
                    'All playing cards in {C:attention}deck{},',
                    'as well as all {C:attention}future{} playing cards',
                    'recieve a {C:attention}random{} suit patch'
                },
            },
            v_paperback_pw_proud = {
                name = {
                    'Proud Deck',
                },
                text = {
                    'Add a full set of',
                    '{C:paperback_crowns}Crowns{} and {C:paperback_stars}Stars',
                    'to deck'
                },
            },
            v_paperback_pw_silver = {
                name = {
                    'Silver Deck',
                },
                text = {
                    'Get {C:attention,T:v_paperback_celtic_cross}#1#',
                    'and a copy of {C:attention,t:c_paperback_nine_of_cups}#2#',
                    '{C:inactive}(Gives upgrade if voucher already owned)'
                },
            },
        },
        Tag = {
            tag_cracker_crystal = {
                name = "Crystal Tag",
                text = {
                    "Gives {C:money}$#1#{} per {C:tarot}Tarot{}",
                    "card used this run",
                    "{C:inactive}(Will give {C:money}$#2#{C:inactive})",
                },
            },
            tag_cracker_rocket = {
                name = "Rocket Tag",
                text = {
                    "Gives {C:money}$#1#{} per {C:planet}Planet{}",
                    "card used this run",
                    "{C:inactive}(Will give {C:money}$#2#{C:inactive})",
                },
            },
            tag_cracker_wheel = {
                name = "Wheel Tag",
                text = {
                    "Add {C:dark_edition}Foil{}, {C:dark_edition}Holographic{},",
                    "or {C:dark_edition}Polychrome{} edition",
                    "to an owned Joker"
                },
            },
            tag_cracker_wheel_set = {
                name = "Wheel Tag",
                text = {
                    "Add {C:dark_edition}#1#",
                    "to an owned Joker"
                }
            },
            tag_cracker_gift = {
                name = "Gift Tag",
                text = {
                    "Redeem an {C:attention}upgraded{} version",
                    "of an owned {C:attention}Voucher",
                },
            },
            tag_cracker_loan = {
                name = "Loan Tag",
                text = {
                    "Earn {C:money}$30{} immediately,",
                    "set money to {C:money}$0",
                    "at end of next shop"
                },
            },
            tag_cracker_prismatic = {
                name = "Prismatic Tag",
                text = {
                    "Next base edition shop",
                    "Joker is free and",
                    "becomes {C:dark_edition}Prismatic",
                },
            },
        },
        Spectral = {
            c_cracker_abyss = {
                name = "Abyss",
                text = {
                    "Add {C:dark_edition}Prismatic{} to",
                    "a random {C:attention}Joker{},",
                    "{C:red}-#1#{} consumable slot",
                },
            },
        },
        Other = {
            artist_credits_cracker = {
                name = 'Credits',
                text = {
                    '{C:chips}Art:{} #1#',
                    '{C:money}Design:{} #2#',
                }
            },
            food_cracker = {
                name = 'Food Joker',
                text = {
                    'Jokers {C:attention}themed{}',
                    'around food or drink',
                }
            },
            patchwork_only = {
                name = 'Deck Voucher',
                text = {
                    'This {C:attention}Voucher',
                    'only appears in {C:attention}Patchwork Deck',
                }
            },
            concept_credits_cracker = {
                name = 'Credits',
                text = {
                    '{C:money}Design:{} #1#',
                }
            },
            d_sacrifice = {
                name = "Sacrificed",
                text = {
                    "This Joker",
                    "cannot appear for",
                    "the rest of the run",
                },
            },
            d_frozen = {
                name = "Frozen",
                text = {
                    "Cannot decay",
                    "or grow",
                }
            },
            d_purchased = {
                name = "Purchased",
                text = {
                    "Bought in shop",
                    "{C:inactive}(excl. cards in",
                    "{C:inactive}Booster Packs){}",
                }
            },
            cracker_activated = {
                name = "Activated",
                text = {
                    "Activated this run"
                }
            }
        },
        Partner={
            pnr_cracker_pride = {
                name = "Pride",
                text = {
                    "If less than {C:money}$#1#{} {C:inactive}[#2#]",
                    "was spent in shop last round,",
                    "retrigger first {C:attention}scored{}",
                    "and first {C:attention}held in hand{} card",
                },
            },
            pnr_cracker_pride_1 = {
                name = "Pride",
                text = {
                    "Retrigger first {C:attention}scored{}",
                    "and first {C:attention}held in hand{} card",
                },
            },
            pnr_cracker_performer = {
                name = "Performer",
                text = {
                    "If previous round ended with {C:attention}0{} hands left,",
                    "gain {C:blue}+#1#{} hands when {C:attention}Blind{} is selected"
                }
            },
        },
        Sleeve={
            sleeve_cracker_rebate = {
                name = "Rebate Sleeve",
                text = {
                    'For every {C:money}$#1#{} {C:inactive}[#2#]',
                    'spent while in the shop,',
                    'create a {C:attention}Tarot{} card',
                },
            },
            sleeve_cracker_blitz = {
                name = "Blitz Sleeve",
                text = {
                    'Required score scales a bit slower,',
                    '{C:attention}Small Blind{} is removed',
                },
            },
            sleeve_cracker_card_pack = {
                name = "Card Pack Testing Sleeve",
                text = {
                    "Get the {C:attention,T:v_cracker_card_pack}#1#{} Voucher"
                },
            },
        },
    },
    misc = {
        dictionary = {
            b_cracker_destroyed_cards="Destroyed Cards",
            k_cracker_inactive="inactive",
            k_cracker_inactive_ex="Inactive...",
            k_cracker_eaten_crumble_ex="Crumbled!",
            k_cracker_eaten_barrel_ex="Emptied!",
            k_cracker_bomb_explode_ex='Boom!',
            k_cracker_downgrade_ex_qu='Downgrade!?',
            k_cracker_lucky_cards='Lucky Cards',
            k_cracker_chips='Chips',
            k_cracker_maximized_ex='Maximized!',
            k_cracker_discard_falcon_ex='Clawed!',
            k_cracker_frozen_ex='Frozen!',
            k_cracker_rebate='Rebate!',
            k_plus_cracker_card='+1 Card',
            b_cracker_deck_vouchers='Deck Vouchers',
            jdis_cracker_before='Before',
            k_cracker_food='Food',
            k_cracker_plus_tag="+1 Tag",
            k_cracker_card_pack_yellow='Card Pack (Yellow Deck)',
            k_cracker_enhanced_ex='Enhanced!',
            k_cracker_sealed='Sealed!',
            k_cracker_divested_ex='Divested!',
        },
        v_dictionary = {
            a_cracker_hands_minus="-#1# Hands",
            a_cracker_card="+#1# Card",
            a_cracker_discards="+#1# Discards",
            a_cracker_discards_minus="-#1# Discards",
        },
        v_text = {
            ch_c_high_score = {
                "Score {C:attention}1e40{} or higher in a single round to win"
            },
            ch_c_plasma = {
                "Balance {C:blue}Chips{} and {C:red}Mult{} when calculating score for played hand",
            },
            ch_c_plasma_2 = {
                "{C:red}X2{} base Blind size",
            },
            ch_c_onlyjokers = {
                "Only {C:attention}Jokers{} show up in shop",
            },
            ch_c_spectral_replace_arcana = {
                "{C:spectral}Spectral{} cards replace {C:tarot}Tarot{} cards",
            },
            ch_c_all_perishable = {
                "All Jokers are {C:attention}Perishable",
            },
            ch_c_testing = {
                "This challenge is here for testing and will be {C:attention}removed/changed later{}",
            },
            ch_c_debuff_played_unsealed_cards = {
                "{C:attention}Scored{} cards without a seal become {C:attention}debuffed",
            },
        },
        labels = {
            cracker_prismatic = "Prismatic",
        }
    }
}
