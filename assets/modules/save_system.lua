local M = {}

local SAVE_PATH = sys.get_save_file("cards_game", "player_data") -- iden. aplikacji, nazwa pliku

--- Saves data to a file.
---@param data table Data to save.
---@return boolean success Whether the save operation succeeded.
function M.save(data)
	local success, result = pcall(sys.save, SAVE_PATH, data)

	if not success then
		print("SAVE ERROR: " .. tostring(result))
		return false
	end
	
	print("SAVE FILE LOCATION:", SAVE_PATH)

	return true
end

function M.load()
	local success, data = pcall(sys.load, SAVE_PATH)

	if not success then
		print("LOAD ERROR: " .. tostring(data))
		return {}
	end

	return data
end

return M