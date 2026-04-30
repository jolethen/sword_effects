-- Sword Effects Mod v1 (No-Texture-Required Version)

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

    -- Triggered when left-clicking
    on_use = function(itemstack, user, pointed_thing)
        -- 1. Calculate the position in front of the player
        local pos = user:get_pos()
        local dir = user:get_look_dir()
        
        -- Offset the particle so it spawns where the sword 'swings'
        local spawn_pos = {
            x = pos.x + dir.x * 1.5,
            y = pos.y + 1.5 + dir.y * 1.5,
            z = pos.z + dir.z * 1.5
        }

        -- 2. Create the Slash Effect
        -- We use texture modifiers to turn a standard cloud into a glowing arc
        minetest.add_particle({
            pos = spawn_pos,
            velocity = {x=0, y=0, z=0},
            acceleration = {x=0, y=0, z=0},
            expirationtime = 0.15, -- Quickly disappears
            size = 12,
            collisiondetection = false,
            vertical = false,
            -- Uses default_cloud.png from the base game and tints it cyan-blue
            texture = "default_cloud.png^[colorize:#00ffff:150",
            glow = 14, -- Makes it shine in the dark
        })

        -- 3. Perform the actual attack logic
        -- This ensures you still damage mobs or nodes when swinging
        local item_name = itemstack:get_name()
        local toolcaps = itemstack:get_tool_capabilities()
        
        if pointed_thing.type == "object" then
            pointed_thing.ref:punch(user, 0.8, toolcaps, dir)
        elseif pointed_thing.type == "node" then
            minetest.punch_node(pointed_thing.under)
        end

        -- Wear down the tool slightly per swing
        itemstack:add_wear(65535 / 100) 
        return itemstack
    end,
})

-- Optional: Add a simple crafting recipe so you can make it in survival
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

minetest.log("action", "[Sword Effects] Mod loaded successfully!")
