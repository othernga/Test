-- LOLCAT HUB v1.0 BETA CUT
-- Legitimate Roblox Studio LocalScript for your own experience.
-- Place in StarterPlayer > StarterPlayerScripts.
-- Features are client-side testing/cosmetic tools. No player targeting or fling.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("LolcatHub")
if old then old:Destroy() end

local themes = {
 Purple = {main=Color3.fromRGB(139,92,246), dark=Color3.fromRGB(18,14,29), panel=Color3.fromRGB(29,23,43), card=Color3.fromRGB(40,32,58), text=Color3.fromRGB(245,240,255)},
 Pink = {main=Color3.fromRGB(244,93,168), dark=Color3.fromRGB(30,14,25), panel=Color3.fromRGB(48,24,39), card=Color3.fromRGB(64,32,52), text=Color3.fromRGB(255,240,248)},
 Red = {main=Color3.fromRGB(239,68,68), dark=Color3.fromRGB(28,13,15), panel=Color3.fromRGB(47,23,25), card=Color3.fromRGB(63,31,34), text=Color3.fromRGB(255,240,240)},
 Orange = {main=Color3.fromRGB(249,140,54), dark=Color3.fromRGB(29,19,12), panel=Color3.fromRGB(48,32,21), card=Color3.fromRGB(65,43,27), text=Color3.fromRGB(255,246,235)},
 Yellow = {main=Color3.fromRGB(230,190,55), dark=Color3.fromRGB(27,24,13), panel=Color3.fromRGB(46,41,22), card=Color3.fromRGB(62,55,29), text=Color3.fromRGB(255,252,230)},
 Green = {main=Color3.fromRGB(62,190,115), dark=Color3.fromRGB(12,25,19), panel=Color3.fromRGB(22,43,32), card=Color3.fromRGB(30,59,43), text=Color3.fromRGB(235,255,242)},
 Mint = {main=Color3.fromRGB(54,205,183), dark=Color3.fromRGB(12,26,25), panel=Color3.fromRGB(21,45,42), card=Color3.fromRGB(29,61,57), text=Color3.fromRGB(233,255,252)},
 Cyan = {main=Color3.fromRGB(42,190,220), dark=Color3.fromRGB(10,23,29), panel=Color3.fromRGB(19,41,51), card=Color3.fromRGB(27,56,69), text=Color3.fromRGB(235,251,255)},
 Blue = {main=Color3.fromRGB(65,125,245), dark=Color3.fromRGB(12,17,31), panel=Color3.fromRGB(22,31,52), card=Color3.fromRGB(31,44,72), text=Color3.fromRGB(239,245,255)},
 Navy = {main=Color3.fromRGB(92,115,190), dark=Color3.fromRGB(12,16,29), panel=Color3.fromRGB(21,28,48), card=Color3.fromRGB(29,39,66), text=Color3.fromRGB(239,243,255)},
 White = {main=Color3.fromRGB(120,125,145), dark=Color3.fromRGB(30,31,37), panel=Color3.fromRGB(48,49,57), card=Color3.fromRGB(63,64,73), text=Color3.fromRGB(255,255,255)},
 Black = {main=Color3.fromRGB(160,120,210), dark=Color3.fromRGB(9,9,12), panel=Color3.fromRGB(22,22,28), card=Color3.fromRGB(32,32,40), text=Color3.fromRGB(245,245,250)},
}
local currentTheme = themes.Purple
local function tween(obj, info, props) local t=TweenService:Create(obj, info, props); t:Play(); return t end
local function corner(obj, radius) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,radius or 10); c.Parent=obj; return c end
local function stroke(obj, color, transparency) local s=Instance.new("UIStroke"); s.Color=color or currentTheme.main; s.Transparency=transparency or .35; s.Thickness=1; s.Parent=obj; return s end

local gui=Instance.new("ScreenGui")
gui.Name="LolcatHub"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; gui.DisplayOrder=100; gui.Parent=playerGui
local scale=Instance.new("UIScale"); scale.Parent=gui
local function updateScale()
 local cam=workspace.CurrentCamera; if not cam then return end
 local v=cam.ViewportSize; scale.Scale=math.clamp(math.min(v.X/850,v.Y/650),.62,1)
end
updateScale()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale) end

-- Lightweight FPS counter overlay (client-side frame-rate estimate)
local fpsEnabled = true
local fpsLabel = Instance.new("TextLabel")
fpsLabel.Name = "FPSCounter"
fpsLabel.ZIndex = 10
fpsLabel.AnchorPoint = Vector2.new(1, 0)
fpsLabel.Position = UDim2.new(1, -14, 0, 14)
fpsLabel.Size = UDim2.fromOffset(112, 30)
fpsLabel.BackgroundColor3 = currentTheme.panel
fpsLabel.BackgroundTransparency = 0.12
fpsLabel.BorderSizePixel = 0
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.Text = "FPS: --"
fpsLabel.TextSize = 13
fpsLabel.TextColor3 = currentTheme.text
fpsLabel.Visible = fpsEnabled
fpsLabel.Parent = gui
corner(fpsLabel, 8)
local fpsOutline = stroke(fpsLabel, currentTheme.main, 0.2)
local frameCount, fpsElapsed = 0, 0
RunService.RenderStepped:Connect(function(dt)
 frameCount += 1
 fpsElapsed += dt
 if fpsElapsed >= 0.5 then
  local fps = math.floor(frameCount / fpsElapsed + 0.5)
  fpsLabel.Text = "FPS: " .. tostring(fps)
  frameCount, fpsElapsed = 0, 0
 end
end)

