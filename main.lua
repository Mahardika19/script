local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local isDestroyed = false

local games = {
	[126884695634066] = "eccba51261ff32c9e10a0b41f4011fb9", -- Grow A Garden
}

local script_id = games[game.PlaceId]
if not script_id then
	WindUI:Notify({
		Title = "Unsupported game",
		Content = "Game is not supported!",
		Duration = 5,
		Icon = "info",
	})
	return
end

local API = loadstring(game:HttpGet("https://sdkapi-public.luarmor.net/library.lua"))()
API.script_id = script_id

-- Key system removed for no-key version

game.StarterGui:SetCore("SendNotification", {
	Title = "HukiHub",
	Text = "Script Loaded!",
	Icon = "rbxassetid://95325565305898",
	Duration = 5,
})

API.load_script()