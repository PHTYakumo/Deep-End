dofile_once("data/scripts/lib/utilities.lua")

local entity_id = GetUpdatedEntityID()
local p = EntityGetWithTag( "deep_end_bin" )

if #p == 0 and GameGetRealWorldTimeSinceStarted() <= 120 then
	local x, y = EntityGetTransform( entity_id )
	SetRandomSeed( x, y )
	
	PhysicsApplyTorque( EntityLoad( "data/entities/buildings/physics_worm_deflector_crystal.xml", 277, -160 ), 999 )
	if ModSettingGet( "DEEP_END.HEAVEN_OR_HELL" ) then EntityLoad( "data/entities/items/pickup/pouch_static.xml", 60, -425 ) end
		
	EntityLoad( "data/entities/items/pickup/powder_stash.xml", 50, -400 )
	EntityLoad( "data/entities/items/pickup/powder_stash.xml", 60, -400 )
	EntityLoad( "data/entities/items/pickup/powder_stash.xml", 70, -400 )

	EntityLoad( "data/entities/items/pickup/recycling_bin.xml", 353, -247 )
	EntityLoad( "data/entities/props/physics_barrel_burning_starting.xml", 820, -90 )

	EntityLoad( "data/entities/items/shop_potion_start_00.xml", 349, -179 )
	EntityLoad( "data/entities/items/shop_potion_start_00.xml", 356, -182 )
	EntityLoad( "data/entities/items/shop_potion_start_00.xml", 363, -185 )

	local opts = { "gas", "fart", "fungal", "polar", "sewer", "smuggling" }
	local rrnd = Random( 1, #opts ) + Random( 2, 5 )

	for i=1,rrnd do
		EntityLoad( "data/entities/buildings/biome_modifiers/" .. opts[Random( 1, #opts )] .. "_pipe_spawner.xml", Random( 200, 500 ), 75 )
	end

	local opts = {
		"props/pumpkin_01", "props/pumpkin_02", "props/pumpkin_03",
		"props/pumpkin_04", "props/pumpkin_05", "items/easter/beer_bottle"
	}

	for i=1,#opts do
		local rx = Random( 1, 5 )
		local ry = Random( 1, 5 )

		rrnd = math.min(rx, ry) + 5*math.floor(i/6) - 3

		x = 230 + math.floor( ry^2 ) + 20 * ( rx - 1 ) + 100 * rrnd
		y = -( 108 + rx + ry + rrnd )

		for j=1,rrnd do EntityLoad( "data/entities/" .. opts[i] .. ".xml", x, y ) end
	end

	if ModSettingGet( "DEEP_END.FESTIVAL_EVENTS" ) then
		local friend_rnd = Random( -345, 345 )

		if ( friend_rnd == 284 ) or ( friend_rnd == 22 ) then
			EntityLoad( "data/entities/animals/friend.xml", 277, -250 )

			SetRandomSeed( friend_rnd, x + y )
			local killer_rnd = Random( 10, 25 )

			for i=1,killer_rnd do
				local killer_id = EntityLoad( "data/entities/animals/ultimate_killer.xml", Random( -50, 50 ) + 300, Random( -35, 35 ) - 117 )

				local hcomp = EntityGetFirstComponent( killer_id, "BossHealthBarComponent" )
				if hcomp ~= nil then EntityRemoveComponent( killer_id, hcomp ) end
			end
		else
			local fox_num = math.max( math.floor( friend_rnd^0.5 / 32 ), 1 )
			for i=1,fox_num do EntityLoad( "data/entities/animals/fox.xml", 101+math.floor(124*i/fox_num), -81-math.floor(44*i/fox_num) ) end

			EntityAddComponent( EntityLoad( "data/entities/animals/fox.xml", 277, -135 ), "LuaComponent", 
			{
				script_death="data/scripts/animals/mr_fox_death.lua",
				execute_every_n_frame="-1",
				remove_after_executed="0",
			} )

			EntityLoad( "data/entities/animals/ultimate_killer.xml", 380, -135 )

			for i=1,10 do EntityLoad( "data/entities/animals/gazer.xml", x+960+16*i, y-144-16*i ) end
		end
	end

	-- the birth date of this mod
	local year, month, day = GameGetDateAndTimeLocal()
	if month == 10 and day >= 5 and day <= 29 then EntityLoad( "data/items_gfx/deep_end_map/yakumoran.xml", 415, -385 ) end
	
	EntityKill( entity_id )
end