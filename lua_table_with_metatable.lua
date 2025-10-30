-- Create a table with methods and metatable
local myTable = {}
myTable.data = {}

-- Define methods for the table
function myTable:add(value)
    table.insert(self.data, value)
    print("Added: " .. value)
end

function myTable:remove()
    if #self.data > 0 then
        local removed = table.remove(self.data)
        print("Removed: " .. removed)
        return removed
    else
        print("Table is empty")
        return nil
    end
end

function myTable:display()
    print("Current data: ")
    for i, v in ipairs(self.data) do
        print(i .. ": " .. v)
    end
end

function myTable:size()
    return #self.data
end

-- Create a metatable with __index to allow method access
local metaTable = {}
metaTable.__index = function(table, key)
    -- If the key is not found in the table, look for it in myTable
    return myTable[key]
end

-- Set the metatable for myTable
setmetatable(myTable, metaTable)

-- Example usage
print("Creating a table with metatable...")
myTable:add("Hello")
myTable:add("World")
myTable:add("Lua")
myTable:display()
print("Size: " .. myTable:size())
myTable:remove()
myTable:display()

-- Return the table for use in other scripts
return myTable