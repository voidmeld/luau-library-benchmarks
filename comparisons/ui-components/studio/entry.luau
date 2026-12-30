--!strict
local measure = require "../../studio-measure"
local Cases = require "./cases"
return measure.entry(Cases.cases, 1800)
