if not game:IsLoaded() then
    game.Loaded:Wait()
end

local S=function(x) return game:GetService(x) end;

local Players=S('Players');
local ReplicatedStorage=S('ReplicatedStorage')

local Kryzium = loadstring(Game:HttpGet'https://kryzium.vercel.app/raw/script')();
local Framework = loadstring(Game:HttpGet'https://raw.githubusercontent.com/dircs/KRYZIUM-MM2/refs/heads/main/StarfallFramework.lua')();

local window = Kryzium:MakeWindow({
    Image = 'Default',
    Name = 'Kryzium UI',
    DiscordLink = 'https://discord.gg/aA123',
    Author = 'Kryzi',
    Discord = false,
    Notifications = true
})

local Main = window:MakeTab({Title = 'Main', Image = 123671409176651})
local Grind = window:MakeTab({Title = 'Grind', Image = 119632231820688})
local Runtime = window:MakeTab({Title = 'Runtime', Image = 94178616579591})

local GameplayRemote=ReplicatedStorage:WaitForChild'Remotes':WaitForChild'Gameplay':WaitForChild('PlayerDataChanged',5);
local LocalPlayer=Players.LocalPlayer
local PlayerData={}
local IsESP=false
local CanReset=true
local CanChange=false
GameplayRemote.OnClientEvent:Connect(function (Data)
    PlayerData=Data
    if CanChange then
        _G.AutoFarming=true
    end
    if IsESP then
        LoadExtrasensoryPerceptionAsync()
    end
end)
local function findMurderer()
    for _, i in ipairs(game.Players:GetPlayers()) do
        if i.Backpack:FindFirstChild("Knife") then
            return i
        end
    end
    for _, i in ipairs(game.Players:GetPlayers()) do
        if not i.Character then continue end
        if i.Character:FindFirstChild("Knife") then
            return i
        end
    end
    if PlayerData then
        for player, data in PlayerData do
            if data.Role == "Murderer" then
                if game.Players:FindFirstChild(player) then
                    return game.Players:FindFirstChild(player)
                end
            end
        end
    end
    return nil
end
local function findSheriff()
    for _, i in ipairs(game.Players:GetPlayers()) do
        if i.Backpack:FindFirstChild("Gun") then
            return i
        end
    end
    for _, i in ipairs(game.Players:GetPlayers()) do
        if not i.Character then continue end
        if i.Character:FindFirstChild("Gun") then
            return i
        end
    end
    if PlayerData then
        for player, data in PlayerData do
            if data.Role == "Sheriff" then
                if game.Players:FindFirstChild(player) then
                    return game.Players:FindFirstChild(player)
                end
            end
        end
    end
    return nil
end
	local function Modify(V,Values)
		assert(type(Values)=='table','Values is not a table (#2 argument for Modify)')
		for i,v in pairs(Values)do
			if type(i)=='Number' then
				V.Parent=v
			else
				V[i]=v
			end
		end
		return V
	end
	local Make=function (arg1,arg2)
		return Modify(Instance.new(tostring(arg1)),arg2)
	end
local ESPFolder=Make('Folder',{Parent=S('CoreGui')})
function LoadExtrasensoryPerceptionAsync(arg2)
    local List=Players:GetPlayers();
    for _,v in pairs(ESPFolder:GetChildren())do
        v:Destroy();
    end;
    if arg2 then return end
    for _, Player in ipairs(List)do
        if findMurderer()==Player then
            local Highlight=Make('Highlight',{
                FillColor=Color3.fromRGB(255, 97, 97);
                OutlineColor=Color3.fromRGB(122, 29, 29);
                Adornee=Player.Character;
                Parent=ESPFolder;
            })
        elseif findSheriff()==Player then
            local Highlight=Make('Highlight',{
                FillColor=Color3.fromRGB(97, 97, 255);
                OutlineColor=Color3.fromRGB(47, 48, 118);
                Adornee=Player.Character;
                Parent=ESPFolder;
            })
        else
            local Highlight=Make('Highlight',{
                FillColor=Color3.fromRGB(198, 198, 198);
                OutlineColor=Color3.fromRGB(67, 67, 67);
                Adornee=Player.Character;
                Parent=ESPFolder;
            })
        end
    end
end

local function ToggleAutoFarm(Bool)
    _G.System=Bool;
    local Container=game:GetService("Players"):FindFirstChild'LocalPlayer':FindFirstChild'PlayerGui':FindFirstChild'MainGUI':WaitForChild'Game':WaitForChild'CoinBags':WaitForChild'Container'
    if Container then
        for _,v in pairs(Container:GetChildren())do
            if v.ClassName=='Frame' and v:FindFirstChild('Full') and LocalPlayer.Character then
                v:FindFirstChild'Full':GetPropertyChangedSignal('Visible'):Once(function ()
                    _G.AutoFarming=false;
                    if LocalPlayer.Character then
                        if findMurderer()==LocalPlayer then
                            print('player is the murderer, resetting after finish')
                            LocalPlayer.Character.Humanoid.Health=0
                            return
                        elseif table.getn(PlayerData)<=2 then
                            print('there\'s only 2 players ingame, resetting')
                            LocalPlayer.Character.Humanoid.Health=0
                            return
                        end
                        if PlayerData then
                            for player, data in PlayerData do
                                if player.Character then
                                    player.Character.Humanoid.Died:Once(function ()
                                        print('died, connecting...')
                                        if data.Role=='Murderer' then
                                            print('player was the murderer so no need to reset')
                                            return
                                        elseif table.getn(PlayerData)<=2 then
                                            print('there\'s only 2 players ingame, resetting')
                                            LocalPlayer.Character.Humanoid.Health=0
                                            return
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end)
            end
        end
    end
end

LocalPlayer.CharacterAdded:Connect(function (Character)
    if CanChange then
        ToggleAutoFarm(true)
    end
end)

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
Grind:MakeToggle({
    Title = 'Reset after finishing',
    Toggle = false,
    Callback = function(Value)
        CanReset=Value
    end
})
Grind:MakeToggle({
    Title = 'Auto Farm',
    Toggle = false,
    Callback = function(Value)
        CanChange=Value
        ToggleAutoFarm(Value)
    end
})
Grind:MakeSlider({
    Title = 'Change Auto Speed',
    Value = 30,
    MinValue = 0,
    MaxValue = 50,
    Callback = function(Value)
        print(Value)
        _G.AutoSpeed=Value
    end
})
Main:MakeToggle({
    Title = 'ESP',
    Toggle = false,
    Callback = function(Value)
        IsESP=Value
        if Value==true then
            task.spawn(function ()
                LoadExtrasensoryPerceptionAsync();
                Players.PlayerAdded:Connect(function (Player)
                    LoadExtrasensoryPerceptionAsync()
                end)
            end)
        elseif Value==false then
            LoadExtrasensoryPerceptionAsync(true)
        end
    end
})
Runtime:MakeToggle({
    Title = 'Toggle 3D Rendering',
    Toggle = false,
    Callback = function(Value)
        print('Current state:', Value)
    end
})
