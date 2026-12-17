local api = require("prototypes.api")

if not mods["IridescentIndustry"] then
	return
end

---@type PrismaticBelts.TransportBeltInputsMapping
local transport_belt_inputs_map = {
	["s6x-iridescent-transport-belt"] = {
		logistics_technology = {
			name = "s6x-iridescent-transport-belt",
			structure_tint = util.color("#FF4FC0FF"),
		},
		belt_animation_set = {
			mask_tint = util.color("#F05AD2FF"),
		},
	},
}

api.transform_belts_and_related_connectables(transport_belt_inputs_map)
