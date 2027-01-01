local steam_engine = data.raw["generator"]["steam-engine"]
local lava_thermoelectric_generator = table.deepcopy(steam_engine)

lava_thermoelectric_generator.name = "lava-thermoelectric-generator"
lava_thermoelectric_generator.minable = {mining_time = 0.3, result = "lava-thermoelectric-generator"}
lava_thermoelectric_generator.icon = "__thermoelectric-generator__/graphics/lava-thermoelectric-generator.png"
lava_thermoelectric_generator.icon_size = 64
lava_thermoelectric_generator.fluid_usage_per_tick = 1
lava_thermoelectric_generator.maximum_temperature = 2000
lava_thermoelectric_generator.burns_fluid = true

lava_thermoelectric_generator.fast_replaceable_group = "lava-thermoelectric-generator"
lava_thermoelectric_generator.fluid_box.filter = "lava"

if steam_engine.fluid_box.minimum_temperature ~= nil then
  lava_thermoelectric_generator.fluid_box.minimum_temperature = 1500
else
  lava_thermoelectric_generator.minimum_input_temperature = 1500
end

data:extend({lava_thermoelectric_generator})