local main=Instance.new("Frame"); main.Name="Main"; main.AnchorPoint=Vector2.new(.5,.5); main.Position=UDim2.fromScale(.5,.53); main.Size=UDim2.fromOffset(760,510); main.BackgroundColor3=currentTheme.dark; main.BorderSizePixel=0; main.Visible=false; main.Parent=gui; corner(main,16); stroke(main,currentTheme.main,.15)
local sizeConstraint=Instance.new("UISizeConstraint"); sizeConstraint.MinSize=Vector2.new(330,300); sizeConstraint.MaxSize=Vector2.new(900,650); sizeConstraint.Parent=main
local top=Instance.new("Frame"); top.Size=UDim2.new(1,0,0,54); top.BackgroundColor3=currentTheme.panel; top.BorderSizePixel=0; top.Parent=main; corner(top,16)
local topCover=Instance.new("Frame"); topCover.Position=UDim2.new(0,0,1,-15); topCover.Size=UDim2.new(1,0,0,15); topCover.BackgroundColor3=currentTheme.panel; topCover.BorderSizePixel=0; topCover.Parent=top
local title=Instance.new("TextLabel"); title.BackgroundTransparency=1; title.Position=UDim2.fromOffset(18,0); title.Size=UDim2.new(1,-130,1,0); title.Font=Enum.Font.GothamBold; title.Text="🐱 LOLCAT HUB  |  v1.0 BETA CUT"; title.TextColor3=currentTheme.text; title.TextSize=18; title.TextXAlignment=Enum.TextXAlignment.Left; title.Parent=top
local close=Instance.new("TextButton"); close.Size=UDim2.fromOffset(36,34); close.Position=UDim2.new(1,-46,0,10); close.Text="×"; close.Font=Enum.Font.GothamBold; close.TextSize=24; close.TextColor3=currentTheme.text; close.BackgroundColor3=currentTheme.card; close.Parent=top; corner(close,9)
local minimize=Instance.new("TextButton"); minimize.Size=UDim2.fromOffset(36,34); minimize.Position=UDim2.new(1,-88,0,10); minimize.Text="—"; minimize.Font=Enum.Font.GothamBold; minimize.TextSize=20; minimize.TextColor3=currentTheme.text; minimize.BackgroundColor3=currentTheme.card; minimize.Parent=top; corner(minimize,9)
local body=Instance.new("Frame"); body.Position=UDim2.fromOffset(12,64); body.Size=UDim2.new(1,-24,1,-76); body.BackgroundTransparency=1; body.Parent=main
local sidebar=Instance.new("ScrollingFrame"); sidebar.Size=UDim2.new(0,148,1,0); sidebar.BackgroundColor3=currentTheme.panel; sidebar.BorderSizePixel=0; sidebar.ScrollBarThickness=3; sidebar.CanvasSize=UDim2.new(); sidebar.AutomaticCanvasSize=Enum.AutomaticSize.Y; sidebar.Parent=body; corner(sidebar,12)
local sideLayout=Instance.new("UIListLayout"); sideLayout.Padding=UDim.new(0,7); sideLayout.SortOrder=Enum.SortOrder.LayoutOrder; sideLayout.Parent=sidebar
local sidePad=Instance.new("UIPadding"); sidePad.PaddingTop=UDim.new(0,10); sidePad.PaddingLeft=UDim.new(0,9); sidePad.PaddingRight=UDim.new(0,9); sidePad.PaddingBottom=UDim.new(0,10); sidePad.Parent=sidebar
local pages=Instance.new("Frame"); pages.Position=UDim2.new(0,160,0,0); pages.Size=UDim2.new(1,-160,1,0); pages.BackgroundTransparency=1; pages.ClipsDescendants=true; pages.Parent=body
local pageNames={"Main","Games","Search","Morphs","Admin","Speedrun","Themes","idk","Settings"}
local pageFrames={}; local tabButtons={}; local activePage=nil
local reopen -- forward declaration: applyTheme uses this before the button is created
local function applyTheme()
 main.BackgroundColor3=currentTheme.dark; top.BackgroundColor3=currentTheme.panel; topCover.BackgroundColor3=currentTheme.panel; sidebar.BackgroundColor3=currentTheme.panel
 title.TextColor3=currentTheme.text; close.TextColor3=currentTheme.text; minimize.TextColor3=currentTheme.text
 fpsLabel.BackgroundColor3=currentTheme.panel; fpsLabel.TextColor3=currentTheme.text; fpsOutline.Color=currentTheme.main
 for _,b in pairs(tabButtons) do b.TextColor3=currentTheme.text; b.BackgroundColor3=(b.Name==activePage and currentTheme.main or currentTheme.card) end
 for _,p in pairs(pageFrames) do
  for _,d in ipairs(p:GetDescendants()) do
   if (d:IsA("TextLabel") or d:IsA("TextBox")) and d:GetAttribute("KeepTextColor")~=true then d.TextColor3=currentTheme.text end
   if (d:IsA("Frame") or d:IsA("ScrollingFrame") or d:IsA("TextBox") or d:IsA("TextButton")) and d:GetAttribute("ThemeCard") then d.BackgroundColor3=currentTheme.card end
   if d:GetAttribute("ThemeAccent") then d.BackgroundColor3=currentTheme.main end
  end
 end
 reopen.BackgroundColor3=currentTheme.main
end
local function makePage(name)
 local p=Instance.new("ScrollingFrame"); p.Name=name; p.Size=UDim2.fromScale(1,1); p.BackgroundTransparency=1; p.BorderSizePixel=0; p.ScrollBarThickness=4; p.CanvasSize=UDim2.new(); p.AutomaticCanvasSize=Enum.AutomaticSize.Y; p.Visible=false; p.Parent=pages
 local l=Instance.new("UIListLayout"); l.Padding=UDim.new(0,9); l.SortOrder=Enum.SortOrder.LayoutOrder; l.Parent=p
 local pad=Instance.new("UIPadding"); pad.PaddingTop=UDim.new(0,4); pad.PaddingLeft=UDim.new(0,4); pad.PaddingRight=UDim.new(0,8); pad.PaddingBottom=UDim.new(0,12); pad.Parent=p
 pageFrames[name]=p; return p
end
local function switchPage(name)
 if not pageFrames[name] then return end
 activePage=name
 for n,p in pairs(pageFrames) do
  if n==name then p.Visible=true; p.Position=UDim2.fromOffset(16,0); p.CanvasPosition=Vector2.zero; tween(p,TweenInfo.new(.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.fromOffset(0,0)}) else p.Visible=false end
 end
 for n,b in pairs(tabButtons) do tween(b,TweenInfo.new(.16),{BackgroundColor3=(n==name and currentTheme.main or currentTheme.card)}) end
end
for i,name in ipairs(pageNames) do
 makePage(name)
 local b=Instance.new("TextButton"); b.Name=name; b.Size=UDim2.new(1,0,0,38); b.BackgroundColor3=currentTheme.card; b.BorderSizePixel=0; b.Text="  "..({Main="⌂",Games="▦",Search="⌕",Morphs="✦",Admin="⚙",Speedrun="◷",Themes="◈",Settings="☰",idk="✧"})[name].."   "..name; b.Font=Enum.Font.GothamSemibold; b.TextSize=13; b.TextXAlignment=Enum.TextXAlignment.Left; b.TextColor3=currentTheme.text; b.Parent=sidebar; corner(b,9); tabButtons[name]=b; b.MouseButton1Click:Connect(function() switchPage(name) end)
end
local function label(parent,text,size)
 local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Size=UDim2.new(1,-4,0,26); l.Font=Enum.Font.GothamSemibold; l.Text=text; l.TextColor3=currentTheme.text; l.TextSize=size or 15; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextWrapped=true; l.Parent=parent; return l
end
local function card(parent,height)
 local f=Instance.new("Frame"); f.Size=UDim2.new(1,-4,0,height or 70); f.BackgroundColor3=currentTheme.card; f.BorderSizePixel=0; f.Parent=parent; f:SetAttribute("ThemeCard",true); corner(f,11); return f
end
local function button(parent,text,callback,width)
 local b=Instance.new("TextButton"); b.Size=UDim2.new(width or 1,-8,0,36); b.BackgroundColor3=currentTheme.main; b.BorderSizePixel=0; b.Text=text; b.Font=Enum.Font.GothamSemibold; b.TextSize=13; b.TextColor3=Color3.new(1,1,1); b.Parent=parent; b:SetAttribute("ThemeAccent",true); corner(b,9); b.MouseButton1Click:Connect(callback); return b
end
local function row(parent,height)
 local f=Instance.new("Frame"); f.Size=UDim2.new(1,-16,0,height or 42); f.Position=UDim2.fromOffset(8,0); f.BackgroundTransparency=1; f.Parent=parent; return f
end
local function status(parent,text)
 local l=label(parent,text,12); l.TextColor3=currentTheme.main; l.Size=UDim2.new(1,-8,0,32); return l
end

