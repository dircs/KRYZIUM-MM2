local S=function(x) return game:GetService(x) end

local Players=S('Players')
local RunService=S('RunService')
local TweenService=S('TweenService')
local Workspace=S('Workspace')
local ReplicatedStorage=S('ReplicatedStorage')

local LocalPlayer=Players.LocalPlayer;


local GameplayRemote=ReplicatedStorage:WaitForChild'Remotes':WaitForChild'Gameplay':WaitForChild('PlayerDataChanged',5);
local LocalPlayer=Players.LocalPlayer
local PlayerData={}
local IsFirstTime=true
GameplayRemote.OnClientEvent:Connect(function (Data)
    PlayerData=Data
	IsFirstTime=true;
end)
local function findMurderer()
    for _,i in ipairs(game.Players:GetPlayers()) do
        if i.Backpack:FindFirstChild("Knife")then
            return i
        end
    end
    for _,i in ipairs(game.Players:GetPlayers()) do
        if not i.Character then continue end
        if i.Character:FindFirstChild("Knife")then
            return i
        end
    end
    if PlayerData then
        for player,data in PlayerData do
            if data.Role=="Murderer" then
                if game.Players:FindFirstChild(player)then
                    return game.Players:FindFirstChild(player)
                end
            end
        end
    end
    return nil
end
local function findSheriff()
    for _,i in ipairs(game.Players:GetPlayers()) do
        if i.Backpack:FindFirstChild("Gun")then
            return i
        end
    end
    for _,i in ipairs(game.Players:GetPlayers()) do
        if not i.Character then continue end
        if i.Character:FindFirstChild("Gun")then
            return i
        end
    end
    if PlayerData then
        for player,data in PlayerData do
            if data.Role=="Sheriff" then
                if game.Players:FindFirstChild(player)then
                    return game.Players:FindFirstChild(player)
                end
            end
        end
    end
    return nil
end




if _G.System==nil then
	_G.System=true;
end
if not _G.AutoSpeed then
	_G.AutoSpeed=30
end
local shutdown
--(credits)Infinite Yield (opensource OP commands panel)
function missing(t,f,fallback)
	if type(f)==t then return f end
	return fallback
end
firetouchinterest=missing("function",firetouchinterest)

if not firetouchinterest then
	warn('Some functions are disabled,but the script may run normally.')
end
local lasted=false
function anim2track(asset_id)
	local objs=game:GetObjects(asset_id)
	for i=1,#objs do
		if objs[i]:IsA("Animation")then
			return objs[i].AnimationId
		end
	end
	return asset_id
