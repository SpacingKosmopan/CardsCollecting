local card_database = require "assets.modules.card_database"
local rarity = require "assets.modules.rarity"

local M = {}

local rarity_order = {
	"common",
	"uncommon",
	"rare",
	"epic",
	"legendary"
}

local function roll_rarity()
	local total_chance = 0

	for _, rarity_name in ipairs(rarity_order) do
		total_chance = total_chance + rarity.levels[rarity_name].chance
	end

	local roll = math.random(1, total_chance)

	local current_chance = 0

	for _, rarity_name in ipairs(rarity_order) do
		current_chance = current_chance + rarity.levels[rarity_name].chance

		if roll <= current_chance then
			return rarity_name
		end
	end
end

local function get_cards_by_rarity(rarity_name)
	local cards = {}

	for _, card in pairs(card_database.cards) do
		if card.rarity == rarity_name then
			table.insert(cards, card)
		end
	end

	return cards
end

local function random_card(cards)
	if #cards == 0 then
		return nil
	end

	local random_index = math.random(1, #cards)

	return cards[random_index]
end

function M.generate_random_card()

	local selected_rarity = roll_rarity()

	local available_cards = get_cards_by_rarity(selected_rarity)

	local selected_card = random_card(available_cards)

	if not selected_card then
		return nil, "No cards available for rarity: " .. selected_rarity
	end

	return selected_card

end

return M