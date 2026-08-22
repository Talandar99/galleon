-------------------------------------------------------------------------------
-- Storage Initialization
-------------------------------------------------------------------------------
local function initialize_mod()
	if storage then
		storage.galleon_drivers = storage.galleon_drivers or {}
		storage.driving_locks = storage.driving_locks or {}
	end
end

script.on_init(initialize_mod)
script.on_configuration_changed(initialize_mod)

-------------------------------------------------------------------------------
-- Logic
-------------------------------------------------------------------------------
local function board_galleon(player, character, ship)
	character.teleport(ship.position)

	if not ship.get_driver() then
		ship.set_driver(character)
		storage.galleon_drivers[character.unit_number] = ship
		return true
	elseif ship.type == "car" and not ship.get_passenger() then
		ship.set_passenger(character)
		storage.galleon_drivers[character.unit_number] = ship
		return true
	elseif player and player.valid then
		player.print("Ship is occupied!")
		return false
	end
end

local function disembark_galleon(player, character, vessel)
	local landing_spot = player.surface.find_non_colliding_position("character", vessel.position, 15, 0.5)

	if landing_spot then
		if vessel.get_driver() == character then
			vessel.set_driver(nil)
		elseif vessel.get_passenger() == character then
			vessel.set_passenger(nil)
		end

		storage.galleon_drivers[character.unit_number] = nil
		character.teleport(landing_spot)
		return true
	elseif player and player.valid then
		player.print("No safe land found!")
		return false
	end
end

-------------------------------------------------------------------------------
-- Event Handlers
-------------------------------------------------------------------------------
script.on_event("enter-vehicle", function(ev)
	if not script.active_mods["cargo-ships"] then
		local p = game.get_player(ev.player_index)
		if not (p and p.valid and p.character) then
			return
		end

		local char = p.character
		local current_vehicle = char.vehicle

		-- 1. Disembarking
		if current_vehicle and current_vehicle.valid and current_vehicle.name == "galleon" then
			storage.driving_locks[p.index] = { tick = game.tick, action = "exit", vessel = current_vehicle }
			disembark_galleon(p, char, current_vehicle)
			return
		end

		-- 2. Boarding
		if not current_vehicle then
			local ship = p.surface.find_entities_filtered({
				position = char.position,
				radius = 12,
				name = "galleon",
			})[1]

			if ship then
				storage.driving_locks[p.index] = { tick = game.tick, action = "enter", ship = ship }
				board_galleon(p, char, ship)
			end
		end
	end
end)

script.on_event(defines.events.on_player_driving_changed_state, function(ev)
	if not script.active_mods["cargo-ships"] then
		local p = game.get_player(ev.player_index)
		if not (p and p.valid and p.character) then
			return
		end

		local lock = storage.driving_locks[p.index]
		if lock and lock.tick == game.tick then
			if lock.action == "enter" and lock.ship and lock.ship.valid and not p.character.vehicle then
				board_galleon(p, p.character, lock.ship)
			elseif
				lock.action == "exit"
				and lock.vessel
				and lock.vessel.valid
				and p.character.vehicle == lock.vessel
			then
				disembark_galleon(p, p.character, lock.vessel)
			end
			storage.driving_locks[p.index] = nil
		end
	end
end)
