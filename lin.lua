local matrix = require("matrix")

local function matrix:diag(x):
  local mat = matrix:new(#x,#x)
  for i=1,#x do
    mat[i][i] = x[i]
  end
  return mat
end

local function svdinv(u,s,v):
  return matrix:mul(matrix:mul(u,s), v)
end
