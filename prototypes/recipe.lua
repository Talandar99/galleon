data:extend({
	{
		type = "recipe",
		name = "galleon-cannonball",
		categories = { "advanced-crafting" },
		enabled = false,
		energy_required = 5,
		ingredients = {
			{ type = "item", name = "iron-plate", amount = 20 },
			{ type = "item", name = "coal", amount = 5 },
		},
		results = {
			{ type = "item", name = "galleon-cannonball", amount = 1 },
		},
	},
	{
		type = "recipe",
		name = "galleon",
		enabled = false,
		energy_required = 10,
		ingredients = {
			{ type = "item", name = "wood", amount = 100 },
		},
		results = {
			{ type = "item", name = "galleon", amount = 1 },
		},
	},
})

if mods["lignumis"] then
	local recipe = data.raw.recipe["galleon"]
	recipe.ingredients = { { type = "item", name = "lumber", amount = 100 } }
	recipe.categories = { "crafting", "wood-processing" }
end