-- Main page
local p=pageFrames.Main
label(p,"Welcome back, "..player.DisplayName.."!",20)
label(p,"Your all-in-one local testing dashboard.",13)
local welcome=card(p,92); local wl=label(welcome,"LOLCAT HUB v1.0 BETA CUT",18); wl.Position=UDim2.fromOffset(14,10); local w2=label(welcome,"BETA CUT • 9 tabs • 12 color themes • FPS counter",12); w2.Position=UDim2.fromOffset(14,42); w2.TextColor3=currentTheme.main
local st=status(p,"Status: Ready. Choose a tab to get started.")
button(p,"Open Themes",function() switchPage("Themes") end)
button(p,"Quick reset character movement",function() local c=player.Character; local h=c and c:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed=16; h.JumpPower=50 end end)

-- Game database and picker
local gameData={
 ["DOORS"]={"Rush","Ambush","Eyes","Screech","Seek","Figure","Jack","Dupe","Halt","Hide","Guiding Light","StemsEntity (Balls)","Weaveling","Creak","Noise","Scribbles","Bash","Blitz","Lookman","Groundskeeper","A-60","A-120","Gloombat Swarm","Monument","Sally"},
 ["Pressure"]={"Searchlights","P.AI.nter","Eyefestation","The Angler","Pinkie","Froger","Chainsmoker","Pandemonium"},
 ["Grace"]={"Slugfish","Dozer","Heed","Slight","Sorrow","Elkman"},
 ["Natural Disaster Survival"]={"Tornado","Flash Flood","Earthquake","Meteor Shower","Volcanic Eruption","Acid Rain","Thunderstorm","Blizzard"},
 ["Apeirophobia"]={"Skin-Stealer","Watcher","Hound","Smiler","Titan Smiler"},
 ["Piggy"]={"Piggy","Mother","Father","Memory","Clowny","Torcher"},
}
local selectedGame="DOORS"
local gp=pageFrames.Games; label(gp,"Game library",18); label(gp,"Pick a game to view its entities or events.",12)
local gameButtons=card(gp,210); local gameGrid=Instance.new("UIGridLayout"); gameGrid.CellSize=UDim2.new(0,145,0,36); gameGrid.CellPadding=UDim2.fromOffset(7,7); gameGrid.Parent=gameButtons; local gamePad=Instance.new("UIPadding"); gamePad.PaddingTop=UDim.new(0,10); gamePad.PaddingLeft=UDim.new(0,10); gamePad.Parent=gameButtons
local gameStatus=status(gp,"Selected: DOORS")
local function selectGame(name) selectedGame=name; gameStatus.Text="Selected: "..name..(name=="Natural Disaster Survival" and " • Events" or " • Entities"); end
for name in pairs(gameData) do button(gameButtons,name,function() selectGame(name) end,1) end
button(gp,"Open Search for selected game",function() switchPage("Search") end)

-- Search page
local sp=pageFrames.Search; label(sp,"Game content search",18); local searchHint=label(sp,"Searching: DOORS",12)
local searchBox=Instance.new("TextBox"); searchBox.Size=UDim2.new(1,-8,0,40); searchBox.BackgroundColor3=currentTheme.card; searchBox.PlaceholderText="Search entities / events..."; searchBox.Text=""; searchBox.ClearTextOnFocus=false; searchBox.Font=Enum.Font.Gotham; searchBox.TextSize=14; searchBox.TextColor3=currentTheme.text; searchBox.Parent=sp; corner(searchBox,9)
local results=Instance.new("ScrollingFrame"); results.Size=UDim2.new(1,-4,0,260); results.BackgroundColor3=currentTheme.card; results.BorderSizePixel=0; results.ScrollBarThickness=4; results.AutomaticCanvasSize=Enum.AutomaticSize.Y; results.CanvasSize=UDim2.new(); results.Parent=sp; results:SetAttribute("ThemeCard",true); corner(results,11)
local resultLayout=Instance.new("UIListLayout"); resultLayout.Padding=UDim.new(0,5); resultLayout.Parent=results
local resultPad=Instance.new("UIPadding"); resultPad.PaddingTop=UDim.new(0,8); resultPad.PaddingLeft=UDim.new(0,8); resultPad.PaddingRight=UDim.new(0,8); resultPad.Parent=results
local showNotification -- assigned in the notification section below
local doorsSearchInfo={
 {"RushMoving","Rush","Entity 'Rush' has spawned.","Find a hiding spot."},
 {"AmbushMoving","Ambush","Entity 'Ambush' has spawned.","Find a hiding spot."},
 {"Eyes","Eyes","Entity 'Eyes' has spawned.","Avoid looking at it."},
 {"Lookman","Eyes","Entity 'Eyes' has spawned.","Avoid looking at it."},
 {"BackdoorLookman","Lookman","Entity 'Lookman' has spawned.","Avoid looking at its eyes."},
 {"BackdoorRush","Blitz","Entity 'Blitz' has spawned.","Find a hiding spot."},
 {"StemsEntity","Balls","Balls","Balls."},
 {"Weaveling","Weaveling","Weaveling has spawned","Try to grab it."},
 {"Creak-HALLOWEEN26","CreakHalloween","Sir Abraham Creakstopher II spawned","He scary."},
 {"TV_Stand","Noise_TV","Noise TV spawned.","Don't get near it."},
 {"Portrait","Portrait","Portrait has spawned.","Use the in-game clues."},
 {"NoiseModel","Noise","Entity 'Noise' has spawned.","Don't let it touch you."},
 {"Creak","Creak","Entity 'Creak' has spawned.","Don't touch him."},
 {"DronesStampede","DronesStampede","Entity 'Drones Stampede' has spawned.","Find a hiding spot."},
 {"TellerRig","Teller","Entity 'Teller' has spawned.","Don't worry, he's only annoying."},
 {"Scribbles","Scribbles","Entity 'Scribbles' has spawned.","Find a hiding spot."},
 {"BashMoving","Bash","Entity 'Bash' has spawned.","Find a hiding spot."},
 {"Groundskeeper","Groundskeeper","Entity 'Groundskeeper' has spawned.","Avoid stepping on the grass."},
 {"A60","A-60","Entity 'A-60' has spawned.","Find a hiding spot."},
 {"A120","A-120","Entity 'A-120' has spawned.","Find a hiding spot."},
 {"GloombatSwarm","Gloombat Swarm","Entity 'Gloombat Swarm' has spawned.","Keep all light sources turned off."},
 {"MonumentEntity","Monument","Entity 'Monument' has spawned.","It can't move while you are looking at it."},
 {"JeffTheKiller","Jeff the Killer","Entity 'Jeff the Killer' has spawned.","Avoid touching him."},
 {"FrozenAmbush","Frozen Ambush","Entity 'Frozen Ambush' has spawned.","Find a hiding spot."},
 {"SallyMoving","Sally","Entity 'Sally' has spawned.","Find her horse and rope it."},
}
local function refreshResults()
 searchHint.Text="Searching: "..selectedGame..(selectedGame=="Natural Disaster Survival" and " • disasters" or " • entities")
 for _,x in ipairs(results:GetChildren()) do if x:IsA("TextButton") or x:IsA("TextLabel") then x:Destroy() end end
 local query=string.lower(searchBox.Text); local count=0
 if selectedGame=="DOORS" then
  for _,entry in ipairs(doorsSearchInfo) do
   local searchable=string.lower(table.concat(entry," "))
   if query=="" or string.find(searchable,query,1,true) then
    count+=1
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,-6,0,54); b.BackgroundColor3=currentTheme.dark; b.BorderSizePixel=0; b.Text=entry[2].."  •  "..entry[1].."\n"..entry[3].."  |  "..entry[4]; b.TextWrapped=true; b.TextXAlignment=Enum.TextXAlignment.Left; b.TextYAlignment=Enum.TextYAlignment.Center; b.Font=Enum.Font.Gotham; b.TextSize=11; b.TextColor3=currentTheme.text; b.Parent=results; b:SetAttribute("ThemeCard",true); corner(b,7)
    b.MouseButton1Click:Connect(function() if showNotification then showNotification(entry[3].."\n"..entry[4]) end end)
   end
  end
 else
  for _,item in ipairs(gameData[selectedGame]) do if query=="" or string.find(string.lower(item),query,1,true) then local l=label(results,"•  "..item,13); l.Size=UDim2.new(1,-8,0,26); count+=1 end end
 end
 if count==0 then local l=label(results,"No matching results.",13); l.Size=UDim2.new(1,-8,0,28) end
