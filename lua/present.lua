local M = {}

M.setup = function()

	--do something
end
---@class present.slides
---@fields slides string[]

---@param lines string[]
---return present.slides
local ParseSlides = function(lines)
	local slides = { slides = {} }
	local currentSlide = {}

	local separator = "^#"

	for _, line in ipairs(lines) do
		print(line, "find:", line:find(separator), "|")
		if line:find(separator) then
			if #currentSlide > 0 then
				table.insert(slides.slides, currentSlide)
			end

			currentSlide = {}
		end
		table.insert(currentSlide, line)
	end

	if #currentSlide > 0 then
		table.insert(slides.slides, currentSlide)
	end

	return slides
end

vim.print(ParseSlides({
	"#Hello",
	"This  is some other line",
	"#World",
	"This is also something else",
}))

return M
