-- Zink Script | Made by Zink
-- No-Scope Arcade (Game ID: 6407649031)

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Zink Hub - No Scope Arcade",
    LoadingTitle = "Zink Hub",
    LoadingSubtitle = "Made by Zink",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ZinkHub",
        FileName = "NoScopeArcade"
    }
})

-- ==================== AIMBOT TAB ====================
local AimbotTab = Window:CreateTab("Aimbot", 4483362458)

AimbotTab:CreateToggle({
    Name = "Aimbot",
    CurrentValue = false,
    Callback = function(Value)
        print("Aimbot:", Value)
    end
})

AimbotTab:CreateToggle({
    Name = "Silent Aim",
    CurrentValue = false,
    Callback = function(Value)
        print("Silent Aim:", Value)
    end
})

AimbotTab:CreateDropdown({
    Name = "Aim Bone",
    Options = {"Head", "UpperTorso", "HumanoidRootPart"},
    CurrentOption = {"Head"},
    MultipleOptions = false,
    Callback = function(Option)
        print("Aim Bone:", Option)
    end
})

AimbotTab:CreateSlider({
    Name = "Accuracy / Hit Chance",
    Range = {0, 100},
    Increment = 1,
    CurrentValue = 100,
    Callback = function(Value)
        print("Hit Chance:", Value)
    end
})

AimbotTab:CreateToggle({Name = "Team Check", CurrentValue = true, Callback = function() end})
AimbotTab:CreateToggle({Name = "Wall Check", CurrentValue = false, Callback = function() end})

-- ==================== FOV CIRCLE ====================
local FOVTab = Window:CreateTab("FOV", 4483362458)

FOVTab:CreateToggle({
    Name = "Enable FOV",
    CurrentValue = false,
    Callback = function() end
})

FOVTab:CreateToggle({Name = "Follow Mouse", CurrentValue = true, Callback = function() end})
FOVTab:CreateToggle({Name = "Filled", CurrentValue = false, Callback = function() end})

FOVTab:CreateColorPicker({
    Name = "FOV Color",
    Color = Color3.fromRGB(255, 0, 0),
    Callback = function() end
})

FOVTab:CreateSlider({Name = "Radius", Range = {0, 1000}, Increment = 1, CurrentValue = 150, Callback = function() end})
FOVTab:CreateSlider({Name = "Transparency", Range = {0, 1}, Increment = 0.01, CurrentValue = 0.5, Callback = function() end})
FOVTab:CreateSlider({Name = "Thickness", Range = {0, 10}, Increment = 0.1, CurrentValue = 2, Callback = function() end})

-- ==================== GUN MODS ====================
local GunTab = Window:CreateTab("Gun Mods", 4483362458)

GunTab:CreateToggle({Name = "No Recoil", CurrentValue = false, Callback = function() end})
GunTab:CreateToggle({Name = "No Spread", CurrentValue = false, Callback = function() end})
GunTab:CreateToggle({Name = "No Gun Sway", CurrentValue = false, Callback = function() end})
GunTab:CreateToggle({Name = "Instant Reload", CurrentValue = false, Callback = function() end})
GunTab:CreateToggle({Name = "Rainbow Guns", CurrentValue = false, Callback = function() end})

-- ==================== WORLD VISUALS ====================
local WorldTab = Window:CreateTab("World", 4483362458)

WorldTab:CreateToggle({Name = "Ambient", CurrentValue = false, Callback = function() end})
WorldTab:CreateColorPicker({Name = "Ambient Color", Color = Color3.fromRGB(100, 100, 255), Callback = function() end})

WorldTab:CreateToggle({Name = "Bullet Tracers", CurrentValue = false, Callback = function() end})
WorldTab:CreateColorPicker({Name = "Tracer Start Color", Color = Color3.fromRGB(0, 255, 0), Callback = function() end})
WorldTab:CreateColorPicker({Name = "Tracer End Color", Color = Color3.fromRGB(255, 0, 0), Callback = function() end})

-- ==================== ESP ====================
local ESPTab = Window:CreateTab("ESP", 4483362458)

ESPTab:CreateToggle({Name = "Chams", CurrentValue = false, Callback = function() end})
ESPTab:CreateToggle({Name = "Name ESP", CurrentValue = false, Callback = function() end})
ESPTab:CreateColorPicker({Name = "ESP Color", Color = Color3.fromRGB(255, 0, 255), Callback = function() end})

Rayfield:Notify({
    Title = "Zink Hub",
    Content = "Successfully loaded for No-Scope Arcade!",
    Duration = 6
})