end
searchBox:GetPropertyChangedSignal("Text"):Connect(refreshResults)

-- Morphs (local appearance presets)
local mp=pageFrames.Morphs; label(mp,"Local morph presets",18); label(mp,"Cosmetic-only recolors applied to your own character.",12)
local originalColors={}
local function recolor(color)
 local c=player.Character; if not c then return end
 for _,part in ipairs(c:GetDescendants()) do if part:IsA("BasePart") and part.Name~="HumanoidRootPart" then if originalColors[part]==nil then originalColors[part]=part.Color end; part.Color=color end end
end
local morphs={Cat=Color3.fromRGB(40,40,48),Golden=Color3.fromRGB(245,190,55),Void=Color3.fromRGB(12,12,18),Glitch=Color3.fromRGB(30,220,190),Pink=Color3.fromRGB(245,120,190),Frost=Color3.fromRGB(155,220,255)}
for name,color in pairs(morphs) do button(mp,"Apply "..name,function() recolor(color); status(mp,"Applied local "..name.." color preset.") end) end
button(mp,"Restore original colors",function() for part,color in pairs(originalColors) do if part and part.Parent then part.Color=color end end; originalColors={}; status(mp,"Original colors restored.") end)
local applyMovementSpeed
player.CharacterAdded:Connect(function() originalColors={}; task.wait(0.25); if applyMovementSpeed then applyMovementSpeed() end end)

-- Local movement tools
local ap=pageFrames.Admin; label(ap,"Local testing controls",18); label(ap,"For testing your own Roblox experience in Studio.",12)
local speed=16
local speedText=status(ap,"WalkSpeed: 16")
local speedBoostAmount=0
local speedBoostEnabled=false
applyMovementSpeed = function()
 local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
 if h then h.WalkSpeed=speed+(speedBoostEnabled and speedBoostAmount or 0) end
 speedText.Text="WalkSpeed: "..tostring(speed)..(speedBoostEnabled and ("  (+"..tostring(speedBoostAmount)..")") or "")
end
local function setSpeed(v) speed=math.clamp(math.floor(v+0.5),8,80); applyMovementSpeed() end
local boostCard=card(ap,112)
local boostTitle=label(boostCard,"Speed Boost",14); boostTitle.Position=UDim2.fromOffset(12,7)
local boostHint=label(boostCard,"Adds a configurable amount to your own character's base WalkSpeed.",10); boostHint.Position=UDim2.fromOffset(12,30); boostHint.Size=UDim2.new(1,-24,0,26)
local boostInput=Instance.new("TextBox"); boostInput.Name="SpeedBoostAmount"; boostInput.Size=UDim2.fromOffset(76,30); boostInput.Position=UDim2.fromOffset(12,68); boostInput.BackgroundColor3=currentTheme.panel; boostInput.BorderSizePixel=0; boostInput.Text="0"; boostInput.PlaceholderText="0-100"; boostInput.ClearTextOnFocus=false; boostInput.Font=Enum.Font.Gotham; boostInput.TextSize=12; boostInput.TextColor3=currentTheme.text; boostInput.Parent=boostCard; boostInput:SetAttribute("ThemeCard",true); corner(boostInput,7)
local boostToggle
boostToggle=button(boostCard,"Enable Speed Boost",function()
 speedBoostAmount=math.clamp(tonumber(boostInput.Text) or 0,0,100)
 speedBoostEnabled=not speedBoostEnabled
 applyMovementSpeed()
 boostToggle.Text=speedBoostEnabled and "Disable Speed Boost" or "Enable Speed Boost"
 status(ap,"Speed Boost: "..(speedBoostEnabled and "ON" or "OFF"))
end,.58)
boostToggle.Position=UDim2.new(1,-190,0,66)
boostInput.FocusLost:Connect(function() speedBoostAmount=math.clamp(tonumber(boostInput.Text) or 0,0,100); boostInput.Text=tostring(speedBoostAmount); if speedBoostEnabled then applyMovementSpeed() end end)
local speedRow=row(ap,40); speedRow.Size=UDim2.new(1,-8,0,38); local less=button(speedRow,"−",function() setSpeed(speed-4) end,.22); less.Position=UDim2.fromOffset(0,0); local more=button(speedRow,"+",function() setSpeed(speed+4) end,.22); more.Position=UDim2.new(.78,0,0,0); local speedMid=label(speedRow,"Adjust speed",12); speedMid.Size=UDim2.new(.5,0,1,0); speedMid.Position=UDim2.new(.25,0,0,0); speedMid.TextXAlignment=Enum.TextXAlignment.Center
local noclip=false; local noclipConn=nil; local oldCollisions={}
button(ap,"Toggle Noclip",function()
 noclip=not noclip
 if noclip then
  noclipConn=RunService.Stepped:Connect(function() local c=player.Character; if c then for _,part in ipairs(c:GetDescendants()) do if part:IsA("BasePart") and part.Name~="HumanoidRootPart" then if oldCollisions[part]==nil then oldCollisions[part]=part.CanCollide end; part.CanCollide=false end end end end)
  status(ap,"Noclip: ON")
 else
  if noclipConn then noclipConn:Disconnect(); noclipConn=nil end
  for part,value in pairs(oldCollisions) do if part and part.Parent then part.CanCollide=value end end; oldCollisions={}; status(ap,"Noclip: OFF")
 end
end)
local flying=false; local flyConn=nil; local bv,bg; local flySpeed=55
local keys={W=false,A=false,S=false,D=false,Up=false,Down=false}
local function stopFly()
 flying=false; if flyConn then flyConn:Disconnect(); flyConn=nil end
 if bv then bv:Destroy(); bv=nil end; if bg then bg:Destroy(); bg=nil end
 local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid"); if h then h.PlatformStand=false end
end
local function startFly()
 local c=player.Character; local root=c and c:FindFirstChild("HumanoidRootPart"); local h=c and c:FindFirstChildOfClass("Humanoid"); if not root or not h then return end
 flying=true; h.PlatformStand=true
 bv=Instance.new("BodyVelocity"); bv.MaxForce=Vector3.new(1e6,1e6,1e6); bv.Velocity=Vector3.zero; bv.Parent=root
 bg=Instance.new("BodyGyro"); bg.MaxTorque=Vector3.new(1e6,1e6,1e6); bg.P=1e4; bg.CFrame=root.CFrame; bg.Parent=root
 flyConn=RunService.RenderStepped:Connect(function()
  if not flying or not root.Parent then stopFly(); return end
  local cam=workspace.CurrentCamera; local dir=Vector3.zero
  if keys.W then dir+=cam.CFrame.LookVector end; if keys.S then dir-=cam.CFrame.LookVector end; if keys.D then dir+=cam.CFrame.RightVector end; if keys.A then dir-=cam.CFrame.RightVector end
  if keys.Up then dir+=Vector3.yAxis end; if keys.Down then dir-=Vector3.yAxis end
  bv.Velocity=(dir.Magnitude>0 and dir.Unit*flySpeed or Vector3.zero); bg.CFrame=cam.CFrame
 end)
