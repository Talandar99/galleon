data:extend({
	{
		type = "technology",
		name = "galleon",
		icon = "__galleon__/graphics/galleon_tech_icon.png",
		icon_size = 256,
		prerequisites = { "steel-axe" },
		effects = {
			{ type = "unlock-recipe", recipe = "galleon" },
		},
		research_trigger = {
			type = "craft-item",
			item = "wood",
			count = 100,
		},
	},
	{
		type = "technology",
		name = "galleon-cannonball",
		icon = "__galleon__/graphics/cannonball1.png",
		icon_size = 199,
		prerequisites = { "military-science-pack", "logistic-science-pack", "galleon", "rocketry" },
		effects = {
			{ type = "unlock-recipe", recipe = "galleon-cannonball" },
		},
		unit = {
			count = 100,
			ingredients = {
				{ "automation-science-pack", 1 },
				{ "logistic-science-pack", 1 },
				{ "military-science-pack", 1 },
			},
			time = 30,
		},
	},
})
for i = 1, 7 do
	local tech = data.raw.technology["stronger-explosives-" .. i]
	if tech then
		table.insert(tech.effects, {
			type = "ammo-damage",
			ammo_category = "galleon-cannon",
			modifier = 0.075 * i,
		})
	end
end
if mods["lignumis"] then
	local technology = data.raw.technology["galleon"]
	technology.prerequisites = { "wood-science-pack" }
	technology.research_trigger = {
		type = "craft-item",
		item = "lumber",
		count = 100,
	}
end
