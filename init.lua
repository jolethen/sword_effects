-- Sword Effects Mod v1 (Fixed Bulletproof Version)

minetest.register_tool("sword_effects:test_sword", {
    description = "FX Test Sword",
    inventory_image = "default_tool_steelsword.png", -- If this is unknown, it's just the icon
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
            x = pos.x + dir.x * 1.2,
            y = pos.y + 1.5 + dir.y * 1.2,
            z = pos.z + dir.z * 1.2
        }

        -- THE FIX: We use [combine to create a 1x1 white pixel on the fly
        -- then we colorize it cyan (#00ffff).
        local effect_texture = "[combine:1x1:0,0=(default_heart.png^[alpha:0)]^[fill:0,0,1,1:#00ffff"

        minetest.add_particle({
            pos = spawn_pos,
            velocity = {x=0, y=0, z=0},
            acceleration = {x=0, y=0, z=0},
            expirationtime = 0.1, -- Very snappy
            size = 15,
            collisiondetection = false,
            vertical = false,
            texture = effect_texture,
            glow = 14,
        })

        -- Punch logic
        if pointed_thing.type == "object" then
            pointed_thing.ref:punch(user, 0.8, itemstack:get_tool_capabilities(), dir)
        elseif pointed_thing.type == "node" then
            minetest.punch_node(pointed_thing.under)
        end

        itemstack:add_wear(65535 / 150) 
        return itemstack
    end,
})

-- If "default" doesn't exist (like in MineClone), this won't crash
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

minetest.log("action", "[Sword Effects] Fixed Mod Loaded!")