end
button(ap,"Toggle local Fly (WASD + Space/Ctrl)",function() if flying then stopFly(); status(ap,"Fly: OFF") else startFly(); status(ap,"Fly: ON • WASD to move, Space/Ctrl vertical") end end)
button(ap,"Reset movement",function() stopFly(); speedBoostEnabled=false; speedBoostAmount=0; boostInput.Text="0"; boostToggle.Text="Enable Speed Boost"; setSpeed(16); if noclip then noclip=false; if noclipConn then noclipConn:Disconnect() end; for part,v in pairs(oldCollisions) do if part and part.Parent then part.CanCollide=v end end; oldCollisions={} end; status(ap,"Movement reset.") end)
-- On-screen flight controls for touch devices
local flyPad=Instance.new("Frame"); flyPad.Name="TouchFlyControls"; flyPad.Size=UDim2.fromOffset(170,150); flyPad.Position=UDim2.new(1,-184,1,-168); flyPad.BackgroundColor3=currentTheme.panel; flyPad.BackgroundTransparency=.12; flyPad.Visible=false; flyPad.Parent=gui; corner(flyPad,12)
local function flyTouchButton(text,key,x,y)
 local b=Instance.new("TextButton"); b.Size=UDim2.fromOffset(48,42); b.Position=UDim2.fromOffset(x,y); b.BackgroundColor3=currentTheme.main; b.Text=text; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold; b.TextSize=16; b.Parent=flyPad; corner(b,8)
 b.InputBegan:Connect(function(input) if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then keys[key]=true end end)
 b.InputEnded:Connect(function(input) if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then keys[key]=false end end)
end
flyTouchButton("↑","W",60,6); flyTouchButton("←","A",8,54); flyTouchButton("↓","S",60,54); flyTouchButton("→","D",112,54); flyTouchButton("+","Up",8,102); flyTouchButton("−","Down",112,102)
local oldStartFly=startFly
startFly=function() oldStartFly(); flyPad.Visible=flying and UserInputService.TouchEnabled end
local oldStopFly=stopFly
stopFly=function() oldStopFly(); flyPad.Visible=false; for k in pairs(keys) do keys[k]=false end end

UserInputService.InputBegan:Connect(function(input,processed)
 if processed then return end
 if input.KeyCode==Enum.KeyCode.W then keys.W=true elseif input.KeyCode==Enum.KeyCode.A then keys.A=true elseif input.KeyCode==Enum.KeyCode.S then keys.S=true elseif input.KeyCode==Enum.KeyCode.D then keys.D=true elseif input.KeyCode==Enum.KeyCode.Space then keys.Up=true elseif input.KeyCode==Enum.KeyCode.LeftControl then keys.Down=true end
end)
UserInputService.InputEnded:Connect(function(input)
 if input.KeyCode==Enum.KeyCode.W then keys.W=false elseif input.KeyCode==Enum.KeyCode.A then keys.A=false elseif input.KeyCode==Enum.KeyCode.S then keys.S=false elseif input.KeyCode==Enum.KeyCode.D then keys.D=false elseif input.KeyCode==Enum.KeyCode.Space then keys.Up=false elseif input.KeyCode==Enum.KeyCode.LeftControl then keys.Down=false end
end)

