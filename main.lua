--if you're going to improve your script using mine,please credit me any way. - kryzi
--fully handmade,no reports since dec 18th
--[[
[2026/21/12] removed junk code + commented old code
]]
print('SysDetect Start')
local g=function(x) return game:GetService(x) end

local Players=g('Players');
local ReplicatedStorage=g('ReplicatedStorage');
local RunService=g('RunService')
local Debris=g('Debris')
local Lighting=g('Lighting')
local Success,Kryzium=pcall(function()
	return loadstring(Game:HttpGet'https://raw.githubusercontent.com/dircs/KryziumUIBeta/refs/heads/main/main/Main.lua')()
end)

if not Success then
	return
end

-- local Tabletils=loadstring(Game:HttpGet'https://raw.githubusercontent.com/dircs/Table-Utils/refs/heads/main/Main.lua')() 
-- aa tableutils is so glitched dam :c

local Version='1.0'
local window=Kryzium:MakeWindow({
	Image='Default',-- Insert your custom icon Asset ID here
	Name='Kryzium UI',
	DiscordLink='https://discord.gg/aA123',
	Author='Kryzie',
	Discord=false,  -- Enables Discord pop-up
	Notifications=true -- Activates the global alert system
})

local Info=window:MakeTab({Title='Info',Image=123671409176651}) --Custom Tab Image ID
local Grind=window:MakeTab({Title='Grind',Image=119632231820688}) --Custom Tab Image ID
local ESP=window:MakeTab({Title='Visuals',Image=115152193139858}) --Custom Tab Image ID
local Runtime=window:MakeTab({Title='Runtime',Image=94178616579591}) --Custom Tab Image ID
--uh oh no luaU extension for vsc
local Speed=21
local r=15000.000000
local task=task
local Instance=Instance
local tick=tick
local CFrame=CFrame
local Vector3=Vector3
local iit=tick()
local typeof=typeof
local Workspace=Workspace
local workspace=workspace
local gravity=Workspace.Gravity
local Enum=Enum
local game=game;
local Game=Game;
local manualist={}
local gcons={}
local wscons={}

--threads
local activethread=true
local manuallist={}
local canres=false;
local autofarm=false

local cc

local sysf={}
local sys2={}
sysf[5]={}

sysf[1]=function(ClassName,values)
	assert(type(values)=='table','argument #2 isn\'t an table');
	for i,v in pairs(values)do
		if type(i)=='number' then
			ClassName.Parent=v;
		else
			ClassName[i]=v;
		end
	end
	return ClassName;
end;

sysf[2]=function(ClassName,Values)
	return sysf[1](Instance.new(tostring(ClassName)),Values);
end;

-- sysf[6]=function(a,main)--Workspace:GetPartBoundsInRadius(...)
-- 	print('sys called',a,main)
-- 	local v2={}
-- 	local v3={}
-- 	for _,v in pairs(a)do
-- 		if v:IsA'BasePart' then
-- 			table.insert(v2,v)
-- 		end
-- 	end
-- 	for _,v in pairs(v2)do
-- 		v3[v]=(v.Position-main.Position).Magnitude;
-- 	end
-- 	return v3
-- end
sysf[6]=0
function sys2:GetMurderer()
	for i,v in pairs(Players:GetPlayers())do
		if v:FindFirstChild'Backpack' and v.Backpack:FindFirstChild'Knife' then
			return v;
		elseif v.Character and v.Character:FindFirstChild'Knife' then
			return v;
		end
	end
	return nil
end
function sys2:GetSheriff()
	for i,v in pairs(Players:GetPlayers())do
		if v:FindFirstChild'Backpack' and v.Backpack:FindFirstChild'Gun' then
			return v;
		elseif v.Character and v.Character:FindFirstChild'Gun' then
			return v;
		end
	end
	return nil
end

local LocalPlayer=Players.LocalPlayer;
local Character
while not Character do
	Character=LocalPlayer.Character;
	task.wait();
end



