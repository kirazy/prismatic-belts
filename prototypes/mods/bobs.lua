---@using Reskins.SpriteUtils

local api = require("prototypes.api")
local artisanal_reskins = require("prototypes.artisanal-reskins")
local sprite_utils = { icons = require("__reskins-sprite-utils__.icons") }

if not mods["boblogistics"] then
	return
end

local transport_belts = {
	["bob-basic-transport-belt"] = {
		mask_tint = util.color("#7D7D7DD1"),
		logistics_technology = "logistics-0",
	},
	["turbo-transport-belt"] = {
		mask_tint = util.color("#A510E584"),
		logistics_technology = "logistics-4",
	},
	["bob-ultimate-transport-belt"] = {
		mask_tint = util.color("#16F263D1"),
		logistics_technology = "logistics-5",
	},
}

local is_reskin_adaptation_needed = artisanal_reskins.is_adaptation_needed
if is_reskin_adaptation_needed then
	transport_belts["bob-basic-transport-belt"].tier = 0
	transport_belts["turbo-transport-belt"].tier = 4
	transport_belts["bob-ultimate-transport-belt"].tier = 5

	transport_belts["bob-basic-transport-belt"].mask_tint = artisanal_reskins.get_belt_tint(0)
	transport_belts["turbo-transport-belt"].mask_tint = artisanal_reskins.get_belt_tint(4)
	transport_belts["bob-ultimate-transport-belt"].mask_tint = artisanal_reskins.get_belt_tint(5)
end

-- Setup all the entities to use the updated belt animation sets
for name, options in pairs(transport_belts) do
	local entity = data.raw["transport-belt"][name]
	if not entity then
		goto continue
	end

	local icon_data = api.get_transport_belt_icon({
		mask_tint = options.mask_tint,
	})

	---@type IconDataAssignment
	local assignable_belt_icon = {
		name = entity.name,
		type_name = entity.type,
		icon_data = icon_data,
	}

	if is_reskin_adaptation_needed then
		assignable_belt_icon =
			artisanal_reskins.get_icon_assignment_with_tier_label(entity.name, entity.type, icon_data, options.tier)
	end

	sprite_utils.icons.apply_icon_assignment(assignable_belt_icon)

	local animation_set = api.get_transport_belt_animation_set({
		mask_tint = options.mask_tint,
		belt_sprites = api.defines.belt_sprites.turbo,
	})
	api.apply_belt_animation_set_and_update_related_connectables(entity, animation_set, {
		mask_tint = options.mask_tint,
	})

	api.create_or_update_remnants(entity.name, { mask_tint = options.mask_tint })

	---@type IconDataAssignment
	local assignable_tech_icon = {
		name = options.logistics_technology,
		type_name = "technology",
		icon_data = api.get_transport_belt_technology_icon({ mask_tint = options.mask_tint }),
	}
	sprite_utils.icons.apply_icon_assignment(assignable_tech_icon)

	::continue::
end
