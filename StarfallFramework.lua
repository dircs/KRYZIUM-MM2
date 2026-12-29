local S=function(x) return game:GetService(x) end

local Players=S('Players')
local RunService=S('RunService')
local TweenService=S('TweenService')
local Workspace=S('Workspace')
local ReplicatedStorage=S('ReplicatedStorage')

local LocalPlayer=Players.LocalPlayer;
--updateeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee

local GameplayRemote=ReplicatedStorage:WaitForChild'Remotes':WaitForChild'Gameplay':WaitForChild('PlayerDataChanged',5);
local LocalPlayer=Players.LocalPlayer
local PlayerData={}
local IsFirstTime=true
GameplayRemote.OnClientEvent:Connect(function (Data)
    PlayerData=Data
	IsFirstTime=true;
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




if _G.System==nil then
	_G.System=true;
end
if not _G.AutoSpeed then
	_G.AutoSpeed=23
end
if not _G.AutoFarming then
	_G.AutoFarming=_G.System
end
local shutdown
--(credits)Infinite Yield (opensource OP commands panel)
function missing(t, f, fallback)
	if type(f) == t then return f end
	return fallback
end
firetouchinterest = missing("function", firetouchinterest)

if not firetouchinterest then
	warn('Some functions are disabled, but the script may run normally.')
end
local lasted=false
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
	local failures=0
	local Wait=0
	local Target
	local Last
	local previous
	local Path
	local Body

	local function Connect(RBXScriptConnection)
		table.insert(CConnections,RBXScriptConnection)
		return RBXScriptConnection
	end
	local function IsCoinValid(BasePart)
		local CC=pen[BasePart]
		return CC~=nil and not visit[BasePart] and BasePart.Transparency==0 and CC:IsDescendantOf(Workspace)and BasePart:IsDescendantOf(CC)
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
		local rad=math.huge
		for part in pairs(pen)do
			if part.Transparency~=0 then
				pcall(function (...)
					visit[part]=nil
				end)
			end
			if IsCoinValid(part)and GetMagnitude(part)<rad then
				ch,rad=part,GetMagnitude(part)
			end
		end
		return ch
	end
	local GetAwaiting=function (p)
		local min=5
		local w=0.5
		for part in pairs(pen)do
			if IsCoinValid(p) then
				min=math.min(min,(part.Position-p).Magnitude)
			end
		end
		local pox=1-min/5
		return w+(2-w)*pox
	end

	local Tween,Progress,targetWenn,Origin
	local isRunning=false;
	local function stop()
		if Tween then
			Tween:Cancel()
			Progress:Destroy()
		end
		Tween,Progress,targetWenn=nil,nil,nil
	end
	local function SetHold()
		if Body then return end
		Body=Make('BodyVelocity',{
			MaxForce=Vector3.new(math.huge,math.huge,math.huge);
			Velocity=Vector3.zero;
			Parent=root;
		})
	end
	local function SetFree()
		if not Body then return end
		stop()
		Path=nil;
		for part in pairs(Coll)do
			part.CanCollide=true
		end
		table.clear(Coll);
		Body:Destroy();
		Body=nil;
		if _G.AutoFarming==false then
			root.Parent:SetPrimaryPartCFrame(CFrame.new(root.Position.X,root.Position.Y-20,root.Position.Z))
			delay(0.5,function ()
				root.Anchored=true;
			end)
		else
			root.Anchored=true
		end
	end
	local function SetFreeze()
		local Animator=Humanoid:FindFirstChildOfClass'Animator';
		if Animator then
			for _,fx in ipairs(Animator:GetPlayingAnimationTracks())do
				fx:Stop(0)
			end
		end
	end
	local function Add(BasePart,CoinContainer)
		pen[BasePart]=CoinContainer
	end
	local function Wipe(BasePart)
		pcall(function (...)
			pen[BasePart]=nil;
			visit[BasePart]=nil
		end)
		if Target==BasePart then
			Target=nil;
		end
	end
	local GetMain=function (g)
		if g and g:FindFirstChild'CoinVisual' then
			return g:FindFirstChild'CoinVisual';
		end
		return nil
	end
	local UpdateAsync=(function (dt)
		if os.clock()<Wait and Last and Last:IsDescendantOf(Workspace) and Last.Transparency==0 then
			return
		end
		if _G.AutoFarming==false then
			return
		end
		Wait=0;
		if _G.System then
			Target = GetNearest()
		elseif Target and not IsCoinValid(Target) then
			Target = nil
		end
		if not Target then
			SetFree()return;
		end
		if previous and Target~=previous then
			failures=failures+1
		end
		previous=Target
		SetHold();
		SetFreeze();
		if IsFirstTime==true then
			char:SetPrimaryPartCFrame(CFrame.new(Target.Position.X,Target.Position.Y,Target.Position.Z))
			IsFirstTime=false;
			return
		end
		if targetWenn~=Target then
			stop()
			targetWenn=Target
			Origin=Path or root.Position;
			local Dist=(Target.Position-Origin).Magnitude;
			local Frac=0;
			if Dist>7 then
				Frac=1-7/Dist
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
		local OriginPos=Path or root.Position
		local OPathFinish=Target.Position;
		local has=OPathFinish-OriginPos
		local Finished=Tween.PlaybackState==Enum.PlaybackState.Completed;
		if Finished and not isRunning then
			isRunning=true;
			Finished=false;
			Tween=TweenService:Create(Progress,TweenInfo.new(1.2,Enum.EasingStyle.Elastic,Enum.EasingDirection.Out),{Value=1})
			Tween:Play();
		end
		local past=_G.AutoSpeed*dt;
		local HasFinished=failures>=10 --or has.Magnitude<=past
		local Pos=OPathFinish
		if not HasFinished then
			HasFinished=Tween.PlaybackState==Enum.PlaybackState.Completed
			if not HasFinished then
				Pos=Origin:Lerp(OPathFinish,Progress.Value);
			end
		end
		local rt=CFrame.Angles(math.rad(90),0,0)
		-- if firetouchinterest then
		-- 	root.CFrame=CFrame.new(Pos+Vector3.new(0,-3,0))*rt
		-- 	if Finished then
		-- 		if firetouchinterest and char and char:FindFirstChild'HumanoidRootPart' and Target and Target.Transparency==0 then
		-- 			firetouchinterest(Target,char:FindFirstChild'HumanoidRootPart',1)
		-- 		end
		-- 	end
		-- else
			root.CFrame=CFrame.new(Pos)*rt
		-- end
		root.Anchored=false;
		-- local c=findMurderer()~=LocalPlayer and findMurderer().Character and (findMurderer().Character.PrimaryPart.Position-char.PrimaryPart.Position).magnitude<=15
		-- if c then
		-- 	local powpwpw=root.Position+Vector3.new(0,-20,0)
		-- 	char:SetPrimaryPartCFrame(root.CFrame+powpwpw)
		-- end
		Path=Pos;
		root.AssemblyLinearVelocity=Vector3.zero;
		root.AssemblyAngularVelocity=Vector3.zero;
		for _,obj in pairs(char:GetChildren())do
			if obj:IsA'BasePart' then
				obj.CanCollide=false;
			end
		end
		if HasFinished then
			pen[Target]=nil;
			visit[Target]=true
			Last=Target;
			failures=0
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
			if not CCInner:IsDescendantOf(Workspace) then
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
		for _, connection in ipairs(CConnections)do
			connection:Disconnect();
		end
		table.clear(CConnections)
		table.clear(pen)
		table.clear(visit)
		table.clear(Reg)
		Target=nil
		SetFree()
	end
	shutdown=ShutdownAsync
	Connect(Humanoid.Died:Once(ShutdownAsync))
end

LocalPlayer.CharacterAdded:Connect(function (Char)
	IsFirstTime=false;
	StartEngineSync(Char)
end)
if LocalPlayer.Character then
	StartEngineSync(LocalPlayer.Character)
end
print('StartEngineSync')
