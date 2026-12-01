data:extend({
	--registering ships can fail because of wrong entity order.
	{
		type = "mod-data",
		name = "01-galleon-ship-definition",
		data_type = "cargo-ships.ship-definition",
		data = {
			name = "galleon_rail",
			engine = "galleon_engine",
			engine_scale = 0.6,
			engine_at_front = true,
		},
	},
	{
		type = "mod-data",
		name = "02-galleon-boat-definition",
		data_type = "cargo-ships.boat-definition",
		data = {
			name = "galleon",
			rail_version = "galleon_rail",
		},
	},
})

if mods["space-age"] then
	data.raw["planet"]["vulcanus"].surface_properties["sea_hostility_level"] = 10
	data.raw["planet"]["aquilo"].surface_properties["sea_hostility_level"] = 7
end