-- Speedrun timer
local tp=pageFrames.Speedrun; label(tp,"Speedrun timer",18); label(tp,"Start, stop, resume, reset and record splits.",12)
local timeLabel=label(tp,"00:00.000",30); timeLabel.TextXAlignment=Enum.TextXAlignment.Center; timeLabel.Size=UDim2.new(1,-8,0,58)
local running=false; local startedAt=0; local elapsed=0; local splits={}; local timerConn
local function fmt(t) local ms=math.floor((t%1)*1000); local sec=math.floor(t)%60; local min=math.floor(t/60); return string.format("%02d:%02d.%03d",min,sec,ms) end
local function renderTime() timeLabel.Text=fmt(elapsed+(running and (os.clock()-startedAt) or 0)) end
local controls=card(tp,84); local startBtn=button(controls,"Start / Resume",function() if not running then running=true; startedAt=os.clock(); if not timerConn then timerConn=RunService.RenderStepped:Connect(renderTime) end end end,.48); startBtn.Position=UDim2.fromOffset(7,8)
local stopBtn=button(controls,"Stop",function() if running then elapsed+=os.clock()-startedAt; running=false; renderTime() end end,.48); stopBtn.Position=UDim2.new(.5,0,0,8)
local splitBtn=button(controls,"Split",function() if running then local t=elapsed+os.clock()-startedAt; table.insert(splits,t); status(tp,"Split "..#splits..": "..fmt(t)) end end,.48); splitBtn.Position=UDim2.fromOffset(7,46)
local resetBtn=button(controls,"Reset",function() running=false; elapsed=0; startedAt=0; splits={}; renderTime(); status(tp,"Timer reset.") end,.48); resetBtn.Position=UDim2.new(.5,0,0,46)
local splitList=card(tp,150); local splitTitle=label(splitList,"Splits",13); splitTitle.Position=UDim2.fromOffset(10,6); local splitText=label(splitList,"No splits yet.",12); splitText.Position=UDim2.fromOffset(10,32); splitText.Size=UDim2.new(1,-20,1,-38); splitText.TextYAlignment=Enum.TextYAlignment.Top
local function updateSplits() local lines={}; for i,t in ipairs(splits) do table.insert(lines,"#"..i.."   "..fmt(t)) end; splitText.Text=#lines>0 and table.concat(lines,"\n") or "No splits yet." end
splitBtn.MouseButton1Click:Connect(updateSplits); resetBtn.MouseButton1Click:Connect(updateSplits)

-- Themes
local thp=pageFrames.Themes; label(thp,"Choose your color theme",18); label(thp,"12 palettes • changes apply instantly",12)
local themeCard=card(thp,360); local themeGrid=Instance.new("UIGridLayout"); themeGrid.CellSize=UDim2.new(0,135,0,42); themeGrid.CellPadding=UDim2.fromOffset(8,8); themeGrid.Parent=themeCard; local tpad=Instance.new("UIPadding"); tpad.PaddingTop=UDim.new(0,12); tpad.PaddingLeft=UDim.new(0,12); tpad.Parent=themeCard
for name,palette in pairs(themes) do local b=Instance.new("TextButton"); b.Size=UDim2.fromOffset(135,42); b.BackgroundColor3=palette.main; b.Text=name; b.Font=Enum.Font.GothamBold; b.TextSize=13; b.TextColor3=Color3.new(1,1,1); b.Parent=themeCard; corner(b,9); b.MouseButton1Click:Connect(function() currentTheme=palette; applyTheme() end) end

-- idk tab: safe DOORS reference tools, notifications, and own-test-object visuals
local idkp=pageFrames.idk
label(idkp,"idk • DOORS extras",18)
label(idkp,"Reference tools inspired by the old hub, rebuilt for your own Studio experience.",12)

-- Notification settings and animated test popup
local notifyCard=card(idkp,158)
local notifyHead=label(notifyCard,"Notification center",15); notifyHead.Position=UDim2.fromOffset(12,8)
local notifyDesc=label(notifyCard,"Preview animated alerts and set how long they stay visible.",11); notifyDesc.Position=UDim2.fromOffset(12,34); notifyDesc.Size=UDim2.new(1,-24,0,30)
local durationBox=Instance.new("TextBox"); durationBox.Name="NotificationDuration"; durationBox.Size=UDim2.fromOffset(72,32); durationBox.Position=UDim2.fromOffset(12,76); durationBox.BackgroundColor3=currentTheme.panel; durationBox.BorderSizePixel=0; durationBox.Text="4"; durationBox.PlaceholderText="Seconds"; durationBox.ClearTextOnFocus=false; durationBox.Font=Enum.Font.Gotham; durationBox.TextSize=13; durationBox.TextColor3=currentTheme.text; durationBox.Parent=notifyCard; durationBox:SetAttribute("ThemeCard",true); corner(durationBox,8)
local durationHint=label(notifyCard,"seconds",11); durationHint.Position=UDim2.fromOffset(92,78); durationHint.Size=UDim2.fromOffset(60,28)
local notifyTest=button(notifyCard,"Test notification",function() end,.48); notifyTest.Position=UDim2.new(1,-160,0,74)
local popup=Instance.new("Frame"); popup.Name="LolcatNotification"; popup.AnchorPoint=Vector2.new(1,0); popup.Position=UDim2.new(1,340,0,18); popup.Size=UDim2.fromOffset(300,76); popup.BackgroundColor3=currentTheme.panel; popup.BorderSizePixel=0; popup.Visible=false; popup.Parent=gui; corner(popup,12); local popupStroke=stroke(popup,currentTheme.main,.1)
local popupTitle=Instance.new("TextLabel"); popupTitle.BackgroundTransparency=1; popupTitle.Position=UDim2.fromOffset(14,8); popupTitle.Size=UDim2.new(1,-28,0,22); popupTitle.Font=Enum.Font.GothamBold; popupTitle.Text="LOLCAT HUB"; popupTitle.TextSize=14; popupTitle.TextXAlignment=Enum.TextXAlignment.Left; popupTitle.TextColor3=currentTheme.text; popupTitle.Parent=popup
local popupBody=Instance.new("TextLabel"); popupBody.BackgroundTransparency=1; popupBody.Position=UDim2.fromOffset(14,32); popupBody.Size=UDim2.new(1,-28,0,34); popupBody.Font=Enum.Font.Gotham; popupBody.Text="Notification preview"; popupBody.TextSize=12; popupBody.TextWrapped=true; popupBody.TextXAlignment=Enum.TextXAlignment.Left; popupBody.TextYAlignment=Enum.TextYAlignment.Top; popupBody.TextColor3=currentTheme.text; popupBody.Parent=popup
local popupToken=0
showNotification = function(message)
 popupToken+=1; local thisToken=popupToken
 popup.BackgroundColor3=currentTheme.panel; popupStroke.Color=currentTheme.main; popupTitle.TextColor3=currentTheme.text; popupBody.TextColor3=currentTheme.text; popupBody.Text=tostring(message)
 popup.Visible=true; popup.Position=UDim2.new(1,320,0,18)
 tween(popup,TweenInfo.new(.28,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(1,-18,0,18)})
 local seconds=tonumber(durationBox.Text) or 4; seconds=math.clamp(seconds,1,12)
 task.delay(seconds,function()
  if popupToken==thisToken and popup.Parent then
   local t=tween(popup,TweenInfo.new(.2,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(1,320,0,18)})
   t.Completed:Connect(function() if popupToken==thisToken then popup.Visible=false end end)
  end
 end)
end
notifyTest.MouseButton1Click:Connect(function() showNotification("Your notification preview is working!") end)

-- Searchable entity encyclopedia (descriptions are informational, not game controls)
local entityData={
 {"Rush","DOORS entity","A fast-moving entity. Players listen for its warning cue and find a hiding place.","Entity 'Rush' has spawned.","Find a hiding spot."},
 {"Ambush","DOORS entity","A returning entity that can pass through an area more than once.","Entity 'Ambush' has spawned.","Find a hiding spot."},
 {"Eyes","DOORS entity","An entity that players avoid looking directly toward.","Entity 'Eyes' has spawned.","Avoid looking at it."},
 {"Screech","DOORS entity","An entity associated with a quiet audio cue in dark rooms.","Entity 'Screech' has spawned.","Look around when you hear its cue."},
 {"Seek","DOORS entity","A story encounter associated with chase sequences.","Seek encounter.","Keep moving through the chase."},
 {"Figure","DOORS entity","A creature encountered in special library and hotel sections.","Figure is nearby.","Move carefully and listen."},
 {"Halt","DOORS entity","An entity associated with a corridor encounter and directional prompts.","Entity 'Halt' has spawned.","Follow the on-screen directions."},
 {"Dupe","DOORS entity","An entity that uses misleading room numbering.","Possible Dupe room.","Check the room number before entering."},
 {"Jack","DOORS entity","A rare surprise entity that may appear in certain rooms or closets.","Jack appeared.","Stay alert."},
 {"Guiding Light","DOORS guide","A helpful light that provides clues during parts of the experience.","Guiding Light.","Look for its hints."},
 {"Weaveling","DOORS entity","A special entity listed in the referenced hub.","Weaveling has spawned","Try to grab it."},
 {"Creak-HALLOWEEN26","DOORS entity","A seasonal Creak variant listed in the referenced hub.","Sir Abraham Creakstopher II spawned","He scary."},
 {"TV_Stand","DOORS object","A TV stand associated with Noise in the referenced hub.","Noise TV spawned.","Don't get near it."},
 {"Portrait","DOORS entity","A portrait-related entity entry from the referenced hub.","Portrait has spawned.","Use the in-game clues."},
 {"StemsEntity","DOORS entity • alias: Balls","Internal name StemsEntity; searchable display alias Balls.","Balls","Balls."},
 {"NoiseModel","DOORS entity","An entity entry from the referenced hub.","Entity 'Noise' has spawned.","Don't let it touch you."},
 {"Creak","DOORS entity","An entity entry from the referenced hub.","Entity 'Creak' has spawned.","Don't touch him."},
 {"DronesStampede","DOORS entity","A stampede event/entity entry from the referenced hub.","Entity 'Drones Stampede' has spawned.","Find a hiding spot."},
 {"TellerRig","DOORS entity • alias: Teller","A Teller entity rig.","Entity 'Teller' has spawned.","He's only annoying."},
 {"Scribbles","DOORS entity","An entity entry from the referenced hub.","Entity 'Scribbles' has spawned.","Find a hiding spot."},
 {"BashMoving","DOORS entity • alias: Bash","A moving Bash entity rig.","Entity 'Bash' has spawned.","Find a hiding spot."},
 {"BackdoorRush","DOORS entity • alias: Blitz","A Backdoor Rush variant.","Entity 'Blitz' has spawned.","Find a hiding spot."},
 {"BackdoorLookman","DOORS entity • alias: Lookman","A Backdoor Lookman variant.","Entity 'Lookman' has spawned.","Avoid looking at its eyes."},
 {"Groundskeeper","DOORS entity","An entity associated with the grass area.","Entity 'Groundskeeper' has spawned.","Avoid stepping on the grass."},
 {"A60","DOORS entity","An entity listed in the referenced hub.","Entity 'A-60' has spawned.","Find a hiding spot."},
 {"A120","DOORS entity","An entity listed in the referenced hub.","Entity 'A-120' has spawned.","Find a hiding spot."},
 {"GloombatSwarm","DOORS entity • alias: Gloombat Swarm","A swarm entity entry.","Entity 'Gloombat Swarm' has spawned.","Keep all light sources turned off."},
 {"GlitchRush","DOORS entity","A glitched Rush variant.","Entity 'RNIUSHCG==' has spawned.","Find a hiding spot."},
 {"GlitchAmbush","DOORS entity","A glitched Ambush variant.","Entity 'AR0xMBUSH' has spawned.","Find a hiding spot."},
 {"MonumentEntity","DOORS entity • alias: Monument","A statue-like entity entry.","Entity 'Monument' has spawned.","It can't move while you are looking at it."},
 {"JeffTheKiller","DOORS entity • alias: Jeff the Killer","A special entity entry.","Entity 'Jeff the Killer' has spawned.","Avoid touching him."},
 {"CustomEntity","DOORS entity • alias: Custom Entity","A custom entity entry.","Entity 'Custom Entity' has spawned.","Find a hiding spot."},
 {"FrozenAmbush","DOORS entity","A frozen Ambush variant.","Entity 'Frozen Ambush' has spawned.","Find a hiding spot."},
 {"SallyMoving","DOORS entity • alias: Sally","A Sally entity entry.","Entity 'Sally' has spawned.","Find her horse and rope it."},
}
local entityCard=card(idkp,350); local entityTitle=label(entityCard,"Entity encyclopedia",15); entityTitle.Position=UDim2.fromOffset(12,8)
local entitySearch=Instance.new("TextBox"); entitySearch.Size=UDim2.new(1,-24,0,34); entitySearch.Position=UDim2.fromOffset(12,38); entitySearch.BackgroundColor3=currentTheme.panel; entitySearch.BorderSizePixel=0; entitySearch.Text=""; entitySearch.PlaceholderText="Search DOORS entities..."; entitySearch.ClearTextOnFocus=false; entitySearch.Font=Enum.Font.Gotham; entitySearch.TextSize=12; entitySearch.TextColor3=currentTheme.text; entitySearch.Parent=entityCard; entitySearch:SetAttribute("ThemeCard",true); corner(entitySearch,8)
local entityList=Instance.new("ScrollingFrame"); entityList.Position=UDim2.fromOffset(12,80); entityList.Size=UDim2.new(1,-24,0,96); entityList.BackgroundColor3=currentTheme.panel; entityList.BorderSizePixel=0; entityList.ScrollBarThickness=3; entityList.AutomaticCanvasSize=Enum.AutomaticSize.Y; entityList.CanvasSize=UDim2.new(); entityList.Parent=entityCard; entityList:SetAttribute("ThemeCard",true); corner(entityList,8)
local entityLayout=Instance.new("UIListLayout"); entityLayout.Padding=UDim.new(0,4); entityLayout.Parent=entityList
local entityInfo=label(entityCard,"Select an entity to read its description and notification text.",10); entityInfo.Position=UDim2.fromOffset(12,184); entityInfo.Size=UDim2.new(1,-24,0,112); entityInfo.TextYAlignment=Enum.TextYAlignment.Top
local selectedEntity=nil
local previewEntityNotify=button(entityCard,"Preview selected notification",function() if selectedEntity then showNotification(selectedEntity[4].."\n"..selectedEntity[5]) end end,.62)
previewEntityNotify.Position=UDim2.fromOffset(12,310)
local function refreshEntities()
 for _,child in ipairs(entityList:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
 local q=string.lower(entitySearch.Text); local count=0
 for _,entry in ipairs(entityData) do
  local searchable=string.lower(table.concat(entry," "))
  if q=="" or string.find(searchable,q,1,true) then
   count+=1; local b=Instance.new("TextButton"); b.Size=UDim2.new(1,-6,0,28); b.BackgroundColor3=currentTheme.card; b.BorderSizePixel=0; b.Text="  "..entry[1].."  •  "..entry[2]; b.TextXAlignment=Enum.TextXAlignment.Left; b.Font=Enum.Font.GothamSemibold; b.TextSize=11; b.TextColor3=currentTheme.text; b.Parent=entityList; b:SetAttribute("ThemeCard",true); corner(b,6)
   b.MouseButton1Click:Connect(function() selectedEntity=entry; entityInfo.Text=entry[1].."  |  "..entry[2].."\n"..entry[3].."\n\nNotification title: "..entry[4].."\nNotification text: "..entry[5] end)
  end
 end
 if count==0 then local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Size=UDim2.new(1,-8,0,26); l.Text="No matching entity."; l.Font=Enum.Font.Gotham; l.TextSize=11; l.TextColor3=currentTheme.text; l.Parent=entityList end
end
entitySearch:GetPropertyChangedSignal("Text"):Connect(refreshEntities)

-- Searchable item catalog
local itemData={
 {"Flashlight","Light source","A handheld light used to illuminate dark areas."},
 {"Lighter","Light source","A small portable light with a limited supply."},
 {"Lockpick","Utility","A tool used to unlock certain doors without a key."},
 {"Skeleton Key","Key","A special key used for particular locked areas."},
 {"Crucifix","Special item","A rare defensive story item in DOORS."},
 {"Vitamins","Consumable","A temporary movement-related item."},
 {"Bandage","Recovery","An item that restores some health in supported encounters."},
 {"Shears","Utility","A tool used for certain obstacles in supported areas."},
 {"Candle","Light source","A portable light item with special interactions."},
 {"Shakelight","Light source","A rechargeable light source."},
}
local itemCard=card(idkp,280); local itemTitle=label(itemCard,"Item catalog",15); itemTitle.Position=UDim2.fromOffset(12,8)
local itemSearch=Instance.new("TextBox"); itemSearch.Size=UDim2.new(1,-24,0,34); itemSearch.Position=UDim2.fromOffset(12,38); itemSearch.BackgroundColor3=currentTheme.panel; itemSearch.BorderSizePixel=0; itemSearch.Text=""; itemSearch.PlaceholderText="Search DOORS items..."; itemSearch.ClearTextOnFocus=false; itemSearch.Font=Enum.Font.Gotham; itemSearch.TextSize=12; itemSearch.TextColor3=currentTheme.text; itemSearch.Parent=itemCard; itemSearch:SetAttribute("ThemeCard",true); corner(itemSearch,8)
local itemList=Instance.new("ScrollingFrame"); itemList.Position=UDim2.fromOffset(12,80); itemList.Size=UDim2.new(1,-24,0,104); itemList.BackgroundColor3=currentTheme.panel; itemList.BorderSizePixel=0; itemList.ScrollBarThickness=3; itemList.AutomaticCanvasSize=Enum.AutomaticSize.Y; itemList.CanvasSize=UDim2.new(); itemList.Parent=itemCard; itemList:SetAttribute("ThemeCard",true); corner(itemList,8)
local itemLayout=Instance.new("UIListLayout"); itemLayout.Padding=UDim.new(0,4); itemLayout.Parent=itemList
local itemInfo=label(itemCard,"Select an item to read its description.",11); itemInfo.Position=UDim2.fromOffset(12,192); itemInfo.Size=UDim2.new(1,-24,0,72); itemInfo.TextYAlignment=Enum.TextYAlignment.Top
local function refreshItems()
 for _,child in ipairs(itemList:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
 local q=string.lower(itemSearch.Text); local count=0
 for _,entry in ipairs(itemData) do
  if q=="" or string.find(string.lower(entry[1]),q,1,true) then
   count+=1; local b=Instance.new("TextButton"); b.Size=UDim2.new(1,-6,0,27); b.BackgroundColor3=currentTheme.card; b.BorderSizePixel=0; b.Text="  "..entry[1].."  •  "..entry[2]; b.TextXAlignment=Enum.TextXAlignment.Left; b.Font=Enum.Font.GothamSemibold; b.TextSize=11; b.TextColor3=currentTheme.text; b.Parent=itemList; b:SetAttribute("ThemeCard",true); corner(b,6)
   b.MouseButton1Click:Connect(function() itemInfo.Text=entry[1].."  |  "..entry[2].."\n"..entry[3] end)
  end
 end
 if count==0 then local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Size=UDim2.new(1,-8,0,26); l.Text="No matching item."; l.Font=Enum.Font.Gotham; l.TextSize=11; l.TextColor3=currentTheme.text; l.Parent=itemList end
end
itemSearch:GetPropertyChangedSignal("Text"):Connect(refreshItems)

-- Visual test controls: only a named dummy in the developer's own place
local visualCard=card(idkp,142); local visualTitle=label(visualCard,"Test-object visuals",15); visualTitle.Position=UDim2.fromOffset(12,8)
local visualNote=label(visualCard,"Only affects a Workspace model named TrainingDummy. It never highlights players.",11); visualNote.Position=UDim2.fromOffset(12,34); visualNote.Size=UDim2.new(1,-24,0,34)
local visualColors={Color3.fromRGB(139,92,246),Color3.fromRGB(244,93,168),Color3.fromRGB(42,190,220),Color3.fromRGB(62,190,115),Color3.fromRGB(249,140,54)}
local visualIndex=1; local dummyHighlight=nil
local visualStatus=status(visualCard,"Highlight color: Purple"); visualStatus.Position=UDim2.fromOffset(12,70)
local function updateDummyHighlight()
 local target=workspace:FindFirstChild("TrainingDummy")
 if not target or not target:IsA("Model") then visualStatus.Text="Add a Model named TrainingDummy to Workspace."; return end
 if not dummyHighlight or not dummyHighlight.Parent then dummyHighlight=Instance.new("Highlight"); dummyHighlight.Name="LolcatIdkDummyHighlight"; dummyHighlight.Adornee=target; dummyHighlight.Parent=target end
 dummyHighlight.FillColor=visualColors[visualIndex]; dummyHighlight.OutlineColor=Color3.new(1,1,1); dummyHighlight.Enabled=true
 visualStatus.Text="Highlight enabled on TrainingDummy."
end
local visualRow=row(visualCard,34); visualRow.Position=UDim2.fromOffset(8,104); visualRow.Size=UDim2.new(1,-16,0,32)
local colorBtn=button(visualRow,"Next highlight color",function() visualIndex=visualIndex%#visualColors+1; updateDummyHighlight(); visualStatus.Text="Highlight color changed." end,.48); colorBtn.Position=UDim2.fromOffset(0,0)
local toggleVisual=button(visualRow,"Toggle highlight",function()
 local target=workspace:FindFirstChild("TrainingDummy")
 if not target or not target:IsA("Model") then visualStatus.Text="Add a Model named TrainingDummy to Workspace."; return end
 if dummyHighlight and dummyHighlight.Parent then dummyHighlight.Enabled=not dummyHighlight.Enabled; visualStatus.Text="Highlight: "..(dummyHighlight.Enabled and "ON" or "OFF") else updateDummyHighlight() end
end,.48); toggleVisual.Position=UDim2.new(.52,0,0,0)

refreshEntities(); refreshItems()

-- Settings
local setp=pageFrames.Settings; label(setp,"Settings",18); label(setp,"Interface and control preferences.",12)
button(setp,"Reopen hub button: show / hide",function() main.Visible=not main.Visible end)
button(setp,"Reset theme to Purple",function() currentTheme=themes.Purple; applyTheme() end)
button(setp,"Toggle FPS counter",function() fpsEnabled=not fpsEnabled; fpsLabel.Visible=fpsEnabled; status(setp,"FPS counter: "..(fpsEnabled and "ON" or "OFF")) end)
button(setp,"Restore default character WalkSpeed",function() setSpeed(16) end)
local note=card(setp,100); local nt=label(note,"Safety note",14); nt.Position=UDim2.fromOffset(12,8); local nb=label(note,"This hub intentionally does not include player fling or player ESP. Use a named training dummy in your own place for visual tests.",12); nb.Position=UDim2.fromOffset(12,34); nb.Size=UDim2.new(1,-24,0,56); nb.TextYAlignment=Enum.TextYAlignment.Top

-- Optional training dummy highlight, never highlights players
button(setp,"Toggle TrainingDummy highlight",function()
 local target=workspace:FindFirstChild("TrainingDummy"); if not target then status(setp,"Add a model named TrainingDummy to Workspace first."); return end
 local h=target:FindFirstChild("LolcatDummyHighlight")
 if h then h:Destroy() else h=Instance.new("Highlight"); h.Name="LolcatDummyHighlight"; h.FillColor=currentTheme.main; h.OutlineColor=Color3.new(1,1,1); h.Parent=target end
end)

-- Dragging: mouse and touch
local dragging=false; local dragStart; local startPos
local function beginDrag(input) dragging=true; dragStart=input.Position; startPos=main.Position end
 top.InputBegan:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then beginDrag(input) end end)
UserInputService.InputChanged:Connect(function(input)
 if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then local d=input.Position-dragStart; main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y) end
end)
UserInputService.InputEnded:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end end)
reopen=Instance.new("TextButton"); reopen.Name="ReopenButton"; reopen.Size=UDim2.fromOffset(54,42); reopen.Position=UDim2.new(0,16,.5,-21); reopen.BackgroundColor3=currentTheme.main; reopen.Text="🐱"; reopen.TextSize=22; reopen.Parent=gui; corner(reopen,12); reopen.Visible=false
local function openHub()
 main.Visible=true; reopen.Visible=false; main.Size=UDim2.fromOffset(700,450); main.BackgroundTransparency=1; main.Position=UDim2.fromScale(.5,.54)
 tween(main,TweenInfo.new(.38,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(760,510),Position=UDim2.fromScale(.5,.5),BackgroundTransparency=0})
end
local function closeHub()
 local t=tween(main,TweenInfo.new(.22,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Size=UDim2.fromOffset(680,420),Position=UDim2.fromScale(.5,.54),BackgroundTransparency=1})
 t.Completed:Connect(function() main.Visible=false; reopen.Visible=true end)
end
close.MouseButton1Click:Connect(closeHub)
minimize.MouseButton1Click:Connect(closeHub)
reopen.MouseButton1Click:Connect(openHub)
reopen:GetPropertyChangedSignal("Visible"):Connect(function() reopen.BackgroundColor3=currentTheme.main end)

applyTheme(); switchPage("Main"); refreshResults(); updateSplits(); openHub()
print("[LOLCAT HUB v1.0 BETA CUT UPDATE] Loaded. FPS overlay, Speed Boost, and expanded DOORS entity search ready.")