local coincontainer2
function missing(t, f, fallback)
	if type(f) == t then return f end
	return fallback
end
local getconnections = missing("function", getconnections or get_signal_cons)

local function Modify(Classname,Values)
	assert(type(Values)=='table','Valeus is not a table');

	for i,v in pairs(Values)do
		if type(i)=='number' then
			Classname.Parent=v;
		else
			Classname[i]=v;
		end
	end

	return Classname
end

function Make(Classname,Values)
	return Modify(Instance.new(Classname),Values);
end;
--credits to InfiniteYield for animation dumping
function anim2track(asset_id)
	local objs=game:GetObjects(asset_id)
	for i=1,#objs do
		if objs[i]:IsA("Animation")then
			return objs[i].AnimationId
		end
	end
	return asset_id
end
local objs=sysf[2]('Folder',{Parent=g'Lighting'})
local isrunning=sysf[2]('BoolValue',{Parent=objs});
local died=sysf[2]('BoolValue',{Parent=objs})
local playback=sysf[2]('BoolValue',{Parent=objs});
local travelenv=sysf[2]('BindableEvent',{Parent=objs});
local Near=sysf[2]('BindableEvent',{Parent=objs});
local envchild=sysf[2]('Folder',{Parent=travelenv})
playback.Value=true
-- local function part(cha)
-- 	local newpart=sysf[2]('Part',{
-- 		Parent=Workspace,
-- 		Anchored=true,
-- 		Transparency=1,
-- 		CanCollide=true
-- 	})
-- 	if cha:FindFirstChild'HumanoidRootPart' then
-- 		newpart.Position=cha:FindFirstChild'HumanoidRootPart'.Position+Vector3.new(10e8,0,0)
-- 	else
-- 		newpart.Position=Vector3.new(0,10e8,0)
-- 	end
-- 	Debris:AddItem(newpart,10)
-- 	return newpart;
-- end
--game:GetService("Players").LocalPlayer.PlayerGui.MainGUI.Game.CoinBags;
local isnear=function (target,object)
	return (target.Positon-object.Positon).magnitude>=15
