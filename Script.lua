local active = false
local positionsx = {}
local positionsz = {}

local plr = game:GetService("Players").LocalPlayer
local chr = plr.Character or plr.CharacterAdded
local hrp = chr:WaitForChild("HumanoidRootPart")

local tool = Instance.new("Tool")
tool.RequiresHandle = false
tool.Name = "Fire Shield"
tool.Parent = plr.Backpack

tool.Equipped:Connect(function()
  active = true
end)

tool.Unequipped:Connect(function()
  active = false
end)

while task.wait() do
  if active then
  table.clear(positionsx)
  table.clear(positionsz)
  
  chr = plr.Character or plr.CharacterAdded:Wait()
  hrp = chr:WaitForChild("HumanoidRootPart")
  
   for x = 1,16 do
    for y = 1,1 do
      local originpos = hrp.Position + Vector3.new(0,15,0)
      local offset = math.pi/16
      
      local pos = originpos + Vector3.new(math.cos(x*offset)*15, (math.sin(x*offset)*15) - 15,0)
      table.insert(positionsx, pos)
      
      local posz = originpos + Vector3.new(0, (math.sin(x*offset)*15) - 15, math.cos(x*offset)*15)
      table.insert(positionsz, posz)
     end 
   end
    
    task.spawn(function()
   for i, v in pairs(positionsx) do
    local exp = Instance.new("Explosion", workspace)
    exp.Position = v
   end
    end)
    
    task.spawn(function()
   for i, v in pairs(positionsz) do
    local exp = Instance.new("Explosion", workspace)
    exp.Position = v
   end
    end)
  end
end
