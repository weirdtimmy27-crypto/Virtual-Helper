local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Virtual Helper",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Loading our helper",
   LoadingSubtitle = "by VHelper",
   ShowText = "VH", -- for mobile users to unhide rayfield, change if you'd like
   Theme = "Default", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from warning when the script has a version mismatch with the interface

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "VH Hub"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include discord.gg/. E.g. discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the discord every time they load it up
   },

   KeySystem = true, -- Set this to true to use our key system
   KeySettings = {
      Title = "Key",
      Subtitle = "Key System",
      Note = "Go to https://rekonise.com/key-system-jd2es ", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Beans123212"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
   }
})

Rayfield:Notify({
   Title = "Script Loaded",
   Content = "The VH script is finished loading",
   Duration = 6.5,
   Image = 4483362458,
})

local MainTab = Window:CreateTab("Random", 4483362458) -- Title, Image
local MainSection = MainTab:CreateSection("Random")

local Button = MainTab:CreateButton({
   Name = "Press T for Infinite jump",
   Callback = function()
   -- Toggleable Infinite Jump Script for Roblox
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local infiniteJumpEnabled = false -- Tracks if infinite jump is enabled
local jumpPower = 50 -- Default jump power (adjustable)

-- Function to toggle infinite jump
local function toggleInfiniteJump()
    infiniteJumpEnabled = not infiniteJumpEnabled
    if infiniteJumpEnabled then
        print("Infinite Jump enabled")
    else
        print("Infinite Jump disabled")
    end
end

-- Function to handle jump input
UserInputService.JumpRequest:Connect(function()
    if infiniteJumpEnabled and humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        humanoid.JumpHeight = jumpPower / 10 -- Convert jump power to JumpHeight (Roblox uses a 10:1 scale)
    end
end)

-- Toggle infinite jump with 'T' key
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    if not gameProcessedEvent and input.KeyCode == Enum.KeyCode.T then
        toggleInfiniteJump()
    end
end)

-- Handle character respawn
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
end)
   end,
})

local Button = MainTab:CreateButton({
   Name = "Press F for fly",
   Callback = function()
   -- Toggleable Fly Script for Roblox with UI Notification
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

local flySpeed = 50 -- Adjust fly speed here
local maxSpeed = 100 -- Maximum fly speed
local flyEnabled = false -- Tracks if flying is enabled
local bodyVelocity = nil -- Reference to BodyVelocity
local bodyGyro = nil -- Reference to BodyGyro

-- Function to show notification
local function showNotification(message)
    StarterGui:SetCore("SendNotification", {
        Title = "Fly Toggle",
        Text = message,
        Duration = 2
    })
end

-- Function to enable flying
local function enableFly()
    if not flyEnabled then
        flyEnabled = true
        showNotification("Flying Enabled")
        
        -- Create BodyVelocity for movement
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = rootPart
        
        -- Create BodyGyro for rotation
        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        bodyGyro.CFrame = rootPart.CFrame
        bodyGyro.Parent = rootPart
        
        -- Disable walking animations
        humanoid.PlatformStand = true
    end
end

-- Function to disable flying
local function disableFly()
    if flyEnabled then
        flyEnabled = false
        showNotification("Flying Disabled")
        
        -- Remove BodyVelocity and BodyGyro
        if bodyVelocity then
            bodyVelocity:Destroy()
            bodyVelocity = nil
        end
        if bodyGyro then
            bodyGyro:Destroy()
            bodyGyro = nil
        end
        
        -- Re-enable walking animations
        humanoid.PlatformStand = false
    end
end

-- Function to update flying movement
local function updateFly()
    if flyEnabled and bodyVelocity and bodyGyro then
        local camera = workspace.CurrentCamera
        local moveDirection = Vector3.new(0, 0, 0)
        
        -- Get movement input
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveDirection = moveDirection + camera.CFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveDirection = moveDirection - camera.CFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveDirection = moveDirection - camera.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveDirection = moveDirection + camera.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            moveDirection = moveDirection + Vector3.new(0, 1, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveDirection = moveDirection - Vector3.new(0, 1, 0)
        end
        
        -- Normalize and apply fly speed
        if moveDirection.Magnitude > 0 then
            moveDirection = moveDirection.Unit * math.min(flySpeed, maxSpeed)
        end
        
        -- Update BodyVelocity
        bodyVelocity.Velocity = moveDirection
        
        -- Update BodyGyro to face camera direction
        bodyGyro.CFrame = CFrame.new(Vector3.new(0, 0, 0), camera.CFrame.LookVector)
    end
end

-- Toggle fly with 'F' key
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    if not gameProcessedEvent and input.KeyCode == Enum.KeyCode.F then
        if flyEnabled then
            disableFly()
        else
            enableFly()
        end
    end
end)

-- Update flying movement every frame
game:GetService("RunService").RenderStepped:Connect(updateFly)

-- Handle character respawn
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
    rootPart = character:WaitForChild("HumanoidRootPart")
    if flyEnabled then
        disableFly() -- Disable flying on respawn to prevent issues
    end
end)
   end,
})