end
Near.Event:Connect(function (HumanoidRootPart,cFrame)
	local lpos=HumanoidRootPart.CFrame
	local ceecalc=lpos+Vector3.new(0,-30,0)
	pcall(function (...)
		HumanoidRootPart.Parent:SetPrimaryPartCFrame(ceecalc)
		HumanoidRootPart.Anchored=false;
		workspace.Gravity=0;
	end)
end)
local going=false;
function Travel(Target,arg2)
	local ok,e =pcall(function()
		repeat
			-- print('wait')
			if activethread==false and coincontainer2==nil then
				activethread=autofarm
			end
			task.wait()
		until isrunning.Value==false;
		if not Target then return false end
		if table.find(manualist,Target)then
			return false;
		end;

		if not Character then
			return false;
		end
		local rbxlLoad=anim2track('rbxassetid://110348711077449');
		local Humanoid
		if not Character then
			return false;
		else
			Humanoid=Character:FindFirstChild'Humanoid';
		end
		local AnimIn=Make('Animation',{Parent=Lighting,AnimationId=rbxlLoad})
		local Hide
		if not Humanoid then
			isrunning.Value=false;
			return isrunning.Value;
		else
			Hide=Humanoid:LoadAnimation(AnimIn);
		end
		isrunning.Value=true;
		local HumanoidRootPart=Character:WaitForChild'HumanoidRootPart';
		for _,v in pairs(HumanoidRootPart:GetChildren())do
			if v:IsA'BodyVelocity' then
				v:Destroy()
			end
		end
		sysf[2]('BodyVelocity',{Parent=HumanoidRootPart,MaxForce=Vector3.new(math.huge,math.huge,math.huge)})--int

		local Start=HumanoidRootPart.CFrame;
		local Finish=Target.CFrame;
		local Direction=(Start.p-Finish.p).unit;
		local Distance=(Start.p-Finish.p).magnitude;
		local rt=CFrame.lookAt(Vector3.zero,Finish.p-HumanoidRootPart.Position).Rotation
		local sysinternalstop=false
		local intercept=sysf[2]('Sound',{Parent=HumanoidRootPart,SoundId='rbxassetid://124993589864467',Volume=1,PlayOnRemove=true});
		local Begin=tick();
		intercept:Destroy();
		Hide.Priority=Enum.AnimationPriority.Action;
		Hide:Play();
		sysf[5][#sysf[5]+1]=RunService.RenderStepped:Connect(function()
			for _,b in pairs(Character:GetChildren())do
				if b:IsA'BasePart' then
					b.CanCollide=false;
				end
			end
		end)
		local Gui=LocalPlayer.PlayerGui:WaitForChild'MainGUI'.Game.CoinBags.Container.SnowToken.Full
		Gui:GetPropertyChangedSignal('Visible'):Connect(function()
			if Gui.Visible then
				going=false;
				activethread=false;
				sysinternalstop=true
				if canres then
					if Character and Character:FindFirstChild'Humanoid' then
						Character:FindFirstChild'Humanoid'.Health=0;
					end
				end
			end
		end)
		repeat
			--holy checks
			if sysinternalstop then break end
			if not autofarm then break end
			if not Character then
				break
			end
			if not Character.PrimaryPart then break end
			if Target.Transparency~=0 then break end;
			if activethread==false then
				if autofarm==true then
					activethread=autofarm;
				else
					break
				end
			end
			--holy checks end
			if Character and Character:WaitForChild'HumanoidRootPart' then
				Character:WaitForChild'HumanoidRootPart'.Anchored=false;
			end
			local Time=Distance/Speed;
			local Elfinish=tick()-Begin;
			local Al=math.min(Elfinish/Time,1);
			local Move=Start:lerp(Finish,Al);
			-- if playback.Value==true then
			Workspace.Gravity=0
			Character:PivotTo(CFrame.new(Move.p.X,Move.p.Y,Move.p.Z)*rt*CFrame.Angles(0,math.rad(180),0))
			-- end
			task.wait();
		until Al>=1
		isrunning.Value=false;
		for i,v in pairs(sysf[5])do
			if typeof(v)=='RBXScriptConnection' then
				v:Disconnect();
				table.remove(sysf[5],i)
			end
		end
		if HumanoidRootPart then
			if Character and Character:WaitForChild'HumanoidRootPart' then
				Character:WaitForChild'HumanoidRootPart'.Anchored=true;
			end
		end
	end)
	return isrunning.Value
end

------- this-------
local add={}
local curr2
local function gmain(v)
	return v:FindFirstChild'CoinVisual' or v
end
local function near(hrp)
	local bestI,bestds=nil,math.huge
	for i=#add,1,-1 do
		local v=add[i]
		if not v:IsDescendantOf(coincontainer2)then
			table.remove(add,i)
			if bestI then bestI=bestI-1 end
		else
			local part=gmain(v)
			if part then
				local d=(part.Position-hrp.Position).Magnitude
				if d < bestds then
					bestI,bestds=i,d
				end
			end
		end
	end
	if bestI then
		return table.remove(add,bestI)
	end
end
local function waa4(token)
	while curr2==token do
		local hrp=Character and Character:FindFirstChild("HumanoidRootPart")
		local v=hrp and not isrunning.Value and near(hrp)

		if v then
			local ok,result=pcall(function()
				return Travel(gmain(v),sys2:GetMurderer())
			end)
			
			if curr2==token and not(ok and result==false)then
				warn("(kryzium) engine failure:",v:GetFullName(),result)
				table.insert(add,v)
				task.wait(1)
			end
		end
		task.wait()
	end
