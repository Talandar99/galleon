require("prototypes/surface-properties.lua")
require("prototypes/cannon.lua")
if mods["cargo-ships"] then
	require("prototypes/cargo_ships_compat.lua")
end
require("prototypes/galleon.lua")
require("prototypes/recipe.lua")
require("prototypes/technology.lua")

data:extend({
	{
		type = "custom-input",
		name = "enter-vehicle",
		enabled_while_spectating = true,
		order = "a",
		key_sequence = "",
		linked_game_control = "toggle-driving",
	},
})
