---@using data
---@using Reskins.SpriteUtils

---@namespace PrismaticBelts.Prototypes

---The earliest version of Artisanal Reskins: Framework to which the belts are adapted.
local MINIMUM_FRAMEWORK_VERSION = "0.2.0"

-- Artisanal Reskins: Framework and Artisanal Reskins: Library may be loaded together. The belts are adapted to the
-- framework when its version is supported, and to the library otherwise.
local use_framework = mods["reskins-framework"] ~= nil
	and helpers.compare_versions(mods["reskins-framework"], MINIMUM_FRAMEWORK_VERSION) >= 0
local use_library = not use_framework and mods["reskins-library"] ~= nil

local _framework = use_framework
		and {
			settings = require("__reskins-framework__.api.settings"),
			tiers = require("__reskins-framework__.api.tiers"),
		}
	or nil

---Provides methods for adapting the belts to the tiers, tier colors, and tier labels of Artisanal Reskins.
---@class ArtisanalReskins
local M = {}

---When `true`, indicates that the belts are adapted to the tiers of Artisanal Reskins.
---
---With Artisanal Reskins: Library, the belts are not adapted when Artisanal Reskins: Bob's Mods does not reskin the
---belt entities.
---@type boolean
M.is_adaptation_needed = use_framework
	or (use_library and not (reskins.bobs and (reskins.bobs.triggers.logistics.entities == false)))

---Indicates whether the tier colors of Artisanal Reskins are customized.
---@return boolean # `true` when the tier colors are customized; otherwise, `false`.
function M.are_tier_colors_customized()
	if _framework then
		return _framework.settings.get_value("reskins-framework-use-custom-tier-colors") == true
	end

	if use_library then
		return reskins.lib.settings.get_value("reskins-lib-customize-tier-colors") == true
	end

	return false
end

---Gets the color for the belts of the given `tier`.
---
---With Artisanal Reskins: Framework, the belts of tier 0 use the basic belt color of Artisanal Reskins: Bob's Mods when
---that mod colors the basic belts separately.
---@param tier integer The tier of the belts, between 0 and 6.
---@return data.Color
function M.get_belt_tint(tier)
	if _framework then
		if tier == 0 and _framework.settings.get_value("reskins-bobs-do-basic-belts-separately") == true then
			return _framework.settings.get_value("reskins-bobs-basic-belts-color") --[[@as data.Color]]
		end

		return _framework.tiers.get_tint(tier)
	end

	return reskins.lib.tiers.get_belt_tint(tier)
end

---Gets the icon assignment for the prototype with the given `name` and `type_name`, with the tier label of the given
---`tier` added to the given `icon_data` as the settings of Artisanal Reskins allow.
---@param name string The name of the prototype.
---@param type_name string The type name of the prototype.
---@param icon_data data.IconData[] The icon of the prototype.
---@param tier integer The tier of the label, between 0 and 6.
---@return IconDataAssignment # The icon assignment.
function M.get_icon_assignment_with_tier_label(name, type_name, icon_data, tier)
	if _framework then
		return _framework.tiers.icon_assignment_with_tier_labels({
			tier = tier,
			name = name,
			type_name = type_name,
			icon_data = icon_data,
		})
	end

	---@type IconDataAssignment
	local icon_assignment = {
		name = name,
		type_name = type_name,
		icon_data = icon_data,
	}

	if use_library and reskins.lib.settings.get_value("reskins-bobs-do-belt-entity-tier-labeling") ~= false then
		icon_assignment.icon_data = reskins.lib.tiers.add_tier_labels_to_icons(tier, icon_data)
		icon_assignment.pictures = reskins.lib.sprites.create_sprite_from_icons(icon_data, 1.0)
	end

	return icon_assignment
end

return M