end
travelenv.Event:Connect(function(BasePart)
	local ok,v=pcall(function(...)
		return Travel(BasePart)
	end)
	if ok and v==false then
		print(v)
	end;
end)
local signal_Detect_ChildAdded=sysf[2]('BindableEvent',{Parent=objs});
signal_Detect_ChildAdded.Event:Connect(function(T)
	local o,catchh=pcall(function()
		return Travel(T)
	end)
	if not o then
		warn(catchh)
	end
end)
local function dctogether(T)
	for i,v in pairs(T) do
		v:Disconnect()
	end
	table.clear(T)
end
local function stop()
	curr2=nil
	dctogether(gcons)
	table.clear(add)
end
local function bd(e)
	stop()
	coincontainer2=e
	local function push(v)
		if not table.find(add,v) then
			table.insert(add,v)
		end
	end
	table.insert(gcons,e.ChildAdded:Connect(push))
	table.insert(gcons,e.Destroying:Connect(stop))
	for _,v in ipairs(e:GetChildren()) do
		push(v)
	end

	curr2={}
	task.spawn(waa4,curr2)
end
------- this-------
function clear()
	for i,v in pairs(sysf)do if typeof(v)=='RBXScriptConnection' then v:Disconnect(); table.remove(sysf,i) end end
	for i,v in pairs(sysf[4])do if typeof(v)=='RBXScriptConnection' then v:Disconnect(); table.remove(sysf[4],i) end end
	for i,v in pairs(sysf[5])do if typeof(v)=='RBXScriptConnection' then v:Disconnect(); table.remove(sysf[5],i) end end
	for i,v in pairs(manualist)do table.remove(manualist,i) end
	for i,v in pairs(add)do table.remove(add,i) end
	return true
end

LocalPlayer.CharacterAdded:Connect(function(Char)
	Character=Char;
	Workspace.Gravity=gravity
	-- motor2(Char)
	if Char and Char:WaitForChild'HumanoidRootPart' then
		if autofarm then
			Char:WaitForChild'HumanoidRootPart'.Anchored=true;
			for i, v in next, Char:WaitForChild'Humanoid':WaitForChild'Animator':GetPlayingAnimationTracks() do
				v:Stop()
			end
		end
	end
	Char.Destroying:Connect(function()
		going=false;
		activethread=false;
		isrunning.Value=false;
		died.Value=true;
		died.Value=false;
	end)
end)
local ESPf=Make('Folder',{Parent=g'StarterGui'})
function sys2:Reloadesp()
	for _,v in pairs(ESPf:GetChildren())do
		v:Destroy()
	end
	for i,v in pairs(Players:GetPlayers())do
		if sys2:GetMurderer()==v then
			local h=sysf[2]('Highlight',{
				Parent=ESPf,
				Adornee=v.Character;
				FillColor=Color3.new(1,0,0)
			})
		elseif sys2:GetSheriff()==v then
			local h=sysf[2]('Highlight',{
				Parent=ESPf,
				Adornee=v.Character;
				FillColor=Color3.new(0,0,1)
			})
		else
			local h=sysf[2]('Highlight',{
				Parent=ESPf,
				Adornee=v.Character;
				FillColor=Color3.new(0,1,0)
			})
		end
	end
end

died:GetPropertyChangedSignal('Value'):Connect(function()
	if died.Value==true then
		clear()
		isrunning.Value=false;
		-- going=false;
		dctogether(gcons)
		if autofarm then
			table.insert(wscons,workspace.DescendantAdded:Connect(function(v)
				if v.Name=='CoinContainer' then
					bd(v)
				end
			end))
		end
	end
end)
sysf[4]={}
local bb=false
function Eee(v)
	if bb then return end
	bb=true
	v.Destroying:Connect(function()
		isrunning.Value=false
		activethread=autofarm
		coincontainer2=nil
		dctogether(wscons)
		dctogether(gcons)
		if autofarm then
			table.insert(wscons,workspace.DescendantAdded:Connect(function(v)
				if v.Name=='CoinContainer' then
					bd(v)
				end
			end))
		end
	end)
