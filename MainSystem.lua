if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Kryzium = loadstring(Game:HttpGet'https://kryzium.vercel.app/raw/script')();
local Framework = loadstring(Game:HttpGet'https://raw.githubusercontent.com/dircs/KRYZIUM-MM2/refs/heads/main/StarfallFramework.lua')();

local window = Kryzium:MakeWindow({
    Image = 'Default',
    Name = 'Kryzium UI',
    DiscordLink = 'https://discord.gg/aA123',
    Author = 'dircs',
    Discord = false,
    Notifications = true
})

local Main = window:MakeTab({Title = 'Main', Image = 123671409176651})
local Sandwich = window:MakeTab({Title = 'Sandwich', Image = 119632231820688})
local Runtime = window:MakeTab({Title = 'Runtime', Image = 94178616579591})

Main:MakeSlider({
    Title = 'Change Player Speed',
    Value = 16,
    MinValue = 0,
    MaxValue = 100,
    Callback = function(Value)
        if game.Players.LocalPlayer.Character then
            game:GetService'Players'.LocalPlayer.Character.Humanoid.WalkSpeed=Value
        end
    end
})
Main:MakeSlider({
    Title = 'Change Player JumpPower',
    Value = 50,
    MinValue = 0,
    MaxValue = 1000,
    Callback = function(Value)
        if game.Players.LocalPlayer.Character then
            game:GetService'Players'.LocalPlayer.Character.Humanoid.JumpPower=Value
        end
    end
})
Main:MakeSlider({
    Title = 'Change Gravity',
    Value = 192.6,
    MinValue = 0,
    MaxValue = 100,
    Callback = function(Value)
        workspace.Gravity=Value
    end
})
Sandwich:MakeToggle({
    Title = 'Auto Farm',
    Toggle = false,
    Callback = function(Value)
        _G.System=Value
    end
})
Main:MakeSlider({
    Title = 'Change Auto Speed',
    Value = 20,
    MinValue = 0,
    MaxValue = 1000,
    Callback = function(Value)
        _G.AutoSpeed=Value
    end
})
Runtime:MakeToggle({
    Title = 'Toggle 3D Rendering',
    Toggle = false,
    Callback = function(Value)
        print('Current state:', Value)
    end
})