end
local StartEngineSync=function (char)
	if shutdown then
		shutdown()
	end
	local Humanoid=char:WaitForChild'Humanoid';
	local root=char:WaitForChild'HumanoidRootPart';
	if Humanoid.Health<=0 then return end
	local CConnections={}
	local Reg={}
	local pen={}
	local Coll={}
	local visit={}
	local Wait=0
	local prior
	local Target
	local Last
	local Path
	local Body
	local auto,er

	local function Connect(RBXScriptConnection)
		table.insert(CConnections,RBXScriptConnection)
		return RBXScriptConnection
	end
	local function IsCoinValid(BasePart)
		local CC=pen[BasePart]
		return CC~=nil and BasePart.Transparency==0 and CC:IsDescendantOf(Workspace)and BasePart:IsDescendantOf(CC)
	end
	local function Modify(V,Values)
		assert(type(Values)=='table','Values is not a table (#2 argument for Modify)')
		for i,v in pairs(Values)do
			if type(i)=='number' then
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
	local GetMagnitude=function (BasePart)
		return(BasePart.Position-root.Position).Magnitude
	end
	local GetNearest=function ()
		local ch
		local er
		local rad=math.huge
		local murderer=findMurderer()
		for part in pairs(pen)do
			if murderer and murderer.Character and murderer.Character:FindFirstChild'Head' and GetMagnitude(murderer.Character.Head)<=15 then
				er=murderer.Character.Head
			end
			if IsCoinValid(part)and GetMagnitude(part)<rad then
				ch,rad=part,GetMagnitude(part)
			end
		end
		return ch,er
	end
	local GetAwaiting=function (p)
		local min=5
		local w=0.5
		for part in pairs(pen)do
			if IsCoinValid(p)then
				min=math.min(min,(part.Position-p).Magnitude)
			end
		end
		local pox=1-min/5
		return w+(2-w)*pox
	end
	local Tween,Progress,targetWenn,Origin
	local function AutocompleteFunction()
		SetHold()
		root.Anchored=false
		Target,Last=nil,nil
		Wait=0

		if targetWenn~="FUGA" or Tween.PlaybackState==Enum.PlaybackState.Completed then
			stop()
			targetWenn="FUGA"
			Origin=Path or root.Position
			Progress=Instance.new("NumberValue")
			Tween=TweenService:Create(
				Progress,
				TweenInfo.new(1000000/_G.AutoSpeed+5,Enum.EasingStyle.Linear),
				{ Value=1 }
			)
			Tween:Play()
		end

		local destino=Origin + Vector3.new(-1000000,0,0)
		local pos=Origin:Lerp(destino,Progress.Value)
		root.CFrame=CFrame.new(pos)
		root.AssemblyLinearVelocity=Vector3.zero
		root.AssemblyAngularVelocity=Vector3.zero
		Path=pos
	end

	local isRunning=false;
	function stop()
		if Tween then
			Tween:Cancel()
			Progress:Destroy()
		end
		Tween,Progress,targetWenn=nil,nil,nil
	end
	function SetHold()
		if Body then return end
		Body=Make('BodyVelocity',{
			MaxForce=Vector3.new(math.huge,math.huge,math.huge);
			Velocity=Vector3.zero;
			Parent=root;
		})
	end
	function SetFree()
		if not Body then return end
		stop()
		Path=nil;
		for part in pairs(Coll)do
			part.CanCollide=true
		end
		table.clear(Coll);
		Body:Destroy();
		Body=nil;
		root.Anchored=true
	end
	local function SetFreeze()
		-- local Animator=Humanoid:FindFirstChildOfClass'Animator';
		-- if Animator then
		-- 	for _,fx in ipairs(Animator:GetPlayingAnimationTracks())do
		-- 		fx:Stop(0)
		-- 	end
		-- end
	end
	local function Add(BasePart,CoinContainer)
		if BasePart.Anchored then
			BasePart.CanCollide=false
		end
		pen[BasePart]=CoinContainer
		if er and IsCoinValid(BasePart) then
			local pos=root.Position
			local best=prior or auto
			if not (best and IsCoinValid(best))
				or (BasePart.Position-pos).Magnitude<(best.Position-pos).Magnitude then
				prior=BasePart
			end
		end
	end
	local function Wipe(BasePart)
		pen[BasePart]=nil;
		if Target==BasePart then
			Target=nil;
		end
	end
	local GetMain=function (g)
		return g:FindFirstChild'CoinVisual' or g
	end
	local UpdateAsync=(function ()
		if os.clock()<Wait and Last and Last:IsDescendantOf(Workspace) and Last.Transparency==0 then
			return
		end
		Wait=0;
		if _G.System then
			auto,er=GetNearest()
		end
		if _G.System then
			Target=GetNearest()
		elseif Target and not IsCoinValid(Target)then
			Target=nil
		end
		if prior and not IsCoinValid(prior) then
			prior=nil
		end
		if prior and _G.System then
			Target=prior
		elseif auto and auto~=Target and IsCoinValid(auto) then
			local pos2=root.Position
			if not Target or (auto.Position-pos2).Magnitude<(Target.Position-pos2).Magnitude-1 then
				Target=auto
			end
		end
		-- if er then
		-- 	AutocompleteFunction()
		-- 	return
		-- end
		if not Target then
			SetFree()return;
		end
		SetHold();
		if IsFirstTime==true then
			char:SetPrimaryPartCFrame(CFrame.new(Target.Position.X,Target.Position.Y,Target.Position.Z))
			local load=anim2track('rbxassetid://110348711077449');
			local AnimIn=Make('Animation',{Parent=S'Lighting',AnimationId=load})
			if char and char:FindFirstChild'Humanoid' then
				local Hide=char:FindFirstChild'Humanoid':LoadAnimation(AnimIn)
				Hide.Priority=Enum.AnimationPriority.Action;
				Hide:Play();
			end
			root.Anchored=false;
            IsFirstTime=false;
            return
		end
		if targetWenn~=Target then
			stop()
			targetWenn=Target
			Origin=Path or root.Position;
			local Dist=(Target.Position-Origin).Magnitude;
			local Frac=0;
			if Dist>10 then
				Frac=1-10/Dist
			end
			isRunning=false;
			Progress=Make('NumberValue',{Parent=S('Lighting')})
			Tween=TweenService:Create(
				Progress,
				TweenInfo.new(math.max(Dist*Frac/_G.AutoSpeed,0.05),Enum.EasingStyle.Linear),
				{Value=Frac}
			);
			Tween:Play();
		end
		local OPathFinish=Target.Position;
		local Finished=Tween.PlaybackState==Enum.PlaybackState.Completed;
		if Finished and not isRunning then
			isRunning=true;
			Finished=false;
			Tween=TweenService:Create(Progress,TweenInfo.new(7,Enum.EasingStyle.Elastic,Enum.EasingDirection.Out),{Value=1})
			Tween:Play();
			pcall(function()
				if firetouchinterest then
					firetouchinterest(Target,root,true)
					task.delay(0.5,function ()
						firetouchinterest(Target,root,false)
					end)
				end
			end)
		end
		local HasFinished=Finished
		local Pos=OPathFinish;
		if not HasFinished then
			Pos=Origin:Lerp(OPathFinish,Progress.Value);
		end
		local rt=CFrame.Angles(math.rad(90),0,0)
        
		Path=Pos;
        root.Anchored=false;
		root.CFrame=CFrame.new(Pos)--*rt
		root.AssemblyLinearVelocity=Vector3.zero;
		root.AssemblyAngularVelocity=Vector3.zero;
		for _,obj in pairs(char:GetChildren())do
			if obj:IsA'BasePart' then
				obj.CanCollide=false;
			end
		end
		if HasFinished then
			pen[Target]=nil;
			Last=Target;
			stop();
			Path=nil;
			Target=nil;
			Wait=os.clock()+GetAwaiting(OPathFinish)
			root.Anchored=true;
			stop();
		end
	end)
	local function BindContainers(CCInner)
		if not _G.System or Reg[CCInner] then
			return
		end
		Reg[CCInner]=true
		local props={};
		local function Remove()
			for _,c in ipairs(props)do
				if typeof(c)=='RBXScriptConnection' then
					c:Disconnect();
				end
			end
			Reg[CCInner]=nil;
			for BasePart,Parent in pairs(pen)do
				if Parent==CCInner then
					Wipe(BasePart);
				end
			end
		end
		table.insert(props,Connect(CCInner.Destroying:Once(Remove)))
		table.insert(props,Connect(CCInner.AncestryChanged:Connect(function ()
			if not CCInner:IsDescendantOf(Workspace)then
				Remove()
			end
		end)))
		table.insert(props,Connect(CCInner.ChildAdded:Connect(function (item)
			local m=GetMain(item)
			Add(m,CCInner)
		end)))
		table.insert(props,Connect(CCInner.ChildRemoved:Connect(function (v)
			local m=GetMain(v)
			Wipe(m)
		end)))
		for _,item in ipairs(CCInner:GetDescendants())do
			if item:IsA'BasePart' then
				Add(item,CCInner)
			end
		end
	end
	Connect(Workspace.ChildAdded:Connect(function (obj)
		if obj==char then return end
		Connect(obj.ChildAdded:Connect(function (Children)
			if Children.Name=='CoinContainer' then
				BindContainers(Children)
			end
		end))
		local CCInner=obj:FindFirstChild('CoinContainer');
		if CCInner then
			BindContainers(CCInner)
		end
	end))
	Connect(RunService.Stepped:Connect(function ()
		if not Body then return end
		for _,part in ipairs(char:GetDescendants())do
			if part:IsA'BasePart' and part.CanCollide then
				Coll[part]=true;
				part.CanCollide=false;
			end
		end
	end))
	Connect(RunService.Heartbeat:Connect(UpdateAsync))
	local function ShutdownAsync()
		for _,connection in ipairs(CConnections)do
			connection:Disconnect();
		end
		table.clear(CConnections)
		table.clear(pen)
		table.clear(Reg)
		Target=nil
		SetFree()
	end
	shutdown=ShutdownAsync
	Connect(Humanoid.Died:Once(ShutdownAsync))
end

LocalPlayer.CharacterAdded:Connect(function (Char)
	IsFirstTime=false;
	if LocalPlayer.Character:FindFirstChild'HumanoidRootPart' then
		LocalPlayer.Character.HumanoidRootPart.Anchored=true;
	end
	StartEngineSync(Char)
end)
if LocalPlayer.Character then
	if LocalPlayer.Character:FindFirstChild'HumanoidRootPart' then
		LocalPlayer.Character.HumanoidRootPart.Anchored=true;
	end
	StartEngineSync(LocalPlayer.Character)
end
print('StartEngineSync')
