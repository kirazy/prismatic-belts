local api = require("prototypes.api")

if not mods["5dim_transport"] then
	return
end

-- With Space Age, 5Dim's tier 4 is the turbo transport belt, and the logistics technology of each later tier is
-- numbered one below the tier.
local function get_logistics_technology_name(tier)
	return "logistics-" .. (mods["space-age"] and tier - 1 or tier)
end

---@type PrismaticBelts.TransportBeltInputsMapping
local transport_belt_inputs_map = {
	["5d-transport-belt-04"] = {
		logistics_technology = {
			name = get_logistics_technology_name(4),
		},
		belt_animation_set = {
			mask_tint = util.color("#FFA8F9FF"),
		},
	},
	["5d-transport-belt-05"] = {
		logistics_technology = {
			name = get_logistics_technology_name(5),
		},
		belt_animation_set = {
			mask_tint = util.color("#58FF4FFF"),
		},
	},
	["5d-transport-belt-06"] = {
		logistics_technology = {
			name = get_logistics_technology_name(6),
		},
		belt_animation_set = {
			mask_tint = util.color("#B18E77FF"),
		},
	},
	["5d-transport-belt-07"] = {
		logistics_technology = {
			name = get_logistics_technology_name(7),
		},
		belt_animation_set = {
			mask_tint = util.color("#A168C7FF"),
		},
	},
	["5d-transport-belt-08"] = {
		logistics_technology = {
			name = get_logistics_technology_name(8),
		},
		belt_animation_set = {
			mask_tint = util.color("#CDCDCBFF"),
		},
	},
	["5d-transport-belt-09"] = {
		logistics_technology = {
			name = get_logistics_technology_name(9),
		},
		belt_animation_set = {
			mask_tint = util.color("#FF9736FF"),
		},
	},
	["5d-transport-belt-10"] = {
		logistics_technology = {
			name = get_logistics_technology_name(10),
		},
		belt_animation_set = {
			mask_tint = util.color("#9A9BFFFF"),
		},
	},
}

api.transform_belts_and_related_connectables(transport_belt_inputs_map)

-- 5Dim gives the tier 1 splitter and 1x1 loader their own copy of the belt sprites but leaves the transport belt on
-- the base sprites, so they no longer match the belt and must be given its animation set directly.
local transport_belt = data.raw["transport-belt"]["transport-belt"]
if transport_belt then
	local tier_1_entities = {
		{ type_name = "splitter", name = "splitter" },
		{ type_name = "loader-1x1", name = "5d-loader-1x1-01" },
	}

	for _, target in pairs(tier_1_entities) do
		local entity = data.raw[target.type_name][target.name]
		if entity then
			entity.belt_animation_set = transport_belt.belt_animation_set
		end
	end
end
