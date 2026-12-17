local api = require("prototypes.api")

if not mods["planetaris-arig"] then
	return
end

---@type PrismaticBelts.TransportBeltInputsMapping
local transport_belt_inputs_map = {
	["planetaris-hyper-transport-belt"] = {
		logistics_technology = {
			name = "planetaris-hyper-transport-belt",
			structure_tint = util.color("#F2F2F2FF"),
		},
		belt_animation_set = {
			mask_tint = util.color("#EDEDEDFF"),
			arrow_tint = { 1, 1, 1, 0 },
		},
	},
}

api.transform_belts_and_related_connectables(transport_belt_inputs_map)
