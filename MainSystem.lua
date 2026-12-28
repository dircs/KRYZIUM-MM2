if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Kryzium = loadstring(Game:HttpGet'https://kryzium.vercel.app/raw/script')();

local window = Kryzium:MakeWindow({
    Image = 'Default', -- Insert your custom icon Asset ID here
    Name = 'Kryzium UI',
    DiscordLink = 'https://discord.gg/aA123',
    Author = 'dircs',
    Discord = false,      -- Enables Discord pop-up
    Notifications = true -- Activates the global alert system
})

local Main = window:MakeTab({Title = 'Main', Image = 123671409176651})

