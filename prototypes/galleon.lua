local galleon = table.deepcopy(data.raw["car"]["car"])

galleon.name = "galleon"
galleon.icon = "__galleon__/graphics/galleon_icon.png"
galleon.icon_size = 64
galleon.collision_mask = { layers = { ground_tile = true, train = true, car = true, is_object = true } }

galleon.collision_box = { { -1.2, -2.2 }, { 1.2, 4.2 } }
galleon.selection_box = { { -1.2, -0.2 }, { 1.2, 6.2 } }
galleon.localised_description = { "entity-description.galleon" }
galleon.selection_priority = 60
galleon.max_health = 1500
galleon.weight = 1000
galleon.braking_force = 300
--galleon.friction = 0.002
--galleon.friction = 0.03
--galleon.friction_force = 0.01
galleon.friction_force = 0.015
galleon.terrain_friction_modifier = 0.2
galleon.minable = { mining_time = 1, result = "galleon" }
galleon.rotation_speed = 0.010
galleon.inventory_size = 40
galleon.energy_source = { type = "void" }
if mods["space-age"] then
	galleon.surface_conditions =
	{
		{
			property = "gravity",
			min = 1
		},
		{
			property = "sea_hostility_level",
			max = 5
		}
	}
end
galleon.guns = {
	"galleon-cannon-gun",
}
galleon.allow_remote_driving = true

galleon.working_sound = {
	sound = {
		filename = "__galleon__/Sound/ship-sailing.ogg",
		volume = 0.7,
		min_speed = 0.6,
		max_speed = 0.9,
	},
	activate_sound = {
		filename = "__galleon__/Sound/ship-start.ogg",
		volume = 1,
		speed = 0.6,
	},
	deactivate_sound = {
		filename = "__galleon__/Sound/ship-start.ogg",
		volume = 1,
		speed = 0.6,
	},
	match_speed_to_activity = true,
}

galleon.stop_trigger = {
	{
		type = "play-sound",
		sound = { filename = "__galleon__/Sound/ship-start.ogg", volume = 0.5 },
	},
}

galleon.animation = {
	layers = {
		{
			priority = "low",
			direction_count = 128,
			width = 1002,
			height = 1002,
			stripes = {
				{
					filename = "__galleon__/graphics/newRend_0.png",
					width_in_frames = 8,
					height_in_frames = 8,
				},
				{
					filename = "__galleon__/graphics/newRend_1.png",
					width_in_frames = 8,
					height_in_frames = 8,
				},
			},
			shift = util.by_pixel(0, 0),
			scale = 1,
			max_advance = 0.2,
		},
	},
}

galleon.turret_animation = nil
galleon.light_animation = nil
galleon.corpse = nil

data.extend({ galleon })

data:extend({

	{
		type = "item-with-entity-data",
		name = "galleon",
		icon = "__galleon__/graphics/galleon_icon.png",
		icon_size = 64,
		subgroup = "transport",
		order = "a[water-system]-f[galleon]",
		place_result = "galleon",
		stack_size = 5,
	},
})
