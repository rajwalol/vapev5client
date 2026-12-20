local Players = game:GetService("Players")

local SessionInfo = {}

function SessionInfo.getCurrent()
	local player = Players.LocalPlayer
	assert(player, "SessionInfo.getCurrent() must be called from a client")

	return {
		displayName = player.DisplayName,
		username = player.Name,
		userId = player.UserId,
		placeId = game.PlaceId,
	}
end

return SessionInfo
