-- Demo script to show how to use the table with metatable
local myTable = require("lua_table_with_metatable")

print("\n--- Creating new instance using the template ---")
-- Create a new instance using the same metatable approach
local newInstance = {}
setmetatable(newInstance, {__index = myTable})

-- Use the new instance
newInstance:add("First")
newInstance:add("Second")
newInstance:display()
print("Size of new instance: " .. newInstance:size())

-- Show that each instance has its own data
print("\n--- Original table still has its data ---")
myTable:display()
print("Size of original: " .. myTable:size())