end
local forcesptop=false
task.spawn(function()
	while true do
		if coincontainer2~=nil then
			Eee(coincontainer2)
		end
		task.wait(.5)
	end
end)
Runtime:MakeToggle({
	Title='Toggle 3D Rendering ?',
	Toggle=true,
	Callback=function(val)
		RunService:Set3dRenderingEnabled(val)
	end
})
-- Runtime:MakeToggle({
-- 	Title='Force disable ESP ?',
-- 	Toggle=false,
-- 	Callback=function(val)
-- 		for _,v in pairs(ESPf:GetChildren())do
-- 			forcesptop=true
-- 			v.Adornee=nil
-- 			v:Destroy();
-- 		end
-- 		forcesptop=false
-- 	end
-- })
local antiAfkCon=nil
Runtime:MakeToggle({
	Title='Force Anti-Idle [!]',
	Toggle=true,
	Callback=function(val)
		if getconnections then
			for _, c in getconnections(LocalPlayer.Idled) do
				pcall(function() c:Disable() end) -- supposed to "pause" it
				pcall(function() c:Disconnect() end) -- supposed to disconnect it
			end
		end

		pcall(function() antiAfkCon:Disconnect() end)
		if val==true then
			antiAfkCon = LocalPlayer.Idled:Connect(function()
				local VirtualInputManager = Instance.new("VirtualInputManager")
				VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
				VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
				VirtualInputManager:Destroy()
			end)
		end
	end
})
Info:MakeButton({
	Title='Shutdown(script) engine [!]',
	Callback=function()
	end
})
Info:MakeButton({
	Title='Hub Version: '..Version,
	Callback=function()
	end
})
Info:MakeButton({
	Title='Time Ran',
	Callback=function()
		print(tostring(string.format('%0.f',tostring(tick()-iit))))
	end
})

Grind:MakeToggle({
	Title='Auto Farm ?',
	Toggle=false,
	Callback=function(Value)
		autofarm=Value
		if not Value then
			dctogether(wscons)
			dctogether(gcons)
			table.clear(gcons)
			table.clear(wscons)
			isrunning.Value=false;
			activethread=true;
			for i,v in pairs(sysf) do
				if typeof(v)=='RBXScriptConnection' then
					table.remove(sysf,i)
				end
			end;
		else
			table.insert(wscons,workspace.DescendantAdded:Connect(function(v)
				if v.Name=='CoinContainer' then
					bd(v)
				end
			end))
		end;
	end
})
local v1={}
Grind:MakeToggle({
	Title='Anti fling ?',
	Toggle=false,
	Callback=function(Value)
		if Value then
			v1[#v1+1]=RunService.RenderStepped:Connect(function()
				for _,player in pairs(Players:GetPlayers())do
					if player~=LocalPlayer and player.Character then
						for _,v in pairs(player.Character:GetChildren())do
							if v:IsA'BasePart' then
								v.CanCollide=false;
							end
						end
					end
				end
			end)
		else
			for i,t in pairs(v1)do
				t:Disconnect();
				table.remove(v1,i)
			end
		end
	end
})
Grind:MakeToggle({
	Title='Reset after finishing ?',
	Toggle=false,
	Callback=function(Value)
		canres=Value;
	end
})
Grind:MakeSlider({
	Title='Change Auto Farm Speed(10-30)',
	Value=Speed,
	MinValue=10,
	MaxValue=30,
	Callback=function(Value)
		Speed=Value;
		print(Speed)
	end
})

ESP:MakeToggle({
	Title='Toggle ESP ?',
	Toggle=false,-- Default initial state
	Callback=function(Value)
		if Value==true then
			forcesptop=false;
			while true do
				if forcesptop==true then
					for _,v in pairs(ESPf:GetChildren())do
						v:Destroy();
					end
					break
				end
				sys2:Reloadesp()
				task.wait(1)
			end
		elseif Value==false then
			forcesptop=true
			for _,v in pairs(ESPf:GetChildren())do
				v:Destroy();
			end
		end
	end
})

Kryzium:init()
print('Kryzium loaded successfully.')
