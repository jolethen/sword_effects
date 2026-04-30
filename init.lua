-- Sword Effects Mod v1.2 (The "No-Fail" Version)

minetest.register_tool("sword_effects:test_sword", {
    description = "FX Test Sword",
    inventory_image = "default_tool_steelsword.png",
    tool_capabilities = {
        full_punch_interval = 0.8,
        max_drop_level = 1,
        groupcaps = {
            fleshy = {times={[1]=2.0, [2]=0.80, [3]=0.40}, uses=20, maxlevel=1},
        },
        damage_groups = {fleshy=6},
    },

    on_use = function(itemstack, user, pointed_thing)
        local pos = user:get_pos()
        local dir = user:get_look_dir()
        
        -- Position the slash in front of the player
        local spawn_pos = {
            x = pos.x + dir.x * 1.5,
            y = pos.y + 1.5 + dir.y * 1.5,
            z = pos.z + dir.z * 1.5
        }

        -- THE FIX: We use a procedural texture string. 
        -- If you have a file named sword_slash.png, it will use that.
        -- If NOT, it falls back to a bright cyan inventory cube so it won't error.
        local effect_texture = "sword_slash.png^[fallback:([inventorycube{00ffff66{00ffff66{00ffff66)"

        minetest.add_particle({
            pos = spawn_pos,
            velocity = {x=0, y=0, z=0},
            acceleration = {x=0, y=0, z=0},
            expirationtime = 0.2, 
            size = 12,
            collisiondetection = false,
            vertical = false,
            texture = effect_texture,
            glow = 14,
        })

        -- Correct Punch Logic (Fixed the reference error)
        if pointed_thing and pointed_thing.type == "object" then
            pointed_thing.ref:punch(user, 0.8, itemstack:get_tool_capabilities(), dir)
        elseif pointed_thing and pointed_thing.type == "node" then
            minetest.punch_node(pointed_thing.under)
        end

        itemstack:add_wear(65535 / 150) 
        return itemstack
    end,
})

-- Safe Crafting
if minetest.get_modpath("default") then
    minetest.register_craft({
        output = "sword_effects:test_sword",
        recipe = {
            {"", "default:steel_ingot", ""},
            {"", "default:steel_ingot", ""},
            {"", "default:stick", ""},
        }
    })
end

minetest.log("action", "[Sword Effects] Mod Loaded with Texture Name: sword_slash.png")
