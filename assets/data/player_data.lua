---@class CardCollectionEntry
---@field quantity number Number of owned copies
---@field level number Card upgrade level

---@class PlayerData
---@field cards table<string, CardCollectionEntry> Collected cards

local M = {}

---@type PlayerData
M.data = {
	cards = {}
}

--- Adds a card to the player's collection.
---@param card_id string
---@param quantity integer
function M.add_card(card_id, quantity)
	print("Adding " .. card_id .. " in quantity of " .. quantity)
	
	local card = M.data.cards[card_id]

	if card then
		card.quantity = card.quantity + quantity
		print("New quantity: " .. card.quantity)
	else
		M.data.cards[card_id] = {
			quantity = quantity,
			level = 1
		}
		print("NEW CARD FOUND!")
	end
end

--- Returns the quantity of a specific card.
---@param card_id string
---@return integer
function M.get_card_quantity(card_id)
	local card = M.data.cards[card_id]

	if not card then
		return 0
	end

	return card.quantity
end

return M