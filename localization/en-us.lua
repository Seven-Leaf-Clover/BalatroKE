return {
    descriptions = {
      -- Stakes
         Stake = {
           -- Vanilla Stakes
             stake_blue = {
                 name = "Blue Stake",
                 text = {
                     "Required score scales",
                     "faster for each {C:attention}Ante",
                     "{s:0.8}Applies all previous Stakes"
                 },    
             },
           -- King's Edition Stakes  
             stake_bke_emerald = {
                 name = "Emerald Stake",
                 text = { 
                     "{C:attention}+1{} Shop slot",
                     "{s:0.8}Applies all previous Stakes"
                 },
             },
             stake_bke_magenta = {
                 name = "Magenta Stake",
                 text = { 
                     "Playing a {C:attention}Basic Blind{} twice in a row",
                     "applies {C:attention}Eternal{} to a random {C:attention}Joker{}",
                     "{s:0.8}Applies all previous Stakes"
                 },
             },
         },
         Back = {
       -- Vanilla Decks  
             b_black = {
                 text = {
                     "Start run with {C:attention,T:j_joker}Joker{}",
                     "{C:attention}+#1#{} Joker slot",
                     "{C:blue}-#2#{} hand"
                 },
             },
         },   
      -- Vanilla Tarots
         Tarot = {
             c_lovers = {
                 text = {
                     "Enhances {C:attention}#1#{} selected",
                     "cards to {C:attention}Wild Cards{}",
                 },
             },
         },   
      -- Vanilla Spectrals
         Spectral = {
             c_sigil = {
                 text = {
                     "Converts all cards in",
                     "hand to {C:attention}selected suit{},",
                     "lose {C:attention}25%{} of your money",
                 },
             },
         },
       -- Vanilla Vouchers  
         Voucher = {
             v_magic_trick = {
                 text = {
                     "{C:attention}Playing cards{} from your",
                     "deck can be purchased",
                     "from the {C:attention}shop",
                 },
             },  
             v_illusion = {
                 text = {
                     "{C:attention}Playing cards{} in shop",
                     "may have an added",
                     "{C:dark_edition}Edition{} and/or {C:attention}Seal{}",
                 },
             },
         },    
       -- Vanilla Tags 
         Tag = {
            tag_uncommon = {
                text = { 
                    "Shop has a {C:attention}25%{} off",
                    "{C:green}Uncommon Joker",
                    "{C:inactive,s:0.8}(Without Stickers)",
                }
            },
            tag_rare = {
                text = { 
                    "Shop has a {C:attention}25%{} off",
                    "{C:red}Rare Joker",
                    "{C:inactive,s:0.8}(Without Stickers)", 
            }
            },
            tag_negative = {
                text = { 
                    "Next base edition shop",
                    "Joker is {C:attention}25%{} off and",
                    "becomes {C:dark_edition}Negative",
                    "{C:inactive,s:0.8}(Without Stickers)",
                }
            },
            tag_foil = {
                text = { 
                    "Next base edition shop",
                    "Joker is {C:attention}25%{} off and",
                    "becomes {C:dark_edition}Foil",
                    "{C:inactive,s:0.8}(Without Stickers)",
                }
            },
            tag_holo = {
                text = {
                    "Next base edition shop",
                    "Joker is {C:attention}25%{} off and",
                    "becomes {C:dark_edition}Holographic",
                    "{C:inactive,s:0.8}(Without Stickers)",
                }
            },
            tag_polychrome = {
                text = {
                    "Next base edition shop",
                    "Joker is {C:attention}25%{} off and",
                    "becomes {C:dark_edition}Polychrome",
                    "{C:inactive,s:0.8}(Without Stickers)",
                }
            },
            tag_meteor = {
                text = { 
                    "Upgrade {C:attention}5{} random",
                    "{C:attention}poker hands",
                }
            },
            tag_orbital = {
                text = { 
                    'Upgrade most played',
                    '{C:attention}poker hand{} by',
                    '{C:attention}#1#{} levels',
                }
            },
            tag_ethereal = {
                text = { 
                    'Gives a free',
                    '{C:spectral}Jumbo Spectral Pack'
                }
            },
            tag_top_up = {
                text = { 
                    '{C:attention}Fill{} consumable slots',
                    'with {C:tarot}Tarot{} cards'
                }
            },
            tag_buffoon = {
                text = { 
                    'Gives a free',
                    '{C:attention}Jumbo Buffoon Pack'
                }
            },
            tag_d_six = {
                text = { 
                    'Next shop obtain',
                    '{C:attention}3{} free {C:green}Rerolls{}'
                }
            },
            tag_standard = {
                name = "Shrinking Tag",
                text = { 
                    "{C:attention}Jokers{} appear {C:attention}#1#%{}",
    		    "less often in",
    		    "the next shop",
                }
            },
            tag_charm = {
                text = { 
                    "Next shop gains",
    		    "{C:attention}#1#{} {C:tarot}Arcana Packs",
                }
            },
        }, 
        Joker = {
          --- Vanilla Jokers
           -- Common Jokers
            j_ticket = {
                 name = "Golden Ticket",
	         text = {
		     "{C:attention}Booster Packs{} cost {C:money}$#1#{}",
		     "less per {C:attention}Gold Card{}",
		     "in your {C:attention}full deck",
		     "{C:inactive}(Currently {C:money}$#2#{} {C:inactive}less)"
				
	         },
	    },
	    j_riff_raff = {
                 name = "Riff-Raff",
	         text = {
		     "When {C:attention}Blind{} is selected",
		     "or skipped, create",
                     "a {C:blue}Common{C:attention} Joker",
                     "{C:inactive}(Must have room)",
				
	         },
	    },
	    j_glass = {
                name = "Pristine Joker",
	        text = {
		    "Each played card earns",
	            "{C:money}$#1#{} for every {C:attention}Glass Card{}",
    		    "in scoring hand",
	        },
	    },
	    j_steel_joker = {
                name = "Steel Joker",
	        text = {
		    "Retrigger {C:attention}last{} played card",
                    "used in scoring once per",
                    "{C:attention}Steel Card{} held in hand"
	        },
	    },
	    j_stone = {
                name = "Stone Joker",
	        text = {
		    "Played {C:attention}Stone Cards{} give",
                    "{C:attention}+1{} hand size when",
                    "scored for this round",
                    "{C:inactive}(Currently {C:attention}+#1#{} {C:inactive}hand size)"
	        },
	    },
	    j_hanging_chad = {
                name = "Hanging Chad",
	        text = {
		    "Retrigger the first",
      		    "{C:attention}#1#{} played cards",
      		    "used in scoring"
	        },
	    },
	    j_golden = {
                name = "Golden Joker",
	        text = {
		    "Earn {C:money}$#1#{} when a {C:attention}Blind{}",
    		    "is selected or skipped"
	        },
	    },
	    j_reserved_parking = {
                name = "Reserved Parking",
	        text = {
		    "{C:attention}+#1#{} consumable slot",
    		    "{C:mult}+#2#{} Mult"
	        },
	    },
	    j_square = {
                name = "Square Joker",
	        text = {
		    "Rerolls cost {C:money}$#1#{} less",
    		    "and offer {C:attention}+#2#{} card"
	        },
	    },
	   -- Uncommon Jokers
            j_castle = {
                 name = "Castle",
	         text = {
		     "{V:1}#1#{} and {V:2}#2#{}",
   		     "can't be {C:attention}debuffed{}",
   		     "{s:0.8}Suits change every round",
	         },
	    },
	    j_cartomancer = {
                 name = "Cartomancer",
	         text = {
		     "Create a {C:tarot}Tarot{}",
                     "card when {C:attention}Blind{} is",
                     "selected or skipped",
                     "{C:inactive}(Must have room)",	
	         },
	    },
	    j_idol = {
                 name = "The Idol",
	         text = {
		     "Each played {C:attention}#1#",
                     "of {V:1}#2#{} creates",
                     "a {C:attention}Tag{} when scored",
                     "{s:0.8}Card changes every round",
	         },
	    },
	    j_midas_mask = {
                 name = "Midas Mask",
	         text = {
		     "Adjacent Jokers have a",
   		     "{C:green}#1# in #2#{} chance to earn",
   		     "their {C:attention}sell cost{} when",
   		     "shop is {C:attention}rerolled{}",
	         },
	    },
	    j_acrobat = {
                 name = "Acrobat",
	         text = {
		     "{X:mult,C:white}X#1#{} Mult on hand played",
       		     "right after a {C:attention}discard{}",
	         },
	    },
            j_dusk = {
                 name = "Dusk",
	         text = {
		     "Retrigger all played",
      		     "cards in hand played",
   		     "after your {C:attention}last{} discard",
	         },
	    },  
	    j_burglar = {
                 name = "Burglar",
	         text = {
		     "When {C:attention}Blind{} is selected,",
     		     "move all discards",
     		     "into hands",
	         },
	    },
	    j_bootstraps = {
                 name = "Bootstraps",
	         text = {
		     "{X:mult,C:white}X#1#{} Mult for",
                     "every {C:money}$#2#{} you have",
                     "{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)",
	         },
	    },
	    j_fibonacci = {
                name = "Fibonacci",
	        text = {
		    "Each played {C:attention}Ace{},",
                    "{C:attention}2{}, {C:attention}3{}, {C:attention}5{}, or {C:attention}8{} gives",
                    "{C:mult}+#1#{} Mult and {C:chips}+#2#{} Chips",
                    "when scored",
	        },
	    },
	    j_fortune_teller = {
                name = "Fortune Teller",
	        text = {
		    "Initial cards in every",
     		    "shop are {C:tarot}Tarots{}",
	        },
	    },
	    j_erosion = {
                name = "Erosion",
	        text = {
		    "{X:mult,C:white}X#1#{} Mult for each",
                    "card below {C:attention}#3#{}",
                    "in your full deck",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
	        },
	    },
	    j_seance = {
                name = "Séance",
	        text = {
     		    "{C:spectral}Spectral{} cards may",
     		    "appear in the shop",
	        },
	    },
	    j_bull = {
                name = "Bull",
	        text = {
     		    "If played hand contains",
    		    "a {C:attention}Straight{} during a",
   	            "{C:attention}Boss Blind{}, disable it",
	        },
	    },
	    j_flash = {
                 name = "Flash Card",
	         text = {
		     "This Joker gains {X:mult,C:white} X#1# {} Mult",
    		     "per {C:attention}reroll{} in the shop",
     		     "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
	         },
	    },
	    j_trousers = {
                 name = "Spare Trousers",
	         text = {
		     "If played hand contains",
     		     "a {C:attention}#1#{}, scored {C:attention}ranks{}",
     		     "are shuffled to the",
     		     "top of your deck",
	         },
	    },
	    j_ceremonial = {
                 name = "Ceremonial Dagger",
	         text = {
		     "When {C:attention}Blind{} is selected or",
   		     "skipped, destroy {C:attention}Joker{} to",
   		     "the right and create",
   		     "a {C:dark_edition}Negative{} {C:tarot}Tarot{}",
	         },
	    },
	    j_matador = {
                 name = "Matador",
	         text = {
		     "{C:attention}Boss Blinds{} require",
   		     "{C:attention}50%{} more chips to",
    		     "beat and give {C:attention}#2#{}",
   		     "Tags when defeated",
	         },
	    },
	    j_to_the_moon = {
                 name = "To the Moon",
	         text = {
		     "Sell this card during a {C:attention}Blind{}",
  	 	     "to redeem {C:attention,T:v_seed_money}#1#{},",
		     "if you already own",
    		     "it redeem {C:attention,T:v_money_tree}#2#{}",
	         },
	    },
	    j_marble = {
                 name = "Marble Joker",
	         text = {
		     "When {C:attention}destroying{} cards,",
    		     "also destroy {C:attention}1{} card from",
   		     "your deck with one of",
   		     "the destroyed {C:attention}ranks",
	         },
	    },
	    j_loyalty_card = {
	         name = "Loyalty Card",
	         text = {
		     "If {C:attention}Blind{} is defeated scoring",
   		     "only {V:1}#1#{} and {V:2}#2#{}, add",
   		     "a {C:attention}Voucher{} to the next shop",
    		     "{s:0.8}Suits change every round",
	         },
	    },
	  -- Description polishing
	    j_vampire = {
                 name = "Vampire",
	         text = {
		     "This Joker gains {X:mult,C:white} X#1# {} Mult",
                     "per scoring {C:attention}Enhanced card{}",
                     "played and removes",
                     "their {C:attention}Enhancement",
                     "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
	         },
	    },
	    j_flower_pot = {
                 name = "Flower Pot",
	         text = {
		     "{X:mult,C:white} X#1# {} Mult if poker",
                     "hand contains a",
                     "{C:clubs}Club{}, {C:hearts}Heart{}, {C:spades}Spade{}",
                     "and {C:diamonds}Diamond{} card",
	         },
	    },
	  -- Rare Jokers  
	    j_drivers_license = {
                 name = "Driver's License",
	         text = {
		     "{X:mult,C:white}X#1#{} Mult for every level",
   		     "over {C:attention}1{} that all {C:attention}9{} basic",
    		     "{C:attention}poker hands{} share",
   		     "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
	         },
	    },
	    j_wee = {
                 name = "Wee Joker",
	         text = {
		     "{C:attention}Jokers{} appear",
   		     "{C:attention}#1#%{} less often",
    		     "in the shop",
	         },
	    },
	    j_hit_the_road = {
                 name = "Hit the Road",
	         text = {
		     "This Joker gains {X:mult,C:white}X#1#{} Mult",
    		     "when a {C:attention}consumable{} is used",
   		     "during a {C:attention}Blind{}, resets",
   		     "when blind is defeated",
    		     "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)"
	         },
	    },
	   -- Description polishing
	    j_invisible = {
                 name = "Invisible Joker",
	         text = {
		     "After {C:attention}#1#{} rounds, sell",
                     "this card to {C:attention}Duplicate{}",
                     "a random Joker",
                     "{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#)",
	         },
	    },
	  --- BalatroKE Jokers
	   -- Common Jokers
	    j_bke_c_culture = {
                 name = "Counter Culture",
	         text = {
		     "{C:blue}Common{} Jokers appear",
		     "{C:attention}10%{} less often per {C:attention}Wild{}",
		     "card in your {C:attention}full deck{}",
		     "{C:inactive}(Currently {C:attention}#3#%{}{C:inactive})"	
	         },
	    },
	    j_bke_glitter = {
                 name = "Glitter!",
	         text = {
		     "All played {C:attention}Stone{} cards",
		     "without an {C:dark_edition}Edition{}",
		     "gain {C:dark_edition}Polychrome{}"
				
	         },
	    },
	    j_bke_not_a_toy = {
                 name = "It's not a toy",
	         text = {
		     "{C:attention}Steel Cards{} are shuffled",
		     "to the top of your",
		     "deck during a {C:attention}Blind{}"
	         },
	    },
	    j_bke_ninth_pocket = {
                 name = "Ninth Pocket",
	         text = {
		     "{C:attention}+#1#{} Consumable slot for",
    		     "every {C:attention}#2#{} {C:attention}Wild{} cards",
    		     "in your full deck",
   		     "{C:inactive}(Currently {C:attention}+#3#{C:inactive})",
	         },
	    },
	    j_bke_hand_of_glory = {
                 name = "Hand of Glory",
	         text = {
		     "{C:attention}Gold Cards{} are shuffled",
		     "to the top of your deck",
		     "when {C:attention}#1#{} discards remain"
	         },
	    },
	    j_bke_big_ear = {
                 name = "Big Ear",
	         text = {
	             "Each {C:attention}Steel Card{} held",
		     "in hand creates the",
                     "{C:planet}Planet{} card for final",
                     "{C:attention}poker hand{} of round",
                     "{C:inactive}(Must have room)"
	         },
	    },
	    j_bke_clarity = {
                 name = "Clarity",
	         text = {
                     "Create a {C:tarot}Tarot{} card",
                     "every {C:attention}#1#{} {C:inactive}[#2#]{} {C:attention}Wild{}",
                     "cards scored"
	         },
	    },
	    j_bke_market = {
                 name = "Market",
	         text = {
                     "Next shop gains a",
                     "free {C:green}Reroll{} when a",
                     "{C:attention}Glass{} card scores",
                     "{C:inactive}({C:attention}+#1#{}{C:inactive} free rerolls)"
	         },
	    },
	    j_bke_emporium = {
                 name = "Emporium",
	         text = {
                     "Next shop gains a",
                     "{C:attention}Booster Pack{} when",
                     "a {C:attention}Glass{} card scores",
                     "{C:inactive}({C:attention}+#1#{}{C:inactive} Booster Packs)"
	         },
	    },
	    j_bke_skip_stones = {
                 name = "Skipping Stones",
	         text = {
		     "If discarded hand contains",
                     "a {C:attention}Stone Card{}, it's refunded"
	         },
	    },
	   -- Uncommon Jokers  
	    j_bke_blood_money = {
                 name = "Blood Money",
	         text = {
		     "Each {C:attention}Gold Card{} held in",
		     "hand gives {C:mult}+#1#{} Mult for",
		     "every {C:money}$#2#{} you have",
		     "{C:inactive}(Currently {C:red}+#3#{C:inactive} Mult)"
	         },
	    },
	    j_bke_flood = {
                 name = "Flood",
	         text = {
		     "{C:attention}+#1#{} hand size for",
   		     "every {C:attention}#2#{} {C:attention}Bonus{} cards",
   		     "in your full deck",
   		     "{C:inactive}(Currently {C:attention}+#3#{C:inactive})",
	         },
	    },
	    j_bke_thousand_cuts = {
                 name = "Thousand Cuts",
	         text = {
		     "{C:attention}Bonus Cards{} give a {C:attention}tenth{}",
		     "of their rank as {X:red,C:white}XMult{}"
	         },
	    },
	    j_bke_high_voltage = {
                 name = "High Voltage",
	         text = {
		     "Scoring {C:attention}Mult Cards{} have a",
   		     "{C:green}#1# in #2#{} chance to retrigger",
    		     "each adjacent scoring card",
	         },
	    },
	    j_bke_battery = {
                 name = "Battery",
	         text = {
		     "This Joker gains",
		     "{X:red,C:white}X#2#{} Mult every",
		     "{C:attention}Mult{} card scored",
		     "{C:inactive}(Currently {X:red,C:white}X#1#{C:inactive} Mult)"
	         },
	    },
	    j_bke_lucky = {
                 name = "Lucky?",
	         text = {
		     "{C:attention}Lucky Cards{} gain",
   		     "a {C:green}#1# in #2#{} chance",
   		     "to win a {C:spectral}Deja Vu{}",
   		     "{C:inactive}(Must have room)",
	         },
	    },
	    j_bke_tempest = {
                 name = "Tempest",
	         text = {
		     "{C:attention}Mult Cards{} have a",
    		     "{C:green}#1# in #2#{} chance to",
   		     "destroy a random",
   		     "card {C:attention}held in hand",
	         },
	    },
	    j_bke_raffle_card = {
                 name = "Raffle Ticket",
	         text = {
		     "{C:attention}Lucky Cards{} gain",
   		     "a {C:green}#1# in #2#{} chance",
   		     "to win a {C:attention}Tag{}",
	         },
	    },
	    j_bke_prime_cut = {
                 name = "Prime Cut",
	         text = {
    		     "Retrigger all played",
   		     "{C:attention}Bonus Cards{} once for",
   		     "each played card",
    		     "that doesn't score",
	         },
	    },
	  -- Rare Jokers
	    j_bke_monopoly = {
                 name = "Monopoly",
	         text = {
		     "{X:red,C:white} X#1# {} Mult until end",
                     "of {C:attention}Ante{} if you",
                     "empty a {C:attention}shop",
                     "{C:inactive}(#2#)"
	         },
	    },
	    j_bke_double_feature = {
                 name = "Double Feature",
	         text = {
		     "Vouchers cost {C:money}$#1#{} more",
           	     "and redeem their",
           	     "{C:attention}upgrade{} when bought"
	         },
	    },
	    j_bke_occultist = {
                 name = "Occultist",
	         text = {
      		     "{C:tarot}Tarots{} in the shop are",
    		     "replaced by {C:spectral}Spectrals{}"
	         },
	    },
	    j_bke_clover = {
                 name = "Clover",
	         text = {
		     "{C:green,E:1}Good{} things",	
		     "will come"
	         },
	    },
        },
        Other = {
            bke_emerald_sticker = {
                name = "Emerald Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Emerald",
                    "{C:attention}Stake{} difficulty",
                },
            },
            bke_magenta_sticker = {
                name = "Magenta Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Magenta",
                    "{C:attention}Stake{} difficulty",
                },
            },
        },
        Mod = {
            BalatroKE = {
                name = "BalatroKE", 
                text = {
                    "{C:money}Balatro: King's Edition",
                    "",
                    "{s:1.0}A systematic improvement of Balatro.",
                    "{s:1.0}Made with a lot of luck and love {}{C:dark_edition,E:1,s:1.1}<3{}",
                },
            },
        },    
    },
    misc = {
        dictionary = {
           -- Config Tab  
             bke_requires_restart = "Requires Restart",
             bke_title_screen = 'Gold Menu!',
             bke_title_screen_info = {
                                  "{C:money,E:2}King's Edition{} own title screen!",
             },
           -- Credits Tab
             bke_credits_title = "Balatro: King's Edition",
	     bke_credits_clover = "Design and Code: {C:green,E:1}Clover{}!",
	     bke_credits_art = {
	     		    "Art: {C:green,E:1}Clover{} with good help from the",
	     		    "{C:8b61ad,E:2}All in Jest{} art team and {C:planet}c{}o{C:legendary}m{}{C:money}y{}{X:white,C:default}k{}el!",
	     },
	     bke_credits_thanks = { 
	     		       "Thanks to everyone who has ever made a",
	     		       "mod, it would have been imposible to make",
	     		       "this without your work to build from {C:dark_edition,E:1}<3{}",
	     },		  	 	         
           -- Tags
             bke_meteor = "5 Hands",
           -- Jokers  
             bke_glitter = "Shiny!",
             bke_toy_1 = "THUNK!",
             bke_toy_2 = "ting!",
             bke_toy_3 = "Clang!",
             bke_plus_one = "+1!",
             bke_plus_hand = "+1 Hand!",
             bke_swoosh = "Swoosh!",
             bke_hog = "Behold!",
             bke_plus_reroll = "+1 Reroll",
             bke_plus_booster = "+1 Booster",
             bke_plus_voucher = "+1 Voucher",
             bke_plus_tag = "+1 Tag",
             bke_full = "Let's Play!",
             bke_empty = "Again!",
             bke_bull = "Stomp!",
             bke_matador = "Bring It!",
             bke_spares = "Found them!",
             bke_on_moon = "On the Moon!",
             bke_clover = "Lucky!",
             bke_failed = "Failed!",
             bke_loyal = "Loyal!",
             bke_storm = "Thunderstruck!",
        },
        v_dictionary = {
           -- Jokers
             bke_gazer = "#1# Hands",
             bke_poly_active = "Active",
             bke_poly_inactive = "Inactive",
             bke_marble = "#1# Destroyed!",
        },
    },
}    
        
