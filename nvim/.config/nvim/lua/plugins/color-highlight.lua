return {
	"brenoprata10/nvim-highlight-colors",
	event = "BufReadPost",
	config = function()
		-- Add support for Color::from_rgb8(...) and Color::from_rgba8(...) calls
		-- without modifying the plugin's source code.
		--   Color::from_rgb8(0x10, 0xba, 0x70)   -- hex args
		--   Color::from_rgb8(16, 186, 112)        -- decimal args
		--   Color::from_rgba8(0, 0, 0, 0.7)       -- float alpha (0-1)
		--   Color::from_rgba8(0xFF, 0, 0, 255)   -- integer alpha (0-255)

		local buffer_utils = require("nvim-highlight-colors.buffer_utils")
		local color_utils = require("nvim-highlight-colors.color.utils")
		local converters = require("nvim-highlight-colors.color.converters")

		-- Broad char class matching both hex (0x10) and decimal/float (16, 0.7) args
		local num = "[%d.xa-fA-F]+"
		local num_cap = "([%d.xa-fA-F]+)"

		local from_rgb8_pattern = "Color::from_rgb8%(" .. num .. "%s*,%s*" .. num .. "%s*,%s*" .. num .. "%s*%)"
		local from_rgba8_pattern = "Color::from_rgba8%(" .. num .. "%s*,%s*" .. num .. "%s*,%s*" .. num .. "%s*,%s*" .. num .. "%s*%)"

		local function parse_arg(str)
			if str:match("^0x") then
				return tonumber(str:sub(3), 16)
			else
				return tonumber(str)
			end
		end

		local function alpha_to_255(a)
			if a < 1 then return a * 255 else return a end
		end

		local original_get_positions = buffer_utils.get_positions_by_regex
		local original_get_color_value = color_utils.get_color_value

		-- Inject our custom patterns into position finding
		function buffer_utils.get_positions_by_regex(patterns_list, min_row, max_row, active_buffer_id, row_offset)
			local positions = original_get_positions(patterns_list, min_row, max_row, active_buffer_id, row_offset)
			for _, pattern in ipairs({ from_rgb8_pattern, from_rgba8_pattern }) do
				local custom_positions =
					original_get_positions({ pattern }, min_row, max_row, active_buffer_id, row_offset)
				for _, pos in ipairs(custom_positions) do
					table.insert(positions, pos)
				end
			end
			return positions
		end

		-- Override get_color_value to parse our custom formats
		function color_utils.get_color_value(color, row_offset, custom_colors, enable_short_hex)
			local r_str, g_str, b_str, a_str = color:match(
				"Color::from_rgba8%(%s*" .. num_cap .. "%s*,%s*" .. num_cap .. "%s*,%s*" .. num_cap .. "%s*,%s*" .. num_cap .. "%s*%)"
			)
			if r_str and g_str and b_str and a_str then
				local r = parse_arg(r_str)
				local g = parse_arg(g_str)
				local b = parse_arg(b_str)
				local a = alpha_to_255(parse_arg(a_str))
				if r and g and b and a then
					local br = math.floor(r * (a / 255))
					local bg = math.floor(g * (a / 255))
					local bb = math.floor(b * (a / 255))
					return converters.rgb_to_hex(br, bg, bb)
				end
			end

			local r_str2, g_str2, b_str2 = color:match(
				"Color::from_rgb8%(%s*" .. num_cap .. "%s*,%s*" .. num_cap .. "%s*,%s*" .. num_cap .. "%s*%)"
			)
			if r_str2 and g_str2 and b_str2 then
				local r = parse_arg(r_str2)
				local g = parse_arg(g_str2)
				local b = parse_arg(b_str2)
				if r and g and b then
					return converters.rgb_to_hex(r, g, b)
				end
			end

			return original_get_color_value(color, row_offset, custom_colors, enable_short_hex)
		end

		require("nvim-highlight-colors").setup()
	end,
}