local Button = MainTab:CreateButton({
   Name = "Press N for noclip",
   Callback = function()
   -- Toggleable NoClip Script for Roblox
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

local noClipEnabled = false -- Tracks if noclip is enabled
local noClipSpeed = 50 -- Adjust movement speed here
local bodyVelocity = nil -- For movement control
local bodyGyro = nil -- For rotation control
local collisionParts = {} -- To store parts for collision toggling

-- Function to collect collidable parts
local function getCollidableParts(char)
    local parts = {}
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            table.insert(parts, part)
        end
    end
    return parts
end

-- Function to enable noclip
local function enableNoClip()
    if not noClipEnabled then
        noClipEnabled = true
        StarterGui:SetCore("SendNotification", {Title = "NoClip", Text = "NoClip Enabled", Duration = 2})
        
        -- Disable collisions
        collisionParts = getCollidableParts(character)
        for _, part in ipairs(collisionParts) do
            part.CanCollide = false
        end
        
        -- Create BodyVelocity for movement
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = rootPart
        
        -- Create BodyGyro for rotation
        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        bodyGyro.CFrame = rootPart.CFrame
        bodyGyro.Parent = rootPart
        
        -- Disable gravity and walking animations
        humanoid.PlatformStand = true
    end
end

-- Function to disable noclip
local function disableNoClip()
    if noClipEnabled then
        noClipEnabled = false
        StarterGui:SetCore("SendNotification", {Title = "NoClip", Text = "NoClip Disabled", Duration = 2})
        
        -- Re-enable collisions
        for _, part in ipairs(collisionParts) do
            if part and part.Parent then
                part.CanCollide = true
            end
        end
        collisionParts = {}
        
        -- Remove BodyVelocity and BodyGyro
        if bodyVelocity then
            bodyVelocity:Destroy()
            bodyVelocity = nil
        end
        if bodyGyro then
            bodyGyro:Destroy()
            bodyGyro = nil
        end
        
        -- Re-enable gravity and walking animations
        humanoid.PlatformStand = false
    end
end

-- Function to update noclip movement
local function updateNoClip()
    if noClipEnabled and bodyVelocity and bodyGyro then
        local camera = workspace.CurrentCamera
        local moveDirection = Vector3.new(0, 0, 0)
        
        -- Get movement input
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveDirection = moveDirection + camera.CFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveDirection = moveDirection - camera.CFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveDirection = moveDirection - camera.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveDirection = moveDirection + camera.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            moveDirection = moveDirection + Vector3.new(0, 1, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveDirection = moveDirection - Vector3.new(0, 1, 0)
        end
        
        -- Normalize and apply speed
        if moveDirection.Magnitude > 0 then
            moveDirection = moveDirection.Unit * noClipSpeed
        end
        
        -- Update BodyVelocity
        bodyVelocity.Velocity = moveDirection
        
        -- Update BodyGyro to face camera direction
        bodyGyro.CFrame = CFrame.new(Vector3.new(0, 0, 0), camera.CFrame.LookVector)
    end
end

-- Toggle noclip with 'N' key
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    if not gameProcessedEvent and input.KeyCode == Enum.KeyCode.N then
        if noClipEnabled then
            disableNoClip()
        else
            enableNoClip()
        end
    end
end)

-- Update movement every frame
RunService.RenderStepped:Connect(updateNoClip)

-- Handle character respawn
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
    rootPart = character:WaitForChild("HumanoidRootPart")
    if noClipEnabled then
        disableNoClip() -- Disable on respawn to reset
    end
end)

-- Prevent automatic re-enabling of collisions (Roblox sometimes resets)
RunService.Stepped:Connect(function()
    if noClipEnabled then
        for _, part in ipairs(collisionParts) do
            if part and part.Parent and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end)
   end,
})

local Button = MainTab:CreateButton({
   Name = "Press g for God mode",
   Callback = function()
   -- Toggleable God Mode Script for Roblox
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local godModeEnabled = false -- Tracks if God Mode is enabled

-- Function to enable God Mode
local function enableGodMode()
    if not godModeEnabled then
        godModeEnabled = true
        StarterGui:SetCore("SendNotification", {Title = "God Mode", Text = "God Mode Enabled", Duration = 2})
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
end

-- Function to disable God Mode
local function disableGodMode()
    if godModeEnabled then
        godModeEnabled = false
        StarterGui:SetCore("SendNotification", {Title = "God Mode", Text = "God Mode Disabled", Duration = 2})
        humanoid.MaxHealth = 100
        humanoid.Health = 100
    end
end

-- Prevent health from decreasing while God Mode is enabled
humanoid.HealthChanged:Connect(function(health)
    if godModeEnabled and health < humanoid.MaxHealth then
        humanoid.Health = humanoid.MaxHealth
    end
end)

-- Toggle God Mode with 'G' key
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    if not gameProcessedEvent and input.KeyCode == Enum.KeyCode.G then
        if godModeEnabled then
            disableGodMode()
        else
            enableGodMode()
        end
    end
end)

-- Handle character respawn
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
    if godModeEnabled then
        enableGodMode() -- Re-apply God Mode on respawn
    end
end)
   end,
})