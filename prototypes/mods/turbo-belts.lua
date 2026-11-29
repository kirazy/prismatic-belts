local api = require("prototypes.api")

if not mods["turbo-belts"] then
	return
end

---@type PrismaticBelts.TransportBeltInputsMapping
local transport_belts = {
	["turbo-transport-belt"] = {
		preset = api.defines.belt_presets.turbo,
		logistics_technology_name = "logistics-4",
	},
}

api.transform_belts_and_related_connectables(transport_belts)
