local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexsoftware/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "My Universal Hub", HidePremium = false, SaveConfig = false})

local Tab = Window:MakeTab({
    Name = "Nhân vật",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

Tab:AddSlider({
    Name = "Tốc độ chạy (WalkSpeed)",
    Min = 16, Max = 250, Default = 16, Color = Color3.fromRGB(255, 255, 255), Increment = 1, ValueName = "Speed",
    Callback = function(Value)
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = Value
        end
    end    
})

Tab:AddSlider({
    Name = "Nhảy cao (JumpPower)",
    Min = 50, Max = 300, Default = 50, Color = Color3.fromRGB(255, 255, 255), Increment = 1, ValueName = "Power",
    Callback = function(Value)
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.UseJumpPower = true
            player.Character.Humanoid.JumpPower = Value
        end
    end    
})

local flying = false
Tab:AddToggle({
    Name = "Chế độ Bay (Fly)", Default = false,
    Callback = function(Value)
        flying = Value
        local player = game.Players.LocalPlayer
        local char = player.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local root = char.HumanoidRootPart
        
        if flying then
            local bv = Instance.new("BodyVelocity")
            bv.Name = "MyFlyVelocity"
            bv.MaxForce = Vector3.new(100000, 100000, 100000)
            bv.Parent = root
            
            local bg = Instance.new("BodyGyro")
            bg.Name = "MyFlyGyro"
            bg.MaxTorque = Vector3.new(100000, 100000, 100000)
            bg.CFrame = root.CFrame
            bg.Parent = root
            
            task.spawn(function()
                while flying and char and root do
                    task.wait()
                    local cam = workspace.CurrentCamera
                    bv.Velocity = cam.CFrame.LookVector * 50
                    bg.CFrame = cam.CFrame
                end
                if bv then bv:Destroy() end
                if bg then bg:Destroy() end
            end)
        else
            if root:FindFirstChild("MyFlyVelocity") then root.MyFlyVelocity:Destroy() end
            if root:FindFirstChild("MyFlyGyro") then root.MyFlyGyro:Destroy() end
        end
    end    
})

OrionLib:Init()
