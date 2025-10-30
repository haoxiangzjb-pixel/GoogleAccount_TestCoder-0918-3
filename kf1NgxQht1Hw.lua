-- Create a class-like structure with methods and metatable
local MyTableClass = {}

-- Constructor to create new instances
function MyTableClass:new()
    local instance = {}
    instance.data = {}  -- Each instance has its own data
    setmetatable(instance, {__index = self})
    return instance
end

-- Define methods for the table
function MyTableClass:add(value)
    table.insert(self.data, value)
    print("Added: " .. tostring(value))
end

function MyTableClass:remove()
    if #self.data > 0 then
        local removed = table.remove(self.data)
        print("Removed: " .. tostring(removed))
        return removed
    else
        print("Table is empty")
        return nil
    end
end

function MyTableClass:display()
    print("Current data: ")
    for i, v in ipairs(self.data) do
        print(i .. ": " .. tostring(v))
    end
end

function MyTableClass:size()
    return #self.data
end

function MyTableClass:get(index)
    return self.data[index]
end

-- Example usage
print("Creating instances with proper isolation...")

-- Create first instance
local instance1 = MyTableClass:new()
instance1:add("Hello")
instance1:add("World")
print("Instance 1:")
instance1:display()
print("Size: " .. instance1:size())

-- Create second instance
local instance2 = MyTableClass:new()
instance2:add("Lua")
instance2:add("Programming")
print("\nInstance 2:")
instance2:display()
print("Size: " .. instance2:size())

-- Show they have separate data
print("\nInstance 1 after creating instance 2:")
instance1:display()
print("Size: " .. instance1:size())

return MyTableClass