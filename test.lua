local gpu = require("component").gpu
local term = require("term")

term.clear()

local function rgb(r,g,b)
	return r<<16 | g<<8 | b
end

w,h = gpu.getResolution()

for i=1,w do
	for j=1,h do
		local r = math.floor(i/w*255)
		local g = math.floor(j/h*255)

		gpu.setForeground(rgb(r,g,0))

		local g = math.floor((j+0.5)/h*255)
		gpu.setBackground(rgb(r,g,0))

		gpu.set(i,j,"▀")
	end
end

io.read()

term.clear()
