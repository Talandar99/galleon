data:extend({
	{
		type = "smoke-with-trigger",
		name = "galleon-cannon-smoke",
		flags = { "not-on-map" },
		show_when_smoke_off = true,
		animation = {
			filename = "__base__/graphics/entity/smoke/smoke.png",
			priority = "high",
			width = 152,
			height = 120,
			frame_count = 60,
			line_length = 5,
			animation_speed = 0.25,
			scale = 2.0,
			shift = { 0, 0 },
		},
		slow_down_factor = 0,
		affected_by_wind = true,
		cyclic = false,
		duration = 90,
		fade_away_duration = 60,
		spread_duration = 15,
		start_scale = 1.0,
		end_scale = 3.0,
		color = { r = 0.05, g = 0.05, b = 0.05, a = 0.8 },
	},
	{
		type = "trivial-smoke",
		name = "galleon-cannon-trail",
		duration = 45,
		fade_away_duration = 30,
		spread_duration = 5,
		start_scale = 0.2,
		end_scale = 0.5,
		color = { r = 0.2, g = 0.2, b = 0.2, a = 0.5 },
		affected_by_wind = true,
		animation = {
			filename = "__base__/graphics/entity/smoke/smoke.png",
			width = 152,
			height = 120,
			frame_count = 60,
			line_length = 5,
			animation_speed = 0.25,
			scale = 0.5,
		},
	},
	{

		type = "ammo-category",
		name = "galleon-cannon",
		icon = "__galleon__/graphics/cannonball1.png",
		icon_size = 199,
	},
	{
		type = "projectile",
		name = "galleon-cannonball-projectile",
		flags = { "not-on-map" },
		acceleration = 0.015,
		animation = {
			filename = "__galleon__/graphics/cannonball.png",
			frame_count = 1,
			width = 500,
			height = 500,
			priority = "high",
			blend_mode = "normal",
			scale = 0.10,
		},
		light = { intensity = 0.5, size = 10 },
		smoke = {
			{
				name = "galleon-cannon-trail",
				deviation = { 0.1, 0.1 },
				frequency = 1,
				position = { 0, 0 },
				starting_frame = 3,
				starting_frame_deviation = 5,
				starting_frame_speed = 0,
				starting_frame_speed_deviation = 5,
			},
		},
		action = {
			type = "direct",
			action_delivery = {
				type = "instant",
				target_effects = {
					{
						type = "damage",
						damage = { amount = 300, type = "physical" },
					},
					{
						type = "create-entity",
						entity_name = "galleon-cannon-smoke",
					},
				},
			},
		},
		final_action = {
			type = "direct",
			action_delivery = {
				type = "instant",
				target_effects = {
					{
						type = "create-entity",
						entity_name = "big-explosion",
					},
					{
						type = "nested-result",
						action = {
							type = "area",
							radius = 6,
							action_delivery = {
								type = "instant",
								target_effects = {
									{
										type = "damage",
										damage = { amount = 250, type = "explosion" },
									},
								},
							},
						},
					},
					{
						type = "create-entity",
						entity_name = "explosion-hit",
					},
				},
			},
		},
	},
	{
		type = "ammo",
		name = "galleon-cannonball",
		icon = "__galleon__/graphics/cannonball1.png",
		icon_size = 199,
		ammo_category = "galleon-cannon",
		magazine_size = 1,
		subgroup = "ammo",
		order = "d[rocket]-z[galleon-cannonball]",
		stack_size = 50,
		ammo_type = {
			category = "galleon-cannon",
			target_type = "direction",
			action = {
				type = "direct",
				action_delivery = {
					type = "projectile",
					projectile = "galleon-cannonball-projectile",
					starting_speed = 0.4,
					direction_deviation = 0.02,
					range_deviation = 0.02,
					max_range = 75,
					source_effects = {
						{
							type = "create-entity",
							entity_name = "galleon-cannon-smoke",
						},
						{
							type = "create-entity",
							entity_name = "explosion-gunshot",
						},
					},
				},
			},
		},
	},
	{
		type = "gun",
		name = "galleon-cannon-gun",
		icon = "__galleon__/graphics/cannonball1.png",
		icon_size = 199,
		subgroup = "gun",
		order = "a[basic-clips]-z[galleon-cannon]",
		attack_parameters = {
			type = "projectile",
			ammo_category = "galleon-cannon",
			cooldown = 60,
			movement_slow_down_factor = 0,
			projectile_creation_distance = 3.0,
			projectile_center = { 0, 0 },

			range = 150,
			sound = {
				{
					filename = "__galleon__/Sound/cannonSound.ogg",
					--volume = 1.5,
					volume = 3.0,
				},
			},
		},
		stack_size = 1,
	},
})
