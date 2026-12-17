local api = require("prototypes.api")

if not mods["rapid-belts-t4"] then
	return
end

-- Rapid Belts adds the turbo transport belt of Space Age, unlocked by its own logistics technology.
---@type PrismaticBelts.TransportBeltInputsMapping
local transport_belt_inputs_map = {
	["turbo-transport-belt"] = {
		preset = api.defines.belt_presets.turbo,
		logistics_technology_name = "logistics-4",
	},
}

api.transform_belts_and_related_connectables(transport_belt_inputs_map)
