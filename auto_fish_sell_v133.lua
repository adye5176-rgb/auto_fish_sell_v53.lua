task.spawn(function()
local pg=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local function text(o)if o:IsA("TextLabel")or o:IsA("TextButton")then return(o.Text:gsub("<[^>]->",""):match("^%s*(.-)%s*$"))end return""end
local function shown(o)while o and o~=pg do if o:IsA("GuiObject")and not o.Visible then return false end if o:IsA("ScreenGui")and not o.Enabled then return false end o=o.Parent end return true end
local function findKeep()for _,o in ipairs(pg:GetDescendants())do if text(o):find("โชว์",1,true)and shown(o)then local box=o.Parent for _=1,4 do if not box or box==pg then break end for _,k in ipairs(box:GetDescendants())do if text(k)=="เก็บ"and shown(k)then return k end end box=box.Parent end end end end
while task.wait(0.2)do pcall(function()
local k=findKeep()if not k then return end
local btn=k while btn and not btn:IsA("GuiButton")do btn=btn.Parent end
if btn and firesignal then pcall(firesignal,btn.Activated)task.wait(0.3)if findKeep()then pcall(firesignal,btn.MouseButton1Click)task.wait(0.3)end end
k=findKeep()if not k then return end
local t=btn or k local p=t.AbsolutePosition+t.AbsoluteSize/2 local sg=t:FindFirstAncestorOfClass("ScreenGui")
if sg and not sg.IgnoreGuiInset then p=p+game:GetService("GuiService"):GetGuiInset()end
local vim=game:GetService("VirtualInputManager")vim:SendMouseButtonEvent(p.X,p.Y,0,true,game,0)task.wait(0.05)vim:SendMouseButtonEvent(p.X,p.Y,0,false,game,0)task.wait(0.5)
end)end
end)
pcall(function()local vu=game:GetService("VirtualUser")game:GetService("Players").LocalPlayer.Idled:Connect(function()pcall(function()vu:CaptureController()vu:ClickButton2(Vector2.new())end)end)end)
local eP=game:GetService("Players")local fM=game:GetService("UserInputService")local cy=game:GetService("GuiService")local aO=eP.LocalPlayer
local pg=aO:WaitForChild("PlayerGui")local bu=game:GetService("VirtualInputManager")local bz=game:GetService("PathfindingService")local cM=-1
local dp=75 local dK=60 local em=0.01 local V=0.15 local bH=1 local bO=10 local dw=20 local bV=4 local cY=4.2 local bd=8.5 local aF=8.5 local
dv=0 local dm=0 local dc=-60 local cd=52 local ab=80 local bg=0 local aj=0.15 local cD=0.2 local aR=2.5 local aL=4 local bk="release"local ch=0.10
local bi=45 local cL=1800 local aK=0.97 local aP=0.5 local b={SWAP_WAIT=8,SWAP_RETRY=4,REACH_DIST=15,SPOT_DIST=40,ARRIVE_STUCK=60,BRAKE_DIST=35,TURN_DEADZONE=0.15,DRIVE_TIMEOUT=180,FORWARD_IS_NEG_Z
=true,AVOID=true,RAY_LENGTH=160,RAY_ANGLES={-90,-60,-30,0,30,60,90},AROUND_ANGLES={135,180,-135},RAY_HEIGHT=3,DANGER_DIST=95,CRITICAL_DIST=20
,AVOID_HOLD=0.5,BACKUP_TIME=0.9,REAR_CLEAR=15,SIDE_TIGHT=8,FOLLOW_ROUTE=true,ROUTE_REACH=14,ROUTE_MODE="cframe",ROUTE_SPEED=70,START_SPEED=0,START_TIME=8,END_SPEED=8,SLOW_ZONE=60,DOCK_SPEED=5,DOCK_TURN=30,DOCK_HOLD=90,ROUTE_TURN=4,ROUTE_LOOKAHEAD=30,ROUTE_DEADZONE=0.05,STEER_DAMP=0,STEER_FULL=0.5,STEER_PERIOD=0.3,SHARP_TURN=1.3,ROUTE_TIMEOUT=900,COUNT_MIN_Y
=0.6,REC_STEP=6,RIGHT_FIRST=true,BOARD_TRIES=4,MIN_PRICE=0,SPOT_HOLD=15,HM_DUMP=false,SELL_ROUNDS=8,BASKETS=3,MAX_TRIPS=10,IGNORE_NEAR_TARGET=40,AUTO_SELL=true,REMOTE_SELL=true,SELL_NO_WARP=true,SELL_REMOTE_HERE=true,FULL_CAPS={7,16},BOX_CAP=16,FULL_MIN_SEEN=2,TRIP_COOLDOWN
=20,DRIVE_HOLD=1.5,UNTIE_HOLD=0.3,LIFT_HOLD=0.3,TALK_HOLD=0.1,SELL_HOLD=0.1,BUCKET_SLOT=2,BUCKET_CAP=7,PUT_DOWN_TEXT={"วางลงพื้น","วางลัง","วางตะกร้า"},LIFT_TEXT={"ยกลังปลา","ยกตะกร้าปลา","ยกตะกร้า","ยกลัง"},SNAP=true,FAST_SNAP=true,SELL_SETTLE=0,REMOTE_SPAM=15,FALL_DROP=3,SELL_ALL_TAB
=true,EQUIP_BUCKET=true,STUCK_TELEPORT=6,NOCLIP=true,NOCLIP_EARLY=false,AUTO_FUEL=true,FACE_CAST=true,FACE_AUTO=false,FUEL_AFTER_SELL=true,FUEL_MAX=100,FUEL_MIN=50,ARRIVE_WAIT=3,DOCK_WAIT=5,FUEL_COOLDOWN=60,HOSE_TEXT="หยิบสายน้ำมัน"
,HOSE_HOLD=1.0,REFUEL_TEXT="เติมน้ำมัน",REFUEL_HOLD=0.1,REFUEL_TIMEOUT=600,FUEL_FULL_TOL=0.05,}local c={waypoints={},npcPoint=nil,active=false,abort=false,lastEnd
=-1e9,kind=nil,fuelPoints={},lastFuelEnd=-1e9,noWarp=true}local bQ=game:GetService("HttpService")local bx="AutoFishSell_points.json"local function
eI(v)return{v.X,v.Y,v.Z}end local function eJ(t)return Vector3.new(t[1],t[2],t[3])end local function O()if not writefile then return false end
local ao={order=2,waypoints={},fuelPoints={}}for _,v in ipairs(c.waypoints)do table.insert(ao.waypoints,eI(v))end for _,v in ipairs(c.fuelPoints
)do table.insert(ao.fuelPoints,eI(v))end if c.dock then ao.dock={c.dock:GetComponents()}end if c.fuelDock then ao.fuelDock={c.fuelDock:GetComponents()}end if c.npcPoint then ao.npcPoint=eI(c.npcPoint)end if c.castPos then ao.castPos=eI(c.castPos)ao.castDir=eI(c.castDir)end
if c.camCF then ao.camCF={c.camCF:GetComponents()}ao.camFov=c.camFov ao.camZoom=c.camZoom end if c.standPos then ao.standPos=eI(c.standPos)ao.standLook=eI(c.standLook or Vector3.new(0,0,-1))end return pcall(function()writefile(bx,bQ:JSONEncode(ao))end)end local function ed()local ok,ao=pcall(function()return bQ:JSONDecode(game:HttpGet("https://raw.githubusercontent.com/adye5176-rgb/auto_fish_sell_v53.lua/main/points.json"))end)if not ok or type(ao)~="table"then ok,ao=pcall(function()return bQ:JSONDecode(readfile(bx))end)end if not ok or type(ao)~="table"then return false end c.waypoints={}c.fuelPoints
={}for _,t in ipairs(ao.waypoints or{})do table.insert(c.waypoints,eJ(t))end for _,t in ipairs(ao.fuelPoints or{})do table.insert(c.fuelPoints
,eJ(t))end if ao.order~=2 then local r={}for i=#c.waypoints,1,-1 do table.insert(r,c.waypoints[i])end c.waypoints=r end c.npcPoint=ao.npcPoint
and eJ(ao.npcPoint)or nil c.castPos=ao.castPos and eJ(ao.castPos)or nil c.castDir=ao.castDir and eJ(ao.castDir)or nil if type(ao.camCF)=="table"and#ao.camCF==12 then c.camCF=CFrame.new(table.unpack(ao.camCF))end c.camFov=ao.camFov if type(ao.dock)=="table"and#ao.dock==12 then c.dock=CFrame.new(table.unpack(ao.dock))end c.fuelDock=nil if type(ao.fuelDock)=="table"and#ao.fuelDock==12 then c.fuelDock=CFrame.new(table.unpack(ao.fuelDock))end c.camZoom=ao.camZoom c.standPos=ao.standPos and eJ(ao.standPos)or nil c.standLook=ao.standLook and eJ(ao.standLook)or nil return true end local cZ=ed()local fs=pg:FindFirstChild("NativeAutoFish"
)if fs then fs:Destroy()end local bt=Instance.new("ScreenGui")bt.Name="NativeAutoFish"bt.ResetOnSpawn=false bt.Parent=pg local F=Instance.new(
"Frame")F.Size=UDim2.fromOffset(225,440)F.Position=UDim2.new(0,20,0.2,0)F.BackgroundColor3=Color3.fromRGB(25,25,32)F.BorderSizePixel=0 F.Active
=true F.Parent=bt local function cs(aY,fg)local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,fg)c.Parent=aY end cs(F,10)local cx=Instance
.new("Frame")cx.Size=UDim2.new(1,0,0,32)cx.BackgroundColor3=Color3.fromRGB(45,48,60)cx.BorderSizePixel=0 cx.Active=true cx.Parent=F local aS
=Instance.new("TextLabel")aS.Size=UDim2.new(1,-45,1,0)aS.Position=UDim2.fromOffset(10,0)aS.BackgroundTransparency=1 aS.Text="AUTO FISH + SELL"
aS.TextColor3=Color3.new(1,1,1)aS.TextSize=14 aS.Parent=cx aS.Position=UDim2.fromOffset(100,0)aS.Size=UDim2.new(1,-142,1,0)aS.TextSize=11 aS.TextColor3=Color3.fromRGB(150,220,235)aS.TextTruncate=Enum.TextTruncate.AtEnd local br=Instance.new("TextButton")br.Size=UDim2.fromOffset(32,26)br.Position=UDim2
.new(1,-36,0,3)br.Text="—"br.TextSize=18 br.TextColor3=Color3.new(1,1,1)br.BackgroundColor3=Color3.fromRGB(85,85,100)br.Parent=cx cs(br,6)
c.UI={pages={},tabs={}}
do local U=c.UI local rgb=Color3.fromRGB
local function new(cls,props,parent)local o=Instance.new(cls)for k,v in pairs(props)do o[k]=v end o.Parent=parent return o end
F.Size=UDim2.fromOffset(390,272)F.Position=UDim2.new(0,20,0.1,0)F.BackgroundColor3=rgb(14,36,54)cx.BackgroundColor3=rgb(20,50,70)br.BackgroundColor3=rgb(34,74,94)
new("UIStroke",{Color=rgb(52,104,126),Thickness=1.5},F)
new("TextLabel",{Size=UDim2.fromOffset(92,32),Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,Text="AUTO FISH",TextSize=14,Font=Enum.Font.GothamBold,TextColor3=rgb(255,255,255),TextXAlignment=Enum.TextXAlignment.Left},cx)
local side=new("Frame",{Size=UDim2.fromOffset(86,188),Position=UDim2.fromOffset(6,38),BackgroundTransparency=1},F)
new("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},side)
local function show(name)for n,p in pairs(U.pages)do p.Visible=n==name U.tabs[n].BackgroundColor3=n==name and rgb(22,150,135)or rgb(24,56,76)end end
for i,name in ipairs({"ตกปลา","คัดปลา","ขายปลา","น้ำมัน","อื่นๆ"})do
local tab=new("TextButton",{Size=UDim2.fromOffset(86,34),LayoutOrder=i,Text=name,TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb(255,255,255),BorderSizePixel=0},side)cs(tab,8)U.tabs[name]=tab
local page=new("ScrollingFrame",{Size=UDim2.fromOffset(286,188),Position=UDim2.fromOffset(98,38),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y},F)
new("UIListLayout",{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder},page)U.pages[name]=page
tab.MouseButton1Click:Connect(function()show(name)end)end
show("ตกปลา")
local map={["auto"]={"ตกปลา",1,true},["hand"]={"ตกปลา",2,true},["ข้ามมินิเกม"]={"ตกปลา",3,true},["ตั้งจุดยืน+ทิศโยนเบ็ด"]={"ตกปลา",4},
["คัดปลา"]={"คัดปลา",1,true},["ทิ้งปลาตอนนี้"]={"คัดปลา",6},["จับคำสั่งถัง (ส่ง log)"]={"คัดปลา",7,true},
["ขับเรือไปขายเอง"]={"ขายปลา",1,true},["● อัดทางขาย"]={"ขายปลา",2},["+ จุด"]={"ขายปลา",3},["ล้างจุด"]={"ขายปลา",4},["พ่อค้า"]={"ขายปลา",5},["เซฟกล้องขาย"]={"ขายปลา",6},["● อัดทางเดินบนเรือ"]={"ขายปลา",8},["เดินตามทางที่อัดก่อนขาย"]={"ขายปลา",9,true},["ล้างกล้อง"]={"ขายปลา",7},
["ขับไปเติมน้ำมันเอง"]={"น้ำมัน",1,true},["● อัดทางเติม"]={"น้ำมัน",2},["จอดำ"]={"อื่นๆ",1,true}}
function U.put(btn,key)local m=map[key]or{"อื่นๆ",9}
btn.Size=UDim2.fromOffset(280,33)btn.LayoutOrder=m[2]btn.BorderSizePixel=0 btn.TextSize=13 btn.Font=Enum.Font.GothamBold btn.TextColor3=rgb(255,255,255)btn.Parent=U.pages[m[1]]cs(btn,8)
if not m[3]then btn.BackgroundColor3=rgb(30,72,94)return end
btn.BackgroundTransparency=1 btn.TextTransparency=1
local row=new("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=rgb(24,56,76),BorderSizePixel=0},btn)cs(row,8)
local label=new("TextLabel",{Size=UDim2.new(1,-66,1,0),Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb(255,255,255),TextXAlignment=Enum.TextXAlignment.Left},row)
local track=new("Frame",{Size=UDim2.fromOffset(44,22),Position=UDim2.new(1,-52,0.5,-11),BorderSizePixel=0},row)cs(track,11)
local knob=new("Frame",{Size=UDim2.fromOffset(18,18),BackgroundColor3=rgb(255,255,255),BorderSizePixel=0},track)cs(knob,9)
local function sync()local t=btn.Text local on=t:match("ON%s*$")~=nil label.Text=(t:gsub("%s*:%s*O[NF]F?%s*$",""))track.BackgroundColor3=on and rgb(22,170,148)or rgb(66,88,104)knob.Position=on and UDim2.fromOffset(24,2)or UDim2.fromOffset(2,2)end
btn:GetPropertyChangedSignal("Text"):Connect(sync)sync()end
-- row with [-] value [+]
function U.stepper(order,title,step,prefix,get,set)
local row=new("Frame",{Size=UDim2.fromOffset(280,33),LayoutOrder=order,BackgroundColor3=rgb(24,56,76),BorderSizePixel=0},U.pages["คัดปลา"])cs(row,8)
new("TextLabel",{Size=UDim2.fromOffset(110,33),Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,Text=title,TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb(255,255,255),TextXAlignment=Enum.TextXAlignment.Left},row)
local function btnAt(x,t)local b=new("TextButton",{Size=UDim2.fromOffset(34,27),Position=UDim2.fromOffset(x,3),Text=t,TextSize=18,TextColor3=rgb(255,255,255),BackgroundColor3=rgb(34,82,104),BorderSizePixel=0},row)cs(b,7)return b end
local minus,plus=btnAt(124,"-"),btnAt(240,"+")
local box=new("TextBox",{Size=UDim2.fromOffset(72,27),Position=UDim2.fromOffset(163,3),BackgroundTransparency=1,ClearTextOnFocus=false,TextSize=14,Font=Enum.Font.GothamBold,TextColor3=rgb(255,205,70)},row)
local function show2()local v=get()box.Text=v>0 and(prefix..v)or"ปิด"end
local function change(v)set(math.max(math.floor(v),0))show2()end
minus.MouseButton1Click:Connect(function()change(get()-step)end)plus.MouseButton1Click:Connect(function()change(get()+step)end)
box.FocusLost:Connect(function()change(tonumber((box.Text:gsub("[^%d]","")))or 0)end)show2()end
end
local
bv=Instance.new("TextButton")bv.Size=UDim2.fromOffset(125,34)bv.Position=UDim2.fromOffset(8,40)bv.Text="AUTO FISH : OFF"bv.TextColor3=Color3.new(
1,1,1)bv.TextSize=12 bv.BackgroundColor3=Color3.fromRGB(66,88,104)c.UI.put(bv,"auto")local hb=Instance.new("TextButton")hb.Size=UDim2.fromOffset(79,34)hb.Position=UDim2.fromOffset(138,40)hb.Text="ตกปลาอัตโนมัติ"hb.TextSize=11 hb.TextWrapped=true hb.TextColor3=Color3.new(1,1,1)hb.BackgroundColor3=Color3.fromRGB(45,110,180)c.UI.put(hb,"hand")local a=Instance.new("TextLabel")a.Size=UDim2.new(1,-16
,0,72)a.Position=UDim2.fromOffset(8,362)a.BackgroundTransparency=1 a.TextColor3=Color3.new(1,1,1)a.TextSize=12 a.TextWrapped=true a.Text="รอเริ่มตกปลา"
a.Parent=F a.Size=UDim2.new(1,-12,0,40)a.Position=UDim2.new(0,6,1,-44)a.TextSize=11 a.BackgroundTransparency=0 a.BackgroundColor3=Color3.fromRGB(10,27,42)a.BorderSizePixel=0 cs(a,8) local function aw(as,x,y,w,h,fo)local b=Instance.new("TextButton")b.Size=UDim2.fromOffset(w,h)b.Position=UDim2.fromOffset(x,y)b.Text
=as b.TextSize=13 b.TextColor3=Color3.new(1,1,1)b.BackgroundColor3=fo c.UI.put(b,as)return b end local ff=aw("+ จุด",8,80,66,30,Color3.fromRGB(
45,110,180))local fh=aw("ล้างจุด",80,80,66,30,Color3.fromRGB(110,110,125))local fc=aw("พ่อค้า",152,80,65,30,Color3.fromRGB(120,60,150))local
bL=aw("ขับเรือไปขายเอง",8,116,209,30,Color3.fromRGB(66,88,104))local function al(b,j,on)b.Text=j..": "..(on and"ON"or"OFF")b.BackgroundColor3
=on and Color3.fromRGB(22,150,135)or Color3.fromRGB(66,88,104)end al(bL,"ขับเรือไปขายเอง",false)local
ck=aw("● อัดทางขาย",8,184,100,30,Color3.fromRGB(190,90,30))local ci=aw("● อัดทางเติม",113,184,104,30,Color3.fromRGB(190,90,30))local aX=aw("ขับไปเติมน้ำมันเอง"
,8,150,209,30,Color3.fromRGB(66,88,104))al(aX,"ขับไปเติมน้ำมันเอง",false)
do local sg=Instance.new("ScreenGui")sg.Name="AFS_BlackScreen"sg.ResetOnSpawn=false sg.IgnoreGuiInset=true sg.DisplayOrder=2147483000 sg.Enabled=false sg.Parent=pg
local fr=Instance.new("Frame")fr.Size=UDim2.fromScale(1,1)fr.BackgroundColor3=Color3.new(0,0,0)fr.BorderSizePixel=0 fr.Active=false fr.Parent=sg
bt.DisplayOrder=2147483001
local sgc=game:GetService("StarterGui")local cgt={Enum.CoreGuiType.PlayerList,Enum.CoreGuiType.Chat,Enum.CoreGuiType.Backpack,Enum.CoreGuiType.Health,Enum.CoreGuiType.EmotesMenu}local saved={}
local bbtn=aw("จอดำ",8,290,100,30,Color3.fromRGB(66,88,104))al(bbtn,"จอดำ",false)
local function setBlack(on)sg.Enabled=on al(bbtn,"จอดำ",on)
if on then for i,t in ipairs(cgt)do local ok,v=pcall(function()return sgc:GetCoreGuiEnabled(t)end)saved[i]=ok and v pcall(function()sgc:SetCoreGuiEnabled(t,false)end)end pcall(function()sgc:SetCore("TopbarEnabled",false)end)
else for i,t in ipairs(cgt)do if saved[i]then pcall(function()sgc:SetCoreGuiEnabled(t,true)end)end saved[i]=nil end pcall(function()sgc:SetCore("TopbarEnabled",true)end)end end
bbtn.MouseButton1Click:Connect(function()setBlack(not sg.Enabled)end)
bt.AncestryChanged:Connect(function(_,par)if not par then pcall(setBlack,false)pcall(function()sg:Destroy()end)end end)
end
local G=Instance.new("TextButton")G.Size=UDim2.fromOffset(48,48)G.Position
=F.Position G.Text="FISH"G.TextSize=13 G.TextColor3=Color3.new(1,1,1)G.BackgroundColor3=Color3.fromRGB(22,150,135)G.Visible=false G.Parent=bt
cs(G,24)br.MouseButton1Click:Connect(function()F.Visible=false G.Visible=true end)G.Active=true
do local drag,start,org,moved=nil,nil,nil,false
G.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then drag=i start=i.Position org=G.Position moved=false end end)
fM.InputChanged:Connect(function(i)if drag and(i==drag or(drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement))then local d=i.Position-start if math.abs(d.X)+math.abs(d.Y)>8 then moved=true end if moved then G.Position=UDim2.new(org.X.Scale,org.X.Offset+d.X,org.Y.Scale,org.Y.Offset+d.Y)end end end)
fM.InputEnded:Connect(function(i)if drag and(i==drag or i.UserInputType==Enum.UserInputType.MouseButton1)then drag=nil end end)
G.MouseButton1Click:Connect(function()if moved then moved=false return end F.Visible=true G.Visible=false end)end
local ca=false local cQ,cV,aM cx.InputBegan:Connect(function(ad)if ad.UserInputType
==Enum.UserInputType.MouseButton1 or ad.UserInputType==Enum.UserInputType.Touch then ca=true cV=ad.Position aM=F.Position ad.Changed:Connect(
function()if ad.UserInputState==Enum.UserInputState.End then ca=false end end)end end)cx.InputChanged:Connect(function(ad)if ad.UserInputType
==Enum.UserInputType.MouseMovement or ad.UserInputType==Enum.UserInputType.Touch then cQ=ad end end)fM.InputChanged:Connect(function(ad)if ca
and(ad==cQ or ad.UserInputType==Enum.UserInputType.MouseMovement)then local eH=ad.Position-cV F.Position=UDim2.new(aM.X.Scale,aM.X.Offset+eH
.X,aM.Y.Scale,aM.Y.Offset+eH.Y)end end)c.SK={on=false,busy=false,nx=false,W=1.9,W2=2,F=1}local bI=false local J=false local HM=false local e="IDLE"local d=0 local m=false local Q=0 local ax=0 local I=0 local
H=0 local aI=0 local s={}local u=nil local ag=nil local M=nil local B=0 local function l()ag=nil M=nil B=0 end local function cJ()local E=workspace
.CurrentCamera if E then pcall(function()bu:SendMouseMoveEvent(E.ViewportSize.X*0.97,E.ViewportSize.Y*0.5,game)end)end end local function dX(
x,y)return pcall(function()bu:SendMouseButtonEvent(x,y,0,true,game,0)task.wait(0.05)bu:SendMouseButtonEvent(x,y,0,false,game,0)end)end local
function bh(x,y,ez,done)pcall(function()bu:SendMouseButtonEvent(x,y,0,true,game,0)end)if done then local t0,n=os.clock(),0 while os.clock()-t0<ez and n<2 do task.wait(0.05)if os.clock()-t0>0.3 and done()then n=n+1 else n=0 end end else task.wait(ez)end pcall(function()bu:SendMouseButtonEvent(x,y,0,
false,game,0)end)cJ()end local function fp()if bI then return end local E=workspace.CurrentCamera if not E then return end pcall(function()bu
:SendMouseButtonEvent(E.ViewportSize.X*aK,E.ViewportSize.Y*aP,0,true,game,0)end)bI=true end local function n()if not bI then return end local
E=workspace.CurrentCamera if E then pcall(function()bu:SendMouseButtonEvent(E.ViewportSize.X*aK,E.ViewportSize.Y*aP,0,false,game,0)end)end bI
=false end local function by()local ns=pg:FindFirstChild("NS_UI")local fe=ns and ns:FindFirstChild("Root")return fe and fe:FindFirstChild("CentreBar"
)end local function dC()local aA=by()return aA and aA:FindFirstChild("Track")end local function dH()local aA=by()local an=aA and aA:FindFirstChild(
"Label")local j=an and an:FindFirstChild("Text")if not j then return nil end return tonumber(j.Text:match("แรงปลา%s*~%s*([%d%.]+)%s*กก"))end
local function bR()local aA=by()local an=aA and aA:FindFirstChild("Label")local j=an and an:FindFirstChild("Text")return j and j.Visible and
j.Text:find("ปลากินเบ็ดแล้ว")end local function cn()local aH=dC()local bX=aH and aH:FindFirstChild("Fish")local bT=aH and aH:FindFirstChild(
"Zone")return bX and bT and bX.Visible and bT.Visible end local function eC()local bC=pg:FindFirstChild("Hotbar",true)if bC then return bC:FindFirstChild(
"Slot1")end return pg:FindFirstChild("Slot1",true)end local function dg(t)if not t then local ch=aO.Character t=ch and ch:FindFirstChildOfClass("Tool")end if not t or t:GetAttribute("FishBucketItem")then return false end local n=t.Name:lower()return not(n:find("bucket")or n:find("ถัง")or n:find("nozzle"))end local function cb()local ch=aO.Character local hum=ch and ch:FindFirstChildOfClass("Humanoid")if hum then local held=ch:FindFirstChildOfClass("Tool")if held then local wasRod=dg(held)hum:UnequipTools()if wasRod then return true end task.wait(0.2)end end local bo=eC()if not bo or not bo.Visible then return false end local
v=bo.AbsolutePosition local du=bo.AbsoluteSize return dX(v.X+du.X/2+dp-du.X*1.1,v.Y+du.Y/2+dK)end local function cC()local E=workspace.CurrentCamera if
not E then return false end return dX(E.ViewportSize.X*aK,E.ViewportSize.Y*aP)end local function k(aY)if aY:IsDescendantOf(bt)then return false end local h=aY while h and h~=pg do if h
:IsA("GuiObject")and not h.Visible then return false end if h:IsA("ScreenGui")and not h.Enabled then return false end h=h.Parent end return true
end local function ai(aY)local el=cy:GetGuiInset()return aY.AbsolutePosition.X+aY.AbsoluteSize.X/2+ab,aY.AbsolutePosition.Y+aY.AbsoluteSize.
Y/2+el.Y+bg end local function q(as,aV)if type(as)=="table"then for _,x in ipairs(as)do local r=q(x,aV)if r then return r end end return nil end for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)then if aV
then if v.Text==as then return v end elseif v.Text:find(as,1,true)then return v end end end return nil end local function aE()return q("ปล่อย"
,true)~=nil end local function cX(bS)local h=bS.Parent for _=1,3 do if not h or h==pg then break end for _,v in ipairs(h:GetDescendants())do
if v~=bS and v:IsA("TextLabel")and k(v)then local er=v.Text:match("^%s*([%d,]+)%s*$")if er then local n=tonumber((er:gsub(",","")))if n and n
>0 then return n end end end end h=h.Parent end return nil end local function dV()for _,v in ipairs(pg:GetDescendants())do if v:IsA("TextLabel"
)and k(v)then local w=v.Text:match("^%s*([%d%.]+)%s*กก%.?%s*$")if w then return tonumber(w),cX(v)end end end return nil,nil end local function
bE()local eS="(%d+)%s*/%s*"..bV.."%f[%D]"for _,v in ipairs(pg:GetDescendants())do if v:IsA("TextLabel")and k(v)then local cj=v.Text:gsub("<[^>]+>"
,"")local n=cj:match(eS)if n then return tonumber(n)end end end for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)and(v.Text:gsub("<[^>]+>","")):match("^%s*/%s*"..bV.."%s*$")then local h=v.Parent for _=1,2 do if not h or h==pg then break end for _,s2 in ipairs(h:GetDescendants())do if s2~=v and(s2:IsA("TextLabel")or s2:IsA("TextButton"))and k(s2)then local n=(s2.Text:gsub("<[^>]+>","")):match("^%s*(%d+)%s*$")if n then return tonumber(n)end end end h=h.Parent end end end return nil end c.CK=c.CK or{} c.CK.vis=function(v)if not v or not v.Parent or not k(v)then return false end
local p,s=v.AbsolutePosition,v.AbsoluteSize if s.X<5 or s.Y<5 then return false end
local cam=workspace.CurrentCamera if cam then local vp=cam.ViewportSize local x,y=p.X+s.X/2,p.Y+s.Y/2 if x<0 or y<-60 or x>vp.X or y>vp.Y then return false end end
if(v:IsA("TextLabel")or v:IsA("TextButton"))and v.TextTransparency>0.9 then return false end
local h=v while h and h~=pg do if h:IsA("CanvasGroup")and h.GroupTransparency>0.9 then return false end h=h.Parent end return true end
c.CK.rel=function()for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and v.Text=="ปล่อย"and c.CK.vis(v)then return v end end end
local function dd()if not c.CK.rel()then return nil,nil end local bj=nil for _,v in ipairs(pg:GetDescendants(
))do if(v:IsA("TextLabel")or v:IsA("TextButton"))and c.CK.vis(v)then if v.Text:find("สลับ",1,true)and not v.Text:find("ไม่มีตัวที่ถูกกว่า",1,true)and not v.Text:find("ไม่มีตัวถูกกว่า",1,true)then
local w=v.Text:match("([%d%.]+)")if w and tonumber(w)then return tonumber(w),v end bj=bj or v end end end if bj then return nil,bj end return
nil,nil end local function eb()return q("ไม่มีตัวที่ถูกกว่า",false)~=nil or q("ไม่มีตัวถูกกว่า",false)~=nil end local function cW(P)for i,f in ipairs(s)do if f.w and math.abs(
f.w-P)<=aj then return i end end return nil end local function eq()local j=q("ผูกข้างเรือ",false)if j then local x,y=ai(j)bh(x+dv,y+dm,cY)return
true end if fireproximityprompt then for _,p in ipairs(workspace:GetDescendants())do if p:IsA("ProximityPrompt")and p.Enabled and p.ActionText
:find("ผูกข้างเรือ",1,true)then fireproximityprompt(p)return true end end end return false end c.CK=c.CK or{}
function c.CK.nb(j)local lx,ly=ai(j)local best,bd2=nil,1e9
for _,v in ipairs(pg:GetDescendants())do if v:IsA("GuiButton")and k(v)then local w,hh=v.AbsoluteSize.X,v.AbsoluteSize.Y
if w*hh>0 and w*hh<=30000 then local x,y=ai(v)local d=math.sqrt((x-lx)^2+(y-ly)^2)if d<=110 and d<bd2 then best,bd2=v,d end end end end
return best,lx,ly end
function c.CK.swGeo()local j=q("ปล่อย",true)if not j then return nil end
local rel=c.CK.nb(j)local lx,ly=ai(j)local best,bd2=nil,1e9
for _,v in ipairs(pg:GetDescendants())do if v:IsA("GuiButton")and v~=rel and k(v)then local w,hh=v.AbsoluteSize.X,v.AbsoluteSize.Y
if w*hh>0 and w*hh<=60000 then local x,y=ai(v)local d=math.sqrt((x-lx)^2+(y-ly)^2)
if d<=230 and d<bd2 then local tie=v:IsA("TextButton")and v.Text:find("ผูก",1,true)~=nil
for _,t in ipairs(v:GetDescendants())do if t:IsA("TextLabel")and t.Text:find("ผูก",1,true)then tie=true end end
if not tie then best,bd2=v,d end end end end end
return best end
function c.CK.sc(j,done,tag,mx,extra)local X=c.X or{}if not X.rm then X.rm={}pcall(function()if isfile and isfile("AutoFishSell_btn.json")then X.rm=game:GetService("HttpService"):JSONDecode(readfile("AutoFishSell_btn.json"))end end)end
local best,lx,ly=c.CK.nb(j)local od={}for _,e in ipairs(extra or{})do od[#od+1]=e end
od[#od+1]={"label",lx,ly}
if best then local bx,by=ai(best)od[#od+1]={"button",bx,by}od[#od+1]={"button-ab",bx-ab,by}end
local pm=X.rm[tag]
if pm then for i,e in ipairs(od)do if e[1]==pm then table.remove(od,i)table.insert(od,1,e)break end end end
local function ok(m)X.rm[tag]=m pcall(function()writefile("AutoFishSell_btn.json",game:GetService("HttpService"):JSONEncode(X.rm))end) pcall(function()if X.log then X.log(tag.." via "..m)end end)return true end
local function holdRel(x,y)pcall(function()bu:SendMouseButtonEvent(x,y,0,true,game,0)end)local t0=os.clock()local reg,lastSeen,n=false,t0,0
while os.clock()-t0<7 do task.wait(0.07)local now=os.clock()if q("กดค้าง",false)then reg=true lastSeen=now end
if done()then n=n+1 else n=0 end
if n>=2 then break end
if reg and now-lastSeen>0.5 then break end
if not reg and now-t0>1.0 then break end end
pcall(function()bu:SendMouseButtonEvent(x,y,0,false,game,0)end)cJ()end
for i,e in ipairs(od)do if tag=="rel"then holdRel(e[2],e[3])else bh(e[2],e[3],i==1 and(mx or 8)or 3,done)end if done()then return ok(e[1])end end
if best then for _,en in ipairs({"MouseButton1Click","Activated","MouseButton1Down","MouseButton1Up"})do
if firesignal then pcall(function()firesignal(best[en])end)end
if getconnections then pcall(function()for _,cn in ipairs(getconnections(best[en]))do pcall(function()cn:Fire()end)end end)end end
task.wait(0.15)if done()then return ok("signal")end end
return false end
local function eA(j)
local txt=j.Text local function nums(t)return(t:gsub("<[^>]+>",""):gsub("[^%d]+"," "))end local n0,w0=nums(txt),dV()
local function done()if not c.CK.vis(j)or not c.CK.rel()or q("ชาร์จ")then return true end local t=j.Text if t:find("%d")and nums(t)~=n0 then return true end
local w=dV()return w0~=nil and w~=nil and math.abs(w-w0)>aj end
-- หาตัวปุ่มกลม: ปุ่มที่อยู่ใกล้คำว่า "สลับ" ที่สุด และไม่ใช่ปุ่มปล่อย (ข้อความอยู่ใต้ปุ่มและเยื้องซ้าย)
local rl=c.CK.rel()if not rl or q("ชาร์จ")then return true end local rel=c.CK.nb(rl)local btn,bs=nil,1e9
local h=j while h and h~=pg do if h:IsA("GuiButton")and h.AbsoluteSize.X<=260 then btn=h break end h=h.Parent end
if not btn then local lc=j.AbsolutePosition+j.AbsoluteSize/2
for _,v in ipairs(pg:GetDescendants())do if v:IsA("GuiButton")and v~=rel and k(v)then local p,s=v.AbsolutePosition,v.AbsoluteSize
if s.X>=30 and s.Y>=30 and s.X<=260 and s.Y<=260 and s.X<s.Y*1.4 and s.Y<s.X*1.4 then
local dx=math.max(p.X-lc.X,0,lc.X-p.X-s.X)local dy=math.max(p.Y-lc.Y,0,lc.Y-p.Y-s.Y)local d=math.sqrt(dx*dx+dy*dy)-s.X*0.1
if d<=90 and d<bs then btn,bs=v,d end end end end end
c.X.rm=c.X.rm or{}
if btn then local x,y=ai(btn)
local tries={{"mouse",0},{"mouse",-ab},{"touch",-ab},{"touch",0}}
local saved=c.X.swapWay if saved then table.insert(tries,1,saved)end
for _,w in ipairs(tries)do if c.abort then return true end if done()then return true end
local px=x+w[2]a.Text="กดค้างสลับ... ("..w[1]..")"
local function send(down)pcall(function()if w[1]=="touch"then bu:SendTouchEvent(7,down and 0 or 2,px,y)else bu:SendMouseButtonEvent(px,y,0,down,game,0)end end)end
send(true)local t0,since=os.clock(),nil
while os.clock()-t0<5 and not c.abort do task.wait(0.05)if done()then since=since or os.clock()if os.clock()-since>0.25 then break end else since=nil end end
send(false)task.wait(0.35)
if done()then if not q("ชาร์จ")then c.X.swapWay=w end return true end end
a.Text="สลับกดไม่ติด | ปุ่ม "..math.floor(x)..","..math.floor(y).." ขนาด "..math.floor(btn.AbsoluteSize.X)task.wait(1.5)
else a.Text="หาปุ่มกลมของ สลับ ไม่เจอ"task.wait(1)end
local ox,oy=ai(j)c.CK.sc(j,done,"swp",4,{{"orig",ox+(btn and 0 or 60),oy+dc}})return true end
local function ae()local j=q("ปล่อย",true)if not j then return false end
local t0=os.clock()local function gone()return not aE()end
while os.clock()-t0<14 and not c.abort do j=q("ปล่อย",true)if not j then return true end
if c.CK.sc(j,gone,"rel",8)then return true end end return true end local function t()local c=aO.Character local h=c and c:FindFirstChildOfClass(
"Humanoid")return h and h.SeatPart end local function y()local c=aO.Character return c and c:FindFirstChildOfClass("Humanoid"),c and c:FindFirstChild(
"HumanoidRootPart")end local function cU(k,fE)pcall(function()bu:SendKeyEvent(fE,k,false,game)end)end local ej={W=false,S=false,A=false,D=false
}local function o()for k in pairs(ej)do ej[k]=false end cU(Enum.KeyCode.W,false)cU(Enum.KeyCode.S,false)cU(Enum.KeyCode.A,false)cU(Enum.KeyCode
.D,false)end local function de(i)local bl=i.CFrame.LookVector if not b.FORWARD_IS_NEG_Z then bl=-bl end local fa=Vector3.new(bl.X,0,bl.Z)if fa
.Magnitude<0.001 then return Vector3.new(0,0,-1)end return fa.Unit end local function eQ(cB,aD,az)local cw=az.FilterDescendantsInstances for
_=1,4 do local dG=workspace:Raycast(cB,aD*b.RAY_LENGTH,az)if not dG then return b.RAY_LENGTH end if dG.Instance and dG.Instance:IsA("BasePart"
)and not dG.Instance.CanCollide and dG.Instance~=workspace.Terrain then table.insert(cw,dG.Instance)az.FilterDescendantsInstances=cw else return(
dG.Position-cB).Magnitude end end return b.RAY_LENGTH end local function fu(i,bG)local az=RaycastParams.new()az.FilterType=Enum.RaycastFilterType
.Exclude az.IgnoreWater=true local dJ={aO.Character}local cH=i:FindFirstAncestorOfClass("Model")if cH then table.insert(dJ,cH)else table.insert(
dJ,i)end az.FilterDescendantsInstances=dJ local cB=i.Position+Vector3.new(0,b.RAY_HEIGHT,0)local fN=de(i)local function eW(deg)return eQ(cB,(
CFrame.Angles(0,math.rad(deg),0)*fN),az)end local R={}for i,deg in ipairs(b.RAY_ANGLES)do R[i]=eW(deg)end local bq=b.RAY_LENGTH for _,deg in
ipairs(b.AROUND_ANGLES)do bq=math.min(bq,eW(deg))end local bf=nil if bG and math.abs(bG)<math.rad(85)then bf=eW(-math.deg(bG))end return R,bq
,bf end local function dP(R)local RL=b.RAY_LENGTH local n=#b.RAY_ANGLES local fd=math.ceil(n/2)local bs=math.min(R[fd],R[fd-1]or RL,R[fd+1]or
RL)if bs>=b.DANGER_DIST then return 0,false,bs end local eF,dZ,dz,dB=0,0,RL,RL for i,deg in ipairs(b.RAY_ANGLES)do if deg>0 then eF=eF+R[i]dz
=math.min(dz,R[i])elseif deg<0 then dZ=dZ+R[i]dB=math.min(dB,R[i])end end local aD if b.RIGHT_FIRST then if dB<b.SIDE_TIGHT and dz>=b.SIDE_TIGHT
then aD=1 else aD=-1 end elseif dz<b.SIDE_TIGHT and dB>=b.SIDE_TIGHT then aD=-1 elseif dB<b.SIDE_TIGHT and dz>=b.SIDE_TIGHT then aD=1 else aD
=(eF>=dZ)and 1 or-1 end return aD,bs<b.CRITICAL_DIST,bs end local function eM(r,j,eh)local t0=os.clock()local aB=t0 local at=nil local dD=ej
local function aq(bZ,ce)if dD[bZ]~=ce then dD[bZ]=ce cU(Enum.KeyCode[bZ],ce)end end local ah,ac,g=0,0,0 while not c.abort and os.clock()-t0<
b.DRIVE_TIMEOUT do local i=t()if not i then a.Text="ไม่ได้นั่งเรือ"break end local bw=i.CFrame:PointToObjectSpace(r)local cf=Vector3.new(bw.
X,0,bw.Z).Magnitude local fn=(b.FOLLOW_ROUTE and not eh)and b.ROUTE_REACH or b.REACH_DIST if cf<fn then if eh or not b.FOLLOW_ROUTE then o()
end return true end local fz=b.FORWARD_IS_NEG_Z and-bw.Z or bw.Z local cS=math.atan2(bw.X,fz)local f=os.clock()local eo=j.." | เหลือ "..math
.floor(cf)local R,bq,bf if b.AVOID and not b.FOLLOW_ROUTE and cf>b.IGNORE_NEAR_TARGET then R,bq,bf=fu(i,cS)end local bp,cu,aU,aQ=false,false
,false,false if f<g and not(bq and bq<b.REAR_CLEAR)then cu=true if ah==1 then aQ=true else aU=true end eo=eo.." | ถอย"else g=math.min(g,f)local
aD,bn,bs=0,false,b.RAY_LENGTH if R then aD,bn,bs=dP(R)if aD~=0 and not bn and bf and bf>=math.min(cf-3,b.DANGER_DIST+15)then aD=0 end if bn and
aD~=0 and(not bq or bq>=b.REAR_CLEAR)then ah=aD g=f+b.BACKUP_TIME ac=g+b.AVOID_HOLD end end if aD~=0 then if f>ac then ah=aD end ac=math.max(
ac,f+b.AVOID_HOLD)end if aD~=0 or f<ac then if ah==1 then aU=true else aQ=true end bp=not bn eo=eo.." | หลบ"..(ah==1 and"ซ้าย"or"ขวา").." ("
..math.floor(bs)..")"else bp=(b.FOLLOW_ROUTE and not eh)or cf>b.BRAKE_DIST or math.abs(cS)>0.6 aQ=cS>b.TURN_DEADZONE aU=cS<-b.TURN_DEADZONE end
end aq("W",bp)aq("S",cu)aq("A",aU)aq("D",aQ)a.Text=eo if f-aB>=3 then local p=i.Position if at and(p-at).Magnitude<2 and cf>b.BRAKE_DIST and
f>=g then g=f+1.8 if ah==0 then ah=-1 end ac=g+1.5 end at=p aB=f end task.wait(0.05)end o()return false end local ei=game:GetService("RunService"
)local aa=nil local T={}local function K(on)if on then if c.noWarp then return end if aa then return end T={}aa=ei.Stepped:Connect(function()local c=aO.Character if not
c then return end for _,bm in ipairs(c:GetDescendants())do if bm:IsA("BasePart")then if T[bm]==nil then T[bm]=bm.CanCollide end bm.CanCollide
=false end end end)else if aa then aa:Disconnect()aa=nil end for bm,v in pairs(T)do if bm and bm.Parent then bm.CanCollide=v end end T={}end
end local function cr(v)end local function cK(fw)local _,x=y()return x~=nil and x.Position.Y<fw-b.FALL_DROP end local function U(a,b)local dx,dz=a.X-b.X,a.Z
-b.Z return math.sqrt(dx*dx+dz*dz)end local function ba(v,cE)local h,x=y()if not h or not x then return false end if b.FAST_SNAP and not c.noWarp and(cE or 20)>=5 and U(x.Position,v)>8 then cr(v)task.wait(0.12)return true end local t0=os.clock()local eK
=x.Position local dE=t0 local cO,wi,dl=nil,1,0 while not c.abort and os.clock()-t0<(cE or 20)do local f=os.clock()if b.SNAP and not c.noWarp and x.Position.Y<v.Y-b.FALL_DROP then cr(v)task.wait(0.4)end if U(x.Position,v)<5 then return true end if(x.Position-eK).Magnitude>1.5 then eK=x.Position dE
=f end local ef=f-dE if b.SNAP and not c.noWarp and ef>b.STUCK_TELEPORT then a.Text="เดินติด | ดึงไปจุดหมาย"cr(v)task.wait(0.5)return true end if ef>1.2 then
h.Jump=true end if aa then cO=nil elseif not cO or f-dl>4 or ef>2.5 then dl=f local eB=bz:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump
=true})local ok=pcall(function()eB:ComputeAsync(x.Position,v)end)if ok and eB.Status==Enum.PathStatus.Success then cO=eB:GetWaypoints()wi=2 else
cO=nil end end local r=v if cO and cO[wi]then r=cO[wi].Position if cO[wi].Action==Enum.PathWaypointAction.Jump then h.Jump=true end if U(x.Position
,r)<3 then wi=wi+1 end end h:MoveTo(r)task.wait(0.15)end return false end local function gR(P,j,full)c.hold=nil local n=#P local sp=t()if not sp then return false end local rt=sp.AssemblyRootPart or sp local spot=c.waypoints[#c.waypoints]if spot and U(sp.Position,spot)<b.SPOT_DIST and U(P[n],spot)>b.SPOT_DIST then c.home=sp.CFrame end local rel=sp.CFrame:ToObjectSpace(rt.CFrame)local idx,bd2=1,math.huge for k=1,(full and n or math.min(n,30))do local d=U(sp.Position,P[k])if d<bd2 then bd2,idx=d,k end end o()local pos=sp.Position local lk=sp.CFrame.LookVector if not b.FORWARD_IS_NEG_Z then lk=-lk end lk=Vector3.new(lk.X,0,lk.Z)if lk.Magnitude<0.01 then lk=Vector3.new(0,0,-1)end lk=lk.Unit local tg=idx local last=os.clock()local t0=last local lc=rt.CFrame while not c.abort and os.clock()-t0<b.ROUTE_TIMEOUT do sp=t()if not sp then a.Text="ไม่ได้นั่งเรือ"return false end local now=os.clock()local dt=math.min(now-last,0.1)last=now local spd=b.ROUTE_SPEED*math.min((os.clock()-t0)/b.START_TIME,1) local left=tg<=n and(P[tg]-pos).Magnitude or 0 for k=tg,n-1 do left=left+(P[k+1]-P[k]).Magnitude if left>b.SLOW_ZONE then break end end if left<=20 and c.waypoints[1]and U(P[n],c.waypoints[1])<b.SPOT_DIST then spd=math.min(spd,30)end if left<=b.SLOW_ZONE then spd=math.min(spd,b.END_SPEED+(spd-b.END_SPEED)*left/b.SLOW_ZONE)end local st=spd*dt while st>0 and tg<=n do local to=P[tg]-pos local ds2=to.Magnitude if ds2<=st then pos=P[tg]st=st-ds2 tg=tg+1 else pos=pos+to.Unit*st st=0 end end local dv2=tg<=n and(P[tg]-pos)or lk dv2=Vector3.new(dv2.X,0,dv2.Z)if dv2.Magnitude>0.05 then lk=lk:Lerp(dv2.Unit,math.min(1,dt*b.ROUTE_TURN))if lk.Magnitude<0.01 then lk=dv2.Unit end lk=lk.Unit end local cf=CFrame.lookAt(pos,pos+lk)if not b.FORWARD_IS_NEG_Z then cf=cf*CFrame.Angles(0,math.pi,0)end pcall(function()local ncf=cf*rel local d2=math.max(dt,1/120)rt.CFrame=ncf rt.AssemblyLinearVelocity=(ncf.Position-lc.Position)/d2 local _,yy=lc:ToObjectSpace(ncf):ToEulerAnglesYXZ()rt.AssemblyAngularVelocity=Vector3.new(0,yy/d2,0)lc=ncf end)a.Text=j.." | จุด "..math.min(tg,n).."/"..n if tg>n then o()local home=c.home if c.dock and U(c.dock.Position,P[n])<b.SPOT_DIST then home=c.dock elseif c.fuelDock and U(c.fuelDock.Position,P[n])<b.SPOT_DIST then home=c.fuelDock end if(not home or U(home.Position,P[n])>=b.SPOT_DIST)and j=="ไปปั๊ม"then home=cf end if home and U(home.Position,P[n])<b.SPOT_DIST then local from=rt.CFrame local goal=home*rel local isDock=home==c.dock or home==c.fuelDock or j=="ไปปั๊ม" local ang=math.deg(math.acos(math.clamp(from.LookVector:Dot(goal.LookVector),-1,1)))local dur=math.max((from.Position-goal.Position).Magnitude/b.DOCK_SPEED,ang/b.DOCK_TURN,1)local t1=os.clock()local q=0 local lt,lc2=t1,from while q<1 and not c.abort and t()do q=math.min((os.clock()-t1)/dur,1)local ncf=from:Lerp(goal,q*q*(3-2*q))local nt=os.clock()local d2=math.max(nt-lt,1/120)rt.CFrame=ncf rt.AssemblyLinearVelocity=(ncf.Position-lc2.Position)/d2 local _,yy=lc2:ToObjectSpace(ncf):ToEulerAnglesYXZ()rt.AssemblyAngularVelocity=Vector3.new(0,yy/d2,0)lc2=ncf lt=nt task.wait()end if not c.abort and t()then local t2=os.clock()while os.clock()-t2<3 and not c.abort and t()do rt.CFrame=goal rt.AssemblyLinearVelocity=Vector3.zero rt.AssemblyAngularVelocity=Vector3.zero task.wait()end end if isDock and not c.abort then local tok={}c.hold=tok local hs,seen=os.clock(),false local hc hc=game:GetService("RunService").Heartbeat:Connect(function()local seated=t()~=nil if c.hold~=tok or c.abort or not rt.Parent or os.clock()-hs>b.DOCK_HOLD or(seated and seen)then hc:Disconnect()if c.hold==tok then c.hold=nil end return end if not seated then seen=true end rt.CFrame=goal rt.AssemblyLinearVelocity=Vector3.zero rt.AssemblyAngularVelocity=Vector3.zero end)end end return true end task.wait()end o()return false end local function aG(P,j,full)local n=#P if n==0 then return true end if b.ROUTE_MODE=="cframe"then return gR(P,j,full)end if not
b.FOLLOW_ROUTE then for i=1,n do if c.abort then return false end if not eM(P[i],j.." "..i.."/"..n,i==n)then return false end end return true
end local dD=ej local function aq(bZ,ce)if dD[bZ]~=ce then dD[bZ]=ce cU(Enum.KeyCode[bZ],ce)end end local i=t()if not i then return false end
local fr={}for i=1,n-1 do fr[i]=U(P[i],P[i+1])end local idx,bd=1,math.huge for k=1,(full and n or math.min(n,30))do local d=U(i.Position,P[k])if d<bd then bd
,idx=d,k end end local t0=os.clock()local bU=t0 local bl=b.ROUTE_LOOKAHEAD local aB,at=t0,nil local g,bW=0,1 while not c.abort and os.clock(
)-t0<b.ROUTE_TIMEOUT do i=t()if not i then local w0=os.clock()while not t()and os.clock()-w0<2 and not c.abort do task.wait(0.1)end i=t()end if not i then a.Text="ไม่ได้นั่งเรือ"break end local v=i.Position local f=os.clock()local ea=U(v,P[n])if ea<b.REACH_DIST
then o()return true end local nb,ni=U(v,P[idx]),idx for i=idx+1,math.min(n,idx+25)do local d=U(v,P[i])if d<nb then nb,ni=d,i end end if ni>idx
then idx=ni bU=f bl=b.ROUTE_LOOKAHEAD end if f-bU>10 then bl=math.min(bl+15,80)bU=f end local j,eY=idx,U(v,P[idx])while j<n and eY<bl do eY
=eY+fr[j]j=j+1 end local r=P[j]local bw=i.CFrame:PointToObjectSpace(r)local cf=Vector3.new(bw.X,0,bw.Z).Magnitude local fz=b.FORWARD_IS_NEG_Z
and-bw.Z or bw.Z local cS=math.atan2(bw.X,fz)local bp,cu,aU,aQ=true,false,false,false if f<g then bp=false cu=true if bW==1 then aQ=true else
aU=true end else local yv=0 pcall(function()yv=i.AssemblyAngularVelocity.Y end)local er=cS+yv*b.STEER_DAMP local ae2=math.abs(er)if ae2>b.ROUTE_DEADZONE then local du=math.clamp(ae2/b.STEER_FULL,0.15,1)if(f%b.STEER_PERIOD)/b.STEER_PERIOD<du then if er>0 then aQ=true else aU=true end end end if ae2>b.SHARP_TURN then bp=false end if j==n and ea<b.BRAKE_DIST and math.abs(cS)<=0.6 then bp=false end end aq("W"
,bp)aq("S",cu)aq("A",aU)aq("D",aQ)a.Text=j.." | จุด "..idx.."/"..n.." เหลือ "..math.floor(ea)..(f<g and" | ถอย"or"")local ck=(ea<=b.ARRIVE_STUCK)and 1.2 or 3 if f-aB>=ck then if at and(
v-at).Magnitude<2 and f>=g then if ea<=b.ARRIVE_STUCK then o()return true end if ea>b.BRAKE_DIST then g=f+1.8 bW=-bW end end at=v aB=f end task.wait(0.05)end o()return false end local function dy(
n)local bC=pg:FindFirstChild("Hotbar",true)local bo=bC and bC:FindFirstChild("Slot"..n)or pg:FindFirstChild("Slot"..n,true)if not bo or not bo
.Visible then return false end local v=bo.AbsolutePosition local du=bo.AbsoluteSize return dX(v.X+du.X/2+dp-du.X*1.1,v.Y+du.Y/2+dK)end local function
av()local c=aO.Character return c and c:FindFirstChildOfClass("Tool")end local function ep(n)local cg=av()for _=1,2 do dy(n)task.wait(0.7)local
di=av()if di and di~=cg then return true end end return false end local function dT()for _=1,2 do if not av()then return true end dy(b.BUCKET_SLOT
)task.wait(0.7)end return av()==nil end local function L(as,aV)if type(as)=="table"then for _,x in ipairs(as)do local r=L(x,aV)if r then return r end end return nil end local _,x=y()if not x then return nil end local N,eG=nil,math.huge for _,p in
ipairs(workspace:GetDescendants())do if p:IsA("ProximityPrompt")and p.Enabled then local t=p.ActionText or""local o=p.ObjectText or""local fb
if aV then fb=(t==as or o==as)else fb=(t:find(as,1,true)or o:find(as,1,true))end if fb then local ap=p.Parent local v if ap and ap:IsA("BasePart"
)then v=ap.Position elseif ap and ap:IsA("Attachment")then v=ap.WorldPosition elseif ap and ap:IsA("Model")then v=ap:GetPivot().Position end
if v then local d=(v-x.Position).Magnitude if d<=p.MaxActivationDistance+5 and d<eG then N,eG=p,d end end end end end return N end local function
bA(p,cG)pcall(function()p.HoldDuration=0 end)if fireproximityprompt then if pcall(fireproximityprompt,p)then return true end end return pcall(function()p:InputHoldBegin()task.wait(
math.max(p.HoldDuration or 0,cG or 0)+0.15)p:InputHoldEnd()end)end local function aT(as,aV,cG)local l=q(as,aV)if not l then return false end
local x,y=ai(l)pcall(function()bu:SendMouseMoveEvent(x,y,game)end)pcall(function()bu:SendMouseButtonEvent(x,y,0,true,game,0)end)local t0=os.
clock()repeat task.wait(0.03)if l.Parent then x,y=ai(l)pcall(function()bu:SendMouseMoveEvent(x,y,game)end)end until os.clock()-t0>=(cG or 0.1
)pcall(function()bu:SendMouseButtonEvent(x,y,0,false,game,0)end)cJ()return true end local function ak(as,cG,cE,aV)local t0=os.clock()while not
c.abort and os.clock()-t0<(cE or 5)do local p=L(as,aV)if p and bA(p,cG)then return true end if aT(as,aV,cG)then return true end task.wait(0.2
)end return false end local function ds()local ft=workspace.CurrentCamera local H=ft and ft.ViewportSize.Y or 720 local N={}local function put(a,m)a,m=tonumber(a),tonumber(m)if a and m then if not N[m]or a>N[m]then N[m]=a end end end for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)and v.AbsolutePosition.Y>H*b.COUNT_MIN_Y then local cj=(v.Text:gsub("<[^>]+>",""))local a,m=cj:match("(%d+)%s*/%s*(%d+)")if a then put(a,m)else m=cj:match("^%s*/%s*(%d+)%s*$")if m then local h=v.Parent for _=1,2 do if not h or h==pg then break end local got=false for _,s2 in ipairs(h:GetDescendants())do if s2~=v and(s2:IsA("TextLabel")or s2:IsA("TextButton"))and k(s2)then local n=(s2.Text:gsub("<[^>]+>","")):match("^%s*(%d+)%s*$")if n then put(n,m)got=true break end end end if got then break end h=h.Parent end end end end end return N end local
function db()local N=ds()local bc,dj=0,0 for _,dt in ipairs(b.FULL_CAPS or{})do if N[dt]then bc=bc+1 if N[dt]>=dt then dj=dj+1 end end end return
bc>=b.FULL_MIN_SEEN and dj==bc,dj,bc end local function aJ()return b.AUTO_SELL and#c.waypoints>=2 and os.clock()-c.lastEnd>=b.TRIP_COOLDOWN and
db()end local function ey(fQ)local t0=os.clock()while not t()and os.clock()-t0<fQ and not c.abort do task.wait(0.2)end return t()~=nil end local
ar=nil task.spawn(function()while bt.Parent do local sp=t()if sp then ar=sp end task.wait(0.5)end end)local function ev(p)local ap=p.Parent if
ap and ap:IsA("BasePart")then return ap.Position elseif ap and ap:IsA("Attachment")then return ap.WorldPosition elseif ap and ap:IsA("Model"
)then return ap:GetPivot().Position end return nil end local function dO()local _,x=y()if not x then return nil end local eZ=(ar and ar:IsDescendantOf(
workspace))and ar.Position or nil local N,bd=nil,math.huge for _,v in ipairs(workspace:GetDescendants())do if v:IsA("ProximityPrompt")and((v
.ActionText or"")=="ขับ"or(v.ObjectText or"")=="ขับ")then local v=ev(v)if v then local d=(v-(eZ or x.Position)).Magnitude if d<bd then N,bd=
v,d end end end end if N then return N end if eZ then return eZ end bd=math.huge for _,v in ipairs(workspace:GetDescendants())do if v:IsA("VehicleSeat"
)or v:IsA("Seat")then local d=(v.Position-x.Position).Magnitude if d<bd then N,bd=v.Position,d end end end return N end local function aW0(j)for en=1,b.BOARD_TRIES do if c.abort then return false end if t()then return true end
local p=L("ขับ",true)
if not p then local _,x=y()local o=(ar and ar:IsDescendantOf(workspace)and ar.Position)or(x and x.Position)local best,bd=nil,1e9
for _,q in ipairs(workspace:GetDescendants())do if q:IsA("ProximityPrompt")and((q.ActionText or"")=="ขับ"or(q.ObjectText or"")=="ขับ")then local v=ev(q)if v and o then local d=(v-o).Magnitude if d<bd then best,bd=q,d end end end end
if best then local v=ev(best)a.Text=(j or"ขึ้นเรือ").." | เดินไปที่นั่งคนขับ ("..en.."/"..b.BOARD_TRIES..")"ba(v,8)task.wait(0.3)p=L("ขับ",true)
if not p then a.Text=(j or"ขึ้นเรือ").." | เดินเข้าใกล้ที่นั่งคนขับอีกนิด"ba(v,20)task.wait(0.3)p=L("ขับ",true)or best end
else a.Text="หาจุดขับเรือไม่เจอ"local v=dO()if v then ba(v,25)task.wait(0.3)end end end
if p then bA(p,b.DRIVE_HOLD)task.wait(0.5)end
if not t()then ak("ขับ",b.DRIVE_HOLD,4,true)end
if ey(3)then task.wait(1)if t()then return true end end end return t()~=nil end local function aW(j)local pv=c.noWarp c.noWarp=true local ok,r=pcall(aW0,j)c.noWarp=pv if not ok then error(r)end return r end local fA_au=nil local function fP(as)if type(as)=="table"then for _,x in ipairs(as)do local r=fP(x)if r then return r end end return nil end local _,x=y()local o=fA_au or(x and x.Position)if not o then return nil end local N,bd=nil,80 for _,p in ipairs(workspace:GetDescendants())do if p:IsA("ProximityPrompt")and p.Enabled and((p.ActionText or""):find(as,1,true)or(p.ObjectText or""):find(as,1,true))then local v=ev(p)if v then local d=(v-o).Magnitude if d<bd then N,bd=v,d end end end end return N end local function ex()local n,cl=0,0 while n<10 and cl<2 and not c.abort
do local p=L("แก้เชือกปลา",false)if not p then local v=fP("แก้เชือกปลา")if v then a.Text="เดินไปแก้เชือกปลา..."ba(v,10)task.wait(0.3)p=L("แก้เชือกปลา",false)end end if(p and bA(p,b.UNTIE_HOLD))or(not p and aT("แก้เชือกปลา",false,b.UNTIE_HOLD))then n=n+1 cl=0 task.wait(1.2
)else cl=cl+1 task.wait(0.7)end end return n end local function cP()return b.PUT_DOWN_TEXT~=""and(L(b.PUT_DOWN_TEXT,false)~=nil or q(b.PUT_DOWN_TEXT
,false)~=nil)end local function dR()return L(b.LIFT_TEXT,false)~=nil or q(b.LIFT_TEXT,false)~=nil end local function es()for en=1,5 do if c.abort
then return false end if cP()then return true end local p=L(b.LIFT_TEXT,false)if not p then local v=fP(b.LIFT_TEXT)if v then a.Text="เดินไปที่ลังปลา..."ba(v,10)task.wait(0.3)p=L(b.LIFT_TEXT,false)end end if p then if en==1 then bA(p,b.LIFT_HOLD)elseif en==2 then pcall(
function()p:InputHoldBegin()task.wait(math.max(p.HoldDuration or 0,b.LIFT_HOLD)+0.2)p:InputHoldEnd()end)elseif en==3 then local k=p.KeyboardKeyCode
if k and k~=Enum.KeyCode.Unknown then cU(k,true)task.wait(math.max(p.HoldDuration or 0,b.LIFT_HOLD)+0.2)cU(k,false)end else aT(b.LIFT_TEXT,false
,b.LIFT_HOLD)end elseif not aT(b.LIFT_TEXT,false,b.LIFT_HOLD)then task.wait(0.5)end task.wait(1)if cP()or not dR()then return true end end return
false end local bkDone=false local function dS()if L("แก้เชือกปลา",false)or q("แก้เชือกปลา",false)then return true end local c=bE()if c~=nil and c>0 then return true end local N=ds()for _,dt in ipairs(b.FULL_CAPS or{})do if N[dt]and N[dt]>0 and not(bkDone and dt==b.BUCKET_CAP)then return true end end return false end local
function am()return q("ขายให้",false)~=nil end local function bF()local l=q("ได้ทั้งหมด",false)if not l then return nil end local h=l.Parent
for _=1,2 do if not h or h==pg then break end for _,v in ipairs(h:GetDescendants())do if v:IsA("TextLabel")and k(v)then local d=v.Text:match(
"^%s*([%d,]+)%s*$")if d then local n=tonumber((d:gsub(",","")))if n then return n end end end end h=h.Parent end return nil end local function
cF()local N,dr=nil,0 for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)and v.Text:match("^%s*ขาย%s*$"
)then local h=v local r=v while h and h~=pg do if h:IsA("GuiButton")then r=h break end h=h.Parent end local eV=r.AbsoluteSize.X*r.AbsoluteSize
.Y if eV>dr then N,dr=r,eV end end end return N end local function dU(aY)local h=aY while h and h~=pg do if h:IsA("GuiButton")then return h end
h=h.Parent end return aY end local function bY(aY,fz,fG)local b=dU(aY)if fz=="signal"then if not(firesignal and b:IsA("GuiButton"))then return
false end pcall(function()firesignal(b.MouseButton1Click)end)pcall(function()firesignal(b.Activated)end)return true end local el=cy:GetGuiInset(
)local x=b.AbsolutePosition.X+b.AbsoluteSize.X/2+(fG or ab)local y=b.AbsolutePosition.Y+b.AbsoluteSize.Y/2+el.Y+bg bh(x,y,0.12)return true end
local function dn()local t0=os.clock()while not am()and os.clock()-t0<6 and not c.abort do task.wait(0.04)end if not am()then return false end
task.wait(0.4)if b.SELL_ALL_TAB then for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)and v.Text
:match("^%s*ทั้งหมด")then bY(v,firesignal and"signal"or"coord")break end end task.wait(0.4)end local cg=bF()local cc={}if firesignal then table
.insert(cc,{"signal"})end for _,o in ipairs({ab,0,-ab})do table.insert(cc,{"coord",o})end for _,a in ipairs(cc)do if c.abort then return false
end local b=cF()if not b then return false end bY(b,a[1],a[2])task.wait(0.8)if not am()then return true end local di=bF()if cg==nil or di~=cg
then return true end end return false end local function dN()for i=1,4 do if not am()then return true end local r for _,v in ipairs(pg:GetDescendants(
))do if v:IsA("GuiButton")and k(v)and v.Name:lower():find("close",1,true)then r=v break end end if not r then for _,v in ipairs(pg:GetDescendants(
))do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)and(v.Text=="X"or v.Text=="x"or v.Text=="✕"or v.Text=="×")then r=v break end end end
if r then bY(r,(firesignal and i%2==1)and"signal"or"coord")end task.wait(0.25)end return not am()end c.X={}
c.X.settleBoat=function()
local t0=os.clock()
local still,last=0,nil
while os.clock()-t0<(b.SETTLE_MAX or 8)and not c.abort do
local sp=t()
if not sp then return end
local rt=sp.AssemblyRootPart or sp
local pos=rt.Position
if rt.AssemblyLinearVelocity.Magnitude<0.6 and(not last or(pos-last).Magnitude<0.3)then still=still+0.2 else still=0 end
last=pos
if still>=(b.SETTLE_STILL or 1.5)then break end
a.Text="รอเรือนิ่งก่อนลง..."
task.wait(0.2)
end
if not c.abort then a.Text="เรือนิ่งแล้ว | รอเซิร์ฟเวอร์ซิงค์ก่อนลงเรือ"task.wait(b.SETTLE_EXTRA or 1.5)end
-- ล็อคเรือไว้ที่จุดตกปลา (เหมือนล็อคที่ท่าขาย/ท่าน้ำมัน) กันเรือถูกดึงกลับหลังลงจากที่นั่ง
if b.LOCK_SPOT~=false and not c.abort then
local sp=t()
if sp then
local rt=sp.AssemblyRootPart or sp
local goal=rt.CFrame
local tok={}c.hold=tok
local hs,seen=os.clock(),false
local hc
hc=game:GetService("RunService").Heartbeat:Connect(function()
local seated=t()~=nil
if c.hold~=tok or c.abort or not rt.Parent or os.clock()-hs>(b.SPOT_HOLD or 90)or(seated and seen)then
hc:Disconnect()if c.hold==tok then c.hold=nil end return end
if not seated then seen=true end
rt.CFrame=goal rt.AssemblyLinearVelocity=Vector3.zero rt.AssemblyAngularVelocity=Vector3.zero
end)
end end
end
c.X.camOn=function()local E=workspace.CurrentCamera local hum,root=y()if not E then return end
if c.camCF then if not c.X.locked then c.X.fov0=E.FieldOfView end
pcall(function()game:GetService("RunService"):UnbindFromRenderStep("AFS_CamLock")end)
pcall(function()game:GetService("RunService"):BindToRenderStep("AFS_CamLock",Enum.RenderPriority.Camera.Value+1,function()local E2=workspace.CurrentCamera if E2 and c.camCF then E2.CameraType=Enum.CameraType.Scriptable E2.CFrame=c.camCF if c.camFov then E2.FieldOfView=c.camFov end end end)end)
c.X.locked=true
else pcall(function()if not(hum and root)then return end E.CameraType=Enum.CameraType.Custom E.CameraSubject=hum if c.npcPoint then local d=Vector3.new(c.npcPoint.X-root.Position.X,0,c.npcPoint.Z-root.Position.Z)if d.Magnitude>0.5 then E.CFrame=CFrame.lookAt(root.Position-d.Unit*12+Vector3.new(0,8,0),root.Position)end end end)end end
c.X.camOff=function()if not c.X.locked then return end c.X.locked=false
pcall(function()game:GetService("RunService"):UnbindFromRenderStep("AFS_CamLock")end)
local E=workspace.CurrentCamera local hum=y()pcall(function()E.CameraType=Enum.CameraType.Custom if hum then E.CameraSubject=hum end if c.X.fov0 then E.FieldOfView=c.X.fov0 end end)end
c.X.dialogOpen=function()return am()or q("ขาย",true)~=nil end
c.X.findTalk=function()local _,x=y()local o=c.standPos or c.npcPoint or(x and x.Position)if not o then return nil end local best,bd=nil,45
for _,p in ipairs(workspace:GetDescendants())do if p:IsA("ProximityPrompt")then local s=(p.ActionText or"").." "..(p.ObjectText or"")
if s:find("คุย",1,true)then local v=ev(p)if v then local d=(v-o).Magnitude if d<bd then best,bd=p,d end end end end end return best end
c.X.face=function(dir)local _,x=y()if not x or not dir then return end dir=Vector3.new(dir.X,0,dir.Z)if dir.Magnitude<0.05 then return end
pcall(function()x.CFrame=CFrame.lookAt(x.Position,x.Position+dir.Unit)end)end
c.X.goStand=function(j)if b.SELL_REMOTE_HERE and not c.X.forceWalk then return end local tg=c.standPos or c.npcPoint if not tg then return end local h,x=y()if not x then return end
if U(x.Position,tg)>3 then a.Text=j.." | เดินไปจุดยืนขาย..."ba(tg,15)h,x=y()if x and(U(x.Position,tg)>4 or math.abs(x.Position.Y-tg.Y)>6)then cr(tg)task.wait(0.15)end end
h,x=y()if h and x then pcall(function()h:MoveTo(x.Position)end)end
if c.standLook then c.X.face(c.standLook)else local p=c.X.findTalk()local v=p and ev(p)if v and x then c.X.face(v-x.Position)end end task.wait(0.05)end
c.X.talk=function(j)for t=1,8 do if c.abort then return false end if c.X.dialogOpen()then return true end
local p=c.X.findTalk()
if p then local v=ev(p)local _,x=y()
if v and x then local lim=math.max((p.MaxActivationDistance or 10)-1.5,3)
if(v-x.Position).Magnitude>lim then a.Text=j.." | เข้าใกล้พ่อค้า..."ba(v,14)_,x=y()
if x and(v-x.Position).Magnitude>lim then local off=Vector3.new(x.Position.X-v.X,0,x.Position.Z-v.Z)if off.Magnitude<0.1 then off=Vector3.new(0,0,1)end
cr(Vector3.new(v.X,x.Position.Y-3,v.Z)+off.Unit*math.min(3,lim-0.5))task.wait(0.15)end end
_,x=y()if x and not c.standLook then c.X.face(v-x.Position)end end
pcall(function()p.Enabled=true p.RequiresLineOfSight=false end)
a.Text=j.." | คุยกับพ่อค้า (ครั้งที่ "..t..")"c.X.hd=c.X.hd or{}if c.X.hd[p]==nil then c.X.hd[p]=p.HoldDuration end
local hd=(c.X.hd[p]and c.X.hd[p]>0)and c.X.hd[p]or 0.6 local seq={c.X.tm or 1,1,2,3,4}local m=seq[t]or((t-1)%4+1)c.X.curm=m
if m==1 then pcall(function()p.HoldDuration=0 end)if fireproximityprompt then pcall(fireproximityprompt,p)else pcall(function()p:InputHoldBegin()p:InputHoldEnd()end)end
elseif m==2 then pcall(function()p.HoldDuration=c.X.hd[p]or hd end)pcall(function()p:InputHoldBegin()end)local t1=os.clock()while os.clock()-t1<hd+0.1 and not c.X.dialogOpen()do task.wait(0.02)end pcall(function()p:InputHoldEnd()end)
elseif m==3 then local key=p.KeyboardKeyCode if key==nil or key==Enum.KeyCode.Unknown then key=Enum.KeyCode.E end cU(key,true)local t1=os.clock()while os.clock()-t1<hd+0.1 and not c.X.dialogOpen()do task.wait(0.02)end cU(key,false)
else aT("คุย",false,hd)end
else a.Text=j.." | หาปุ่มคุยไม่เจอ ("..t.."/8)"ak("คุย",b.TALK_HOLD,2,false)end
local t0=os.clock()while os.clock()-t0<1.2 and not c.abort do if c.X.dialogOpen()then c.X.tm=c.X.curm return true end task.wait(0.03)end end
return c.X.dialogOpen()end
c.X.openSell=function(j)if am()then return true end a.Text=j.." | เปิดเมนูขาย..."local offs={ab,0,-ab}
for i=1,9 do if c.abort then return false end if am()then return true end local btn=q("ขาย",true)
if btn then if firesignal and i%2==1 and dU(btn):IsA("GuiButton")then bY(btn,"signal")else bY(btn,"coord",offs[(i%3)+1])end
else local p=L("ขาย",true)if p then bA(p,b.SELL_HOLD)elseif i>=3 then break end end
local t0=os.clock()while os.clock()-t0<1.5 and not c.abort do if am()then return true end task.wait(0.04)end end return am()end
c.X.dump=function(v,d,seen)d=d or 0 seen=seen or{}
if type(v)=="string"then return string.format("%q",v)end
if type(v)~="table"then return typeof(v)=="Instance"and("<"..v.ClassName.." "..v:GetFullName()..">")or tostring(v)end
if seen[v]or d>4 then return"{...}"end seen[v]=true local o={}
for k,x in pairs(v)do o[#o+1]=tostring(k).."="..c.X.dump(x,d+1,seen)if#o>=40 then break end end
return"{"..table.concat(o,",").."}"end
c.X.log=function(t)warn("[RemoteSell] "..t)local line=os.date("%X").." "..t.."\n"
pcall(function()local f="AutoFishSell_remote_log.txt"if appendfile and isfile and isfile(f)then appendfile(f,line)elseif writefile then writefile(f,line)end end)end
c.X.findRemote=function()local fr=c.X.fr if fr and fr.Parent then return fr end
for _,o in ipairs(game:GetService("ReplicatedStorage"):GetDescendants())do
if o.Name=="FishFlow"and(o:IsA("RemoteFunction")or o:IsA("RemoteEvent"))then c.X.fr=o return o end end return nil end
c.X.ids=function(v,o,seen)o=o or{}seen=seen or{}
if type(v)=="string"then if v:match("^F%d+$")and not seen[v]then seen[v]=true o[#o+1]=v end
elseif type(v)=="table"and not seen[v]then seen[v]=true for k,x in pairs(v)do c.X.ids(k,o,seen)c.X.ids(x,o,seen)end end return o end
c.X.call=function(fr,match,...)
if fr:IsA("RemoteFunction")then local r=table.pack(pcall(fr.InvokeServer,fr,...))
local res={table.unpack(r,2,r.n)}c.X.last=res return r[1]and match(res)or nil end
local found local cn=fr.OnClientEvent:Connect(function(...)local res={...}c.X.last=res if not found then found=match(res)end end)
pcall(fr.FireServer,fr,...)local t0=os.clock()while not found and os.clock()-t0<3 do task.wait(0.03)end cn:Disconnect()return found end
c.X.rs=function(j)
local fr=c.X.findRemote()
if not fr then c.X.log("FishFlow remote not found")a.Text=j.." | ไม่เจอรีโมต FishFlow"task.wait(1.5)return false end
c.X.last=nil
local pw=(c.X.lastPress or 0)+1-os.clock()if pw>0 then task.wait(pw)end c.X.lastPress=os.clock()
local why="SellQuote ไม่ส่งรหัสปลากลับมา"
for try=1,1 do if c.abort then return false end a.Text=j.." | ขายผ่านรีโมต ("..try..")"
local L=c.X.call(fr,function(res)local l=c.X.ids(res)return#l>0 and l or nil end,"SellQuote")
if L then why="SellAll ไม่ยืนยันว่าขายได้"
local d=c.X.call(fr,function(res)for _,r in ipairs(res)do if type(r)=="table"and type(r.data)=="table"and r.data.sold then return r.data end end return nil end,"SellAll",L,{})
if d and d.sold>0 then a.Text=j.." | ขายแล้ว "..d.sold.." ตัว +"..tostring(d.money)return true end end
end
c.X.log("failed: "..why.." | "..c.X.dump(fr).." | "..c.X.dump(c.X.last))a.Text=j.." | "..why task.wait(1)return false end
local function dL(j)for cyc=1,3 do if c.abort then break end
c.X.goStand(j)if b.REMOTE_SELL then local soldAny,tries=false,0
while not c.abort and tries<5 do tries=tries+1 if not(aE()or cP())then return soldAny or false end
if c.X.rs(j)then soldAny=true task.wait(0.1)if not(aE()or cP())then return true end elseif soldAny then return true end end
if soldAny then return true end if not(aE()or cP())then return false end c.X.giveUp=true a.Text=j.." | ขายไม่สำเร็จเกิน 5 รอบ"return false end c.X.forceWalk=true c.X.goStand(j)c.X.forceWalk=false c.X.camOn()task.wait(b.SELL_SETTLE or 1.2)local tw=os.clock()while not c.X.dialogOpen()and not c.X.findTalk()and os.clock()-tw<3 and not c.abort do task.wait(0.2)end
if c.X.talk(j)and c.X.openSell(j)then local ok=dn()a.Text=j..(ok and" | ขายแล้ว"or" | กดขายไม่สำเร็จ")task.wait(0.15)dN()task.wait(0.15)
if ok then c.X.camOff()return true end
else a.Text=j.." | ยังไม่เปิดเมนูขาย ลองใหม่ ("..cyc.."/3)"dN()task.wait(0.2)
local tg=c.standPos or c.npcPoint if tg then cr(tg)task.wait(0.2)end end end
c.X.camOff()return false end local dI local function dF(pre)c.noWarp=true c.X.giveUp=false local W={}for i=#c.waypoints,1,-1 do table.insert(W,c
.waypoints[i])end n()local h=y()if not h then return end a.Text="เต็มแล้ว | ขึ้นประจำที่คนขับ"if not aW("เต็มแล้ว")then a.Text="ขึ้นเรือไม่ได้ | ยกเลิกการขาย"
return end if not aG(W,"ไปท่า",pre)then a.Text="ขับไปท่าไม่สำเร็จ | ยกเลิก"return end o()a.Text="ถึงท่าขายแล้ว | จอดนิ่ง "..b.DOCK_WAIT.." วินาที"task.wait(b.DOCK_WAIT)local _,x=y()local au=x and x.Position local seat=t()local fwd=seat and de(seat)h=y()if h then h.Sit=false h.Jump=true end task.wait(1)if b.SNAP and au and cK(au.Y)then cr(au)task.wait(0.5)end if b.NOCLIP and b.NOCLIP_EARLY
then K(true)end local cq=1 bkDone=false fA_au=au local basketFail=0 local looked=false local walked=nil local nF,nB,tr,miss,lastP,rep,drops,handDone=0,0,0,0,nil,0,{},false
if c.X.midOn and#c.X.path>1 then
local msp=(seat and seat.Parent)and seat or((ar and ar:IsDescendantOf(workspace))and ar or nil)
if msp then a.Text="เดินตามทางที่อัดไว้..." c.X.walk(msp,false)walked=msp looked=true task.wait(0.3)end end
local UW={"แก้เชือกปลา","แก้เชือก"}
local function findP(ws,md,skip,any)local _,x=y()local o=au or(x and x.Position)if not o then return nil end local best,bd=nil,md
for _,p in ipairs(workspace:GetDescendants())do if p:IsA("ProximityPrompt")and(p.Enabled or any)then local s=(p.ActionText or"").." "..(p.ObjectText or"")
for _,w in ipairs(ws)do if s:find(w,1,true)then local v=ev(p)if v then local ok=true
if skip then for _,dp in ipairs(skip)do if(v-dp).Magnitude<7 then ok=false break end end end
if ok then local d=(v-o).Magnitude if d<bd then best,bd=p,d end end end break end end end end return best end
local function walkTo(v,sec)local t0=os.clock()local last,lt=nil,t0
while not c.abort and os.clock()-t0<(sec or 6)do local h,x=y()if not h or not x then return false end
if U(x.Position,v)<2.5 then return true end
h:MoveTo(v)if os.clock()-lt>0.8 then if last and(x.Position-last).Magnitude<1 then h.Jump=true end last=x.Position lt=os.clock()end task.wait(0.1)end
return false end
local function liftSeen()if q(b.LIFT_TEXT,false)then return true end local _,x=y()if not x then return false end
for _,p in ipairs(workspace:GetDescendants())do if p:IsA("ProximityPrompt")and p.Enabled then local s=(p.ActionText or"").." "..(p.ObjectText or"")local v=ev(p)
if v and(v-x.Position).Magnitude<=(p.MaxActivationDistance or 10)then for _,w in ipairs(b.LIFT_TEXT)do if s:find(w,1,true)then return true end end end end end return false end
local function goForward()if not(fwd and au)then return end a.Text="เดินไปข้างหน้าหาลัง..."
local rp=RaycastParams.new()rp.FilterType=Enum.RaycastFilterType.Exclude rp.IgnoreWater=true rp.FilterDescendantsInstances={aO.Character}
local far=au
for d=2,36,2 do local tg=au+fwd*d if not workspace:Raycast(tg+Vector3.new(0,4,0),Vector3.new(0,-12,0),rp)then break end far=tg end
local h=y()if not h or far==au then return end h:MoveTo(far)
local t0=os.clock()local last,lt=nil,t0
while os.clock()-t0<7 and not c.abort do task.wait(0.25)local hh,x=y()if not x or liftSeen()or U(x.Position,far)<2 then break end
if cK(au.Y)then walkTo(au,4)return end
if os.clock()-lt>1 then if last and(x.Position-last).Magnitude<1 then hh.Jump=true hh:MoveTo(far)end last=x.Position lt=os.clock()end end
local hh,x=y()if hh and x then hh:MoveTo(x.Position)end end
local function near(p)local v=ev(p)local _,x=y()if not(v and x)then return end local lim=(p.MaxActivationDistance or 10)-1.5
if(v-x.Position).Magnitude>lim then if b.FAST_SNAP and not c.noWarp then cr(v)task.wait(0.15)else walkTo(v,3)_,x=y()if x and(v-x.Position).Magnitude>lim then ba(v,6)end end end end
-- กดปุ่มจากระยะไกล (วิธีเดียวกับดึงสายน้ำมัน) สำเร็จเมื่อ done() เป็นจริงเท่านั้น
local function remote(p,done)if not(fireproximityprompt and p and p.Parent)then return false end local v=ev(p)local _,x=y()if not(v and x)then return false end
local md,los,hd,en=p.MaxActivationDistance,p.RequiresLineOfSight,p.HoldDuration,p.Enabled
pcall(function()p.Enabled=true p.MaxActivationDistance=(v-x.Position).Magnitude+20 p.RequiresLineOfSight=false end)task.wait(0.2)
local function waitDone(sec)local t0=os.clock()while not done()and os.clock()-t0<sec and not c.abort do task.wait(0.05)end return done()end
pcall(function()p.HoldDuration=0 end)pcall(fireproximityprompt,p)
if not waitDone(2.5)and p.Parent and not c.abort then local hold=math.max(hd or 0,0.4)pcall(function()p.HoldDuration=hd p:InputHoldBegin()task.wait(hold+0.2)p:InputHoldEnd()end)waitDone(1.5)end
pcall(function()p.MaxActivationDistance,p.RequiresLineOfSight,p.HoldDuration,p.Enabled=md,los,hd,en end)
if not done()then a.Text="รีโมตกดไม่ติด (ไกลเกินที่เกมยอม) | เดินไปกดเอง"task.wait(0.6)end
return done()end
local function held()return aE()or cP()end
local function lift(p)if remote(p,cP)then return true end near(p)
local before=ds()[b.BOX_CAP]for m=1,4 do if c.abort or not p.Parent then break end
pcall(function()p.Enabled=true p.RequiresLineOfSight=false p.HoldDuration=0 end)local hold=math.max(p.HoldDuration or 0,b.LIFT_HOLD)+0.2
if m==1 then bA(p,b.LIFT_HOLD)elseif m==2 then pcall(function()p:InputHoldBegin()task.wait(hold)p:InputHoldEnd()end)elseif m==3 then local key=p.KeyboardKeyCode if key~=Enum.KeyCode.Unknown then cU(key,true)task.wait(hold)cU(key,false)end else task.wait(0.3)end
local t1=os.clock()repeat task.wait(0.05)until cP()or not p.Parent or os.clock()-t1>=hold if held()then return true end end return false end
local function sellAt(j,sure)if not sure then local t0=os.clock()while not(aE()or cP())and os.clock()-t0<1.5 do task.wait(0.05)end end if not(sure or aE()or cP())then a.Text=j.." | ไม่มีปลาในมือ ไม่ต้องคุยพ่อค้า"task.wait(0.6)return false end K(false)
if b.SELL_REMOTE_HERE then a.Text=j.." | ขายระยะไกล"elseif c.standPos or c.npcPoint then a.Text=j.." | ถือไปหาพ่อค้า..."ba(c.standPos or c.npcPoint,25)task.wait(b.SELL_SETTLE or 1.2)else a.Text="ยังไม่ได้ตั้งจุดพ่อค้า (ปุ่ม พ่อค้า)"end
local ok=dL(j)return ok end
local function putDown()if not cP()then return end local _,x=y()if x then table.insert(drops,x.Position)end
local g=q(b.PUT_DOWN_TEXT,false)if g then bY(g,"signal")task.wait(0.3)if cP()then bY(g,"coord",0)end else ak(b.PUT_DOWN_TEXT,b.LIFT_HOLD,3,false)end task.wait(0.8)end
local function back()if not au then return end local _,bx=y()if bx and U(bx.Position,au)<12 then return end a.Text="กลับไปที่เรือ..."if b.NOCLIP then K(true)end ba(au,8)K(false)task.wait(0.15)end
if aE()then handDone=true sellAt("ขายปลาในมือก่อน")end
c.X.noUntie=false c.X.stuck=false for rnd=1,(b.SELL_ROUNDS or 3)do while not c.abort and tr<25 do tr=tr+1
K(false)
if c.X.giveUp then break end
if aE()then sellAt("ขายปลาในมือ")K(false)end
local kind,j=nil,nil
local p=not c.X.noUntie and findP(UW,90)or nil
if p then if p==lastP then rep=rep+1 else lastP,rep=p,1 end
if rep<=(b.SIDE_TRIES or 8)then a.Text="แก้เชือกปลาข้างเรือ ("..(nF+1)..")" if not remote(p,aE)then near(p)if bA(p,b.UNTIE_HOLD)then local t0=os.clock()while not aE()and not c.abort and os.clock()-t0<1.2 do task.wait(0.05)end end end if aE()then rep=0 nF=nF+1 kind="fish"j="ขายปลาข้างเรือ #"..nF end end end
if not kind and p and rep<=(b.SIDE_TRIES or 8)then a.Text="ปลาข้างเรือยังเหลือ | แก้เชือกซ้ำ"task.wait(0.4)continue end
if not kind and cP()and(ds()[b.BOX_CAP]or 0)>0 then kind="basket"j="ขายลังที่ถืออยู่"end
if not kind and not aE()and not c.X.stuck and not looked and not findP(b.LIFT_TEXT,90,drops)then looked=true goForward()end
if not kind and not aE()and not c.X.stuck then local cp=ds()[b.BOX_CAP]~=0 and findP({"ยกลังปลา"},90,drops,true)or findP({"ยกลัง","ยกตะกร้า"},90,drops)
if cp then a.Text="ยกตะกร้า ("..(nB+1)..")"
if lift(cp)then nB=nB+1 kind="basket"j="ขายตะกร้า #"..nB else a.Text="ยกตะกร้าไม่ติด"task.wait(1.5)end end end
if not kind and tr==1 and not handDone and aE()then handDone=true kind="hand"j="ขายปลาในมือ"end
if not kind then miss=miss+1
local nm={}for _,q in ipairs(workspace:GetDescendants())do if q:IsA("ProximityPrompt")and q.Enabled then local v=ev(q)if v and au and(v-au).Magnitude<40 then nm[#nm+1]=q.ActionText end end end a.Text="ไม่เจอปลาข้างเรือ/ตะกร้า ("..miss.."/2) ปุ่มแถวนี้: "..table.concat(nm,",")
if miss>=2 or(bE()==0 and(ds()[b.BOX_CAP]or 0)==0)then break end back()task.wait(0.5)
else miss=0
if kind=="basket"then local n0,sold=ds()[b.BOX_CAP],false
for try=1,(n0==0 and 1 or 8)do if c.abort then return end if c.X.giveUp then break end if not held()then sold=try>1 break end local ok=sellAt(j.." (ครั้งที่ "..try..")",true)task.wait(0.8)local n1=ds()[b.BOX_CAP]
if n0 and n0>0 and n1 then sold=n1<n0 else sold=ok end
if sold or c.X.giveUp then break end task.wait(1.5)end
if not sold and n0==0 then c.X.giveUp=false elseif not sold then if c.abort then return end if c.X.giveUp then break end a.Text="ขายลังไม่ได้ | วางลงแล้วข้าม"basketFail=basketFail+1 putDown()task.wait(1)if basketFail>=2 then break end continue end
putDown()
else local sold=sellAt(j,true)if not sold and(aE()or cP())and not c.abort and not c.X.giveUp then task.wait(0.8)sellAt(j,true)end end end end
a.Text="ขายแล้ว ปลาข้างเรือ "..nF.." | ตะกร้า "..nB K(false)if c.X.giveUp then if rnd<3 then c.X.giveUp=false a.Text="ขายติดขัด | รอแล้วลองใหม่ ("..rnd.."/3)"task.wait(3)tr=0 miss=0 lastP=nil rep=0 continue end a.Text="ขายไม่สำเร็จ | กลับเรือไปจุดตกปลา"task.wait(1)break end
local bkN=nil if b.EQUIP_BUCKET then bkN=c.X.bucketCount()if bkN==nil then bkN=ds()[b.BUCKET_CAP]end if bkN==nil and not bkDone then a.Text="เช็คปลาในถัง..."ep(b.BUCKET_SLOT)task.wait(0.8)bkN=ds()[b.BUCKET_CAP]if not bkN or bkN==0 then dT()end if bkN==nil then a.Text="อ่านจำนวนปลาในถังไม่ได้ | ไม่ไปขายถัง"task.wait(0.8)end end end if b.EQUIP_BUCKET and bkDone then a.Text="ขายถังไปแล้ว | ไม่ถือถังซ้ำ"elseif b.EQUIP_BUCKET and bkN==0 then bkDone=true a.Text="ถังว่างแล้ว | ไม่ต้องถือถัง"task.wait(0.2)elseif b.EQUIP_BUCKET and bkN and bkN>0
then a.Text="ถือถังปลาช่อง "..b.BUCKET_SLOT.." ("..tostring(bkN or"?").."/"..b.BUCKET_CAP..")"if c.npcPoint and not b.SELL_REMOTE_HERE then ba(c.standPos or c.npcPoint,10)end if ep(b.BUCKET_SLOT)then task.wait(0.5)local okB=dL("ขายถังปลา")task.wait(0.6)local r=ds()[b.BUCKET_CAP]if not okB and r and r>0 then dL("ขายถังปลา (รอบ 2)")task.wait(1)r=ds()[b.BUCKET_CAP]end if okB or r==0 then bkDone=true end dT()else a.Text="ถือถังช่อง "..b.BUCKET_SLOT.." ไม่ได้ | ข้าม"
task.wait(1)end end if c.abort then break end if c.X.stuck then a.Text="ขายลังไม่ได้ | หยุดยกซ้ำ กลับเรือ"task.wait(1.5)break end task.wait(0.2)local lf={}if aE()then lf[#lf+1]="ปลาในมือ"end if not c.X.noUntie and findP(UW,90)then lf[#lf+1]="ปลาข้างเรือ"end if(ds()[b.BOX_CAP]or 0)>0 then lf[#lf+1]="ตะกร้า"end if not bkDone and(ds()[b.BUCKET_CAP]or 0)>0 then lf[#lf+1]="ถัง"end if#lf==0 then a.Text="เช็คแล้ว ไม่มีปลาเหลือ | กลับขึ้นเรือ"task.wait(0.2)break end if rnd>=(b.SELL_ROUNDS or 3)then a.Text="ยังเหลือ "..table.concat(lf,",").." แต่ครบ "..rnd.." รอบแล้ว | กลับขึ้นเรือ"task.wait(1.2)break end a.Text="ยังเหลือ "..table.concat(lf,",").." | ขายต่อรอบ "..(rnd+1)task.wait(1)tr=0 miss=0 lastP=nil rep=0 cq=cq+1 end s={}u=nil if au then a.Text="เดินกลับไปที่นั่งคนขับ..."if walked and walked.Parent then c.X.walk(walked,true)end if not walkTo(au,8)then ba(au,25)end end if not aW("ขายเสร็จ")then a.Text="กลับขึ้นเรือไม่ได้"return end K(false)if pre then return true end if b.FUEL_AFTER_SELL and not c.abort then local fv,fm=c.X.fuelNow()local tf=os.clock()
while fv==nil and os.clock()-tf<4 do task.wait(0.4)fv,fm=c.X.fuelNow()end
if fv==nil then a.Text="ขายเสร็จ | อ่านค่าน้ำมันไม่ได้"task.wait(1)
elseif fv<=b.FUEL_MIN then
if#c.fuelPoints>=1 then a.Text=string.format("ขายเสร็จ | น้ำมัน %.1f ต่ำกว่า %d | ไปเติม",fv,b.FUEL_MIN)task.wait(0.8)dI()c.lastFuelEnd=os.clock()return
else a.Text=string.format("น้ำมัน %.1f ต่ำกว่า %d แต่ยังไม่ได้อัดเส้นทางไปปั๊ม",fv,b.FUEL_MIN)task.wait(2)end
else a.Text=string.format("ขายเสร็จ | น้ำมัน %.1f/%d พอ | ไปต่อ",fv,fm or b.FUEL_MAX)task.wait(0.8)end end local
RW={}for i=#W,1,-1 do table.insert(RW,W[i])end if not aG(RW,"กลับ")then a.Text="ขับกลับไม่สำเร็จ"return end o()c.X.settleBoat()task.wait(b.ARRIVE_WAIT or 3)h=y()if h then h
.Sit=false h.Jump=true end task.wait(1)a.Text="ขายเสร็จ | กลับจุดตกปลาแล้ว"end local function cm()if c.active then return end c.active=true c
.abort=false c.kind="sell"local ok,cN=pcall(dF)c.noWarp=true pcall(function()c.X.camOff()end)c.active=false if not c.abort then c.lastEnd=os.clock()end o()K(false)if not ok then warn("SELL ERROR:"
,cN)a.Text="ERR: "..tostring(cN)end
if ok and not c.abort then pcall(c.X.verifySpot)end end local function gt()local cT=c.waypoints[#c.waypoints]if not cT or#c.waypoints<2 then return end local _,x=y()local sp=t()local p=(sp and sp.Position)or(x and x.Position)if not p or U(p,cT)<=b.SPOT_DIST then a.Text="อยู่ที่จุดตกปลาแล้ว"return end if c.active then return end c.active=true c.abort=false c.kind="goto"local ok,cN=pcall(function()a.Text="ยังไม่ถึงจุดตกปลา | ขึ้นเรือ"local function chk(first)local ok,txt=false,""for _=1,3 do if c.abort then break end task.wait(1)
local has=false if first then local _,x=y()for _,q in ipairs(workspace:GetDescendants())do if x and q:IsA("ProximityPrompt")then local label=(q.ActionText or"").." "..(q.ObjectText or"")local v=ev(q)if v and(v-x.Position).Magnitude<=40 then for _,w in ipairs(b.LIFT_TEXT)do if label:find(w,1,true)then has=true end end end end end end
local N=ds()local side=bE()local box=N[b.BOX_CAP]ok=(side or 0)==0 and(N[b.BUCKET_CAP]or 0)==0 if has then ok=ok and box~=nil and box<b.BOX_CAP else ok=ok and box==0 end
txt=tostring(N[b.BUCKET_CAP]or"-").."/"..b.BUCKET_CAP.." "..tostring(box or"-").."/"..b.BOX_CAP.." "..tostring(side or"-").."/"..bV if not ok and box==nil and side==nil and(N[b.BUCKET_CAP]or 0)==0 then ok=true txt=txt.." (อ่านจำนวนไม่ได้ ออกเรือเลย)"end if ok then break end end return ok,txt end
a.Text="ตรวจปลาก่อนออกเรือ..."local empty,txt=chk(true)
local att=0 while not empty and not c.abort and att<3 do att=att+1 a.Text="ยังไม่ว่าง "..txt.." | ไปขายก่อน (รอบ "..att.."/3)"task.wait(1)bkDone=false c.X.stuck=false local sold=dF(true)if c.abort then return end if c.X.giveUp then empty,txt=true,"" elseif not sold then empty,txt=false,"ขายไม่สำเร็จ"else empty,txt=chk()end end
if c.abort then return end
if not empty then J=false bv.Text="AUTO FISH : OFF"bv.BackgroundColor3=Color3.fromRGB(66,88,104)a.Text="ไม่ออกเรือ: "..txt return end
if not aW("ไปจุดตกปลา")then a.Text="ขึ้นเรือไม่ได้ | ตกปลาตรงนี้"return end if b.AUTO_FUEL and#c.fuelPoints>=1 and c.X.fuelNow then local fv=c.X.fuelNow()local tf=os.clock()while fv==nil and os.clock()-tf<4 and not c.abort do task.wait(0.4)fv=c.X.fuelNow()end
if fv and fv<=b.FUEL_MIN then a.Text=string.format("น้ำมัน %.1f | ไปเติมก่อนออกไปตกปลา",fv)task.wait(0.8)c.kind="fuel"dI()c.lastFuelEnd=os.clock()return end end
if not aG(c.waypoints,"ไปจุดตกปลา",true)then a.Text="ขับไปจุดตกปลาไม่สำเร็จ"return end o()c.X.settleBoat()task.wait(b.ARRIVE_WAIT or 3)local h=y()if h then h.Sit=false h.Jump=true end task.wait(1)a.Text="ถึงจุดตกปลาแล้ว | เริ่มตกปลา"end)c.active=false o()if not ok then warn("GOTO ERROR:",cN)a.Text="ERR: "..tostring(cN)end end c.X.verifySpot=function()
local cT=c.waypoints[#c.waypoints]
if not cT or#c.waypoints<2 or c.abort then return end
local stable,fixes=0,0
for _=1,8 do
if c.abort then return end
task.wait(b.SPOT_CHECK_WAIT or 3)
local _,x=y()local sp=t()
local p=(sp and sp.Position)or(x and x.Position)
if not p then return end
local d=U(p,cT)
if d<=b.SPOT_DIST then
stable=stable+1
if stable>=2 then return end
else
stable=0
c.X.log("verifySpot: ห่างจุดตกปลา "..math.floor(d).." studs | แก้รอบที่ "..(fixes+1))
if fixes>=2 then a.Text="ยังไม่อยู่จุดตกปลา (ห่าง "..math.floor(d)..") แก้ไม่สำเร็จ | ตกปลาตรงนี้"return end
fixes=fixes+1
a.Text="ตำแหน่งเพี้ยน (ห่างจุดตกปลา "..math.floor(d)..") | กลับไปจุดตกปลาอีกครั้ง "..fixes.."/2"
gt()
end end end
local function fC()if not b.FACE_CAST then return end local _,x=y()if not x or t()then return end local sp=(ar and ar:IsDescendantOf(workspace))and ar or nil if not sp then return end local cf=sp.CFrame local dir if c.castPos and c.castDir then local wp=cf:PointToWorldSpace(c.castPos)if U(x.Position,wp)>4 then a.Text="เดินไปจุดยืนโยนเบ็ด..."ba(wp,6)end dir=cf:VectorToWorldSpace(c.castDir)else if not b.FACE_AUTO then return end local bm=sp:FindFirstAncestorOfClass("Model")local ctr=bm and bm:GetBoundingBox().Position or sp.Position local rv=cf.RightVector dir=((x.Position-ctr):Dot(rv)>=0)and rv or-rv end dir=Vector3.new(dir.X,0,dir.Z)if dir.Magnitude<0.01 then return end dir=dir.Unit local p=x.Position x.CFrame=CFrame.lookAt(p,p+dir)local E=workspace.CurrentCamera if E then pcall(function()E.CFrame=CFrame.lookAt(p-dir*12+Vector3.new(0,6,0),p+dir*25)end)end task.wait(0.25)end do
local walkFile="AutoFishSell_walk.json"
c.X.midOn=false c.X.path={}
pcall(function()
if readfile and isfile and isfile(walkFile)then
local dd=bQ:JSONDecode(readfile(walkFile))
if type(dd)=="table"then c.X.midOn=dd.on==true
for _,p in ipairs(dd.path or{})do c.X.path[#c.X.path+1]={v=Vector3.new(p[1],p[2],p[3]),j=p[4]==1}end end
end end)
local function saveWalk()
pcall(function()local out={}for _,p in ipairs(c.X.path)do out[#out+1]={p.v.X,p.v.Y,p.v.Z,p.j and 1 or 0}end
writefile(walkFile,bQ:JSONEncode({on=c.X.midOn,path=out}))end)
end
local recName,midName="● อัดทางเดินบนเรือ","เดินตามทางที่อัดก่อนขาย"
local recBtn=aw(recName,0,0,209,30,Color3.fromRGB(190,90,30))
local midTog=aw(midName,0,0,209,30,Color3.fromRGB(66,88,104))
al(midTog,midName,c.X.midOn)
local rec=false
recBtn.MouseButton1Click:Connect(function()
if rec then rec=false return end
local sp=(ar and ar:IsDescendantOf(workspace))and ar or nil
if not sp then a.Text="นั่งที่คนขับก่อน 1 ครั้ง แล้วลงมากดอัด"return end
if t()then a.Text="ลงจากที่นั่งคนขับก่อน แล้วค่อยกดอัด"return end
rec=true recBtn.Text="■ หยุดอัดทางเดิน"
task.spawn(function()
local pts={}local last,air=nil,false
while rec and bt.Parent and not t()do local h,x=y()
if h and x then local st=h:GetState()local jumping=st==Enum.HumanoidStateType.Jumping or st==Enum.HumanoidStateType.Freefall
local lp=sp.CFrame:PointToObjectSpace(x.Position)
local newJump=jumping and not air
if not last or newJump or(air and not jumping)or(not jumping and Vector3.new(lp.X-last.X,0,lp.Z-last.Z).Magnitude>2)then pts[#pts+1]={v=lp,j=newJump}last=lp a.Text="กำลังอัดทางเดิน... "..#pts.." จุด | เดินไปหาลัง แล้วกดหยุด"end
air=jumping end
task.wait(0.05)end
rec=false recBtn.Text=recName
local _,x=y()if x and last then local lp=sp.CFrame:PointToObjectSpace(x.Position)if(lp-last).Magnitude>0.5 then pts[#pts+1]={v=lp,j=false}end end
if#pts<2 then a.Text="อัดไม่สำเร็จ (เดินน้อยเกินไป) | ใช้ทางเดิม"return end
c.X.path=pts c.X.midOn=true al(midTog,midName,true)saveWalk()a.Text="บันทึกทางเดินแล้ว "..#pts.." จุด"
end)
end)
midTog.MouseButton1Click:Connect(function()
c.X.midOn=not c.X.midOn al(midTog,midName,c.X.midOn)saveWalk()
if c.X.midOn and#c.X.path<2 then a.Text="เปิดแล้ว แต่ยังไม่ได้อัดทางเดิน (กด อัดทางเดินบนเรือ)"end
end)
-- เดินตามจุดที่อัดไว้แบบเดียวกับขับเรือ: เลื่อนตัวทีละเฟรม + ใส่ความเร็วเท่าความเร็วเดิน (back=true เดินย้อนกลับ)
c.X.walk=function(sp,back)local P=c.X.path local n=#P
for k=1,n do if c.abort or not sp.Parent then break end
local i=back and(n-k+1)or k local h,r=y()if not(h and r)then return end
local jump if back then jump=P[i].j and k>1 else jump=P[i-1]and P[i-1].j end
local from,to=sp.CFrame:PointToObjectSpace(r.Position),P[i].v
local spd=math.max(h.WalkSpeed,8)local dur=(to-from).Magnitude/spd if jump then dur=math.max(dur,0.45)end
local el=0 while dur>0 and el<dur and not c.abort do local dt=task.wait()el=el+dt h,r=y()if not(h and r)then return end
local q=math.min(el/dur,1)local lp=from:Lerp(to,q)if jump then lp=lp+Vector3.new(0,math.sin(q*math.pi)*3,0)end
local w=sp.CFrame:PointToWorldSpace(lp)local mv=w-r.Position local flat=Vector3.new(mv.X,0,mv.Z)
local vel=mv/math.max(dt,1/120)if vel.Magnitude>spd*2 then vel=vel.Unit*spd*2 end
if flat.Magnitude>0.02 then r.CFrame=CFrame.lookAt(w,w+flat.Unit)h:Move(flat.Unit,false)else r.CFrame=r.CFrame+mv end
r.AssemblyLinearVelocity=vel end end
local h,r=y()if h and r then h:Move(Vector3.zero,false)r.AssemblyLinearVelocity=Vector3.zero end end
end
local fbt=aw("ตั้งจุดยืน+ทิศโยนเบ็ด",8,218,209,30,Color3.fromRGB(45,110,180))fbt.MouseButton1Click:Connect(function()local _,x=y()local sp=(ar and ar:IsDescendantOf(workspace))and ar or nil if not x or not sp then a.Text="นั่งเรือก่อน 1 ครั้ง แล้วลงมายืนหันไปทางน้ำ"return end if t()then a.Text="ลงจากที่นั่งก่อน แล้วยืนหันไปทางน้ำ"return end c.castPos=sp.CFrame:PointToObjectSpace(x.Position)c.castDir=sp.CFrame:VectorToObjectSpace(x.CFrame.LookVector)O()a.Text="บันทึกจุดยืน+ทิศโยนเบ็ดแล้ว"end)aw("เซฟกล้องขาย",8,254,100,30,Color3.fromRGB(30,130,130)).MouseButton1Click:Connect(function()local E=workspace.CurrentCamera local _,x=y()if not(E and x)then return end if t()then a.Text="ลงจากเรือก่อน แล้วยืนหน้าพ่อค้า"return end c.camCF=E.CFrame c.camFov=E.FieldOfView c.camZoom=(E.CFrame.Position-E.Focus.Position).Magnitude c.standPos=x.Position c.standLook=x.CFrame.LookVector c.npcPoint=x.Position O()a.Text="เซฟกล้องขายแล้ว | ซูม "..math.floor(c.camZoom+0.5).." FOV "..math.floor(c.camFov+0.5).." + จุดยืน/ทิศหน้าพ่อค้า"end)aw("ล้างกล้อง",113,254,104,30,Color3.fromRGB(110,110,125)).MouseButton1Click:Connect(function()c.camCF=nil c.camFov=nil c.camZoom=nil c.standPos=nil c.standLook=nil pcall(function()c.X.camOff()end)O()a.Text="ล้างกล้องขายแล้ว (กลับไปใช้มุมอัตโนมัติ)"end) local function cI()for _,v in ipairs(pg:GetDescendants())do if v:IsA("TextLabel")and k(v)then local cj
=(v.Text:gsub("<[^>]+>",""))local a,b=cj:match("ในถัง%s*([%d%.]+)%s*/%s*([%d%.]+)")if a and tonumber(a)then return tonumber(a),tonumber(b)or
b.FUEL_MAX end end end local i=t()or((ar and ar:IsDescendantOf(workspace))and ar or nil)local cH=i and(i:FindFirstAncestorOfClass("Model")or i)if cH then for k,fq in pairs(cH:GetAttributes())do local
n=tostring(k):lower()if type(fq)=="number"and n:find("fuel",1,true)and not n:find("max",1,true)and not n:find("cap",1,true)then return fq,b.
FUEL_MAX end end for _,d in ipairs(cH:GetDescendants())do if d:IsA("NumberValue")or d:IsA("IntValue")then local n=d.Name:lower()if n:find("fuel"
,1,true)and not n:find("max",1,true)and not n:find("cap",1,true)then return d.Value,b.FUEL_MAX end end end end for _,v in ipairs(pg:GetDescendants(
))do if v:IsA("TextLabel")and k(v)and v.Text:find("กม./ชม",1,true)then local h=v.Parent for _=1,3 do if not h or h==pg then break end for _,
f in ipairs(h:GetDescendants())do if f:IsA("Frame")and f.Parent and f.Parent:IsA("Frame")and k(f)then local bg=f.Parent if bg.AbsoluteSize.X
>30 and bg.AbsoluteSize.Y<=24 and bg.AbsoluteSize.X>bg.AbsoluteSize.Y*3 and f.AbsoluteSize.X<=bg.AbsoluteSize.X+1 then return(f.AbsoluteSize
.X/bg.AbsoluteSize.X)*b.FUEL_MAX,b.FUEL_MAX end end end h=h.Parent end end end return nil,nil end local function et()local f=cI()return f~=nil
and f<=b.FUEL_MIN end c.X.low=et c.X.fuelNow=cI  function dI()local F=c.fuelPoints n()local h=y()if not h then return end a.Text="น้ำมันเหลือน้อย | ขึ้นประจำที่คนขับ"
if not aW("น้ำมันเหลือน้อย")then a.Text="ขึ้นเรือไม่ได้ | ยกเลิกเติมน้ำมัน"return end if not aG(F,"ไปปั๊ม",true)then a.Text="ขับไปปั๊มไม่สำเร็จ | ยกเลิก"
return end o()a.Text="ถึงปั๊มแล้ว | จอดนิ่ง "..b.DOCK_WAIT.." วินาที"task.wait(b.DOCK_WAIT)local _,x=y()local au=x and x.Position local seat=t()local fwd=seat and de(seat)h=y()if h then h.Sit=false h.Jump=true end task.wait(1)if b.SNAP and au and
cK(au.Y)then cr(au)task.wait(0.5)end if b.NOCLIP then K(true)end local function hasHose()local ch=aO.Character if ch and(ch:FindFirstChild("FuelNozzle")or ch:FindFirstChild("Fuel nozzle"))then return true end return aO.Backpack:FindFirstChild("FuelNozzle")~=nil end
local function hoseTake()for attempt=1,4 do if c.abort then return false end if hasHose()then return true end
local _,rt=y()local p,pd=nil,math.huge if rt then for _,o in ipairs(workspace:GetDescendants())do if o:IsA("ProximityPrompt")and(o.ActionText.." "..o.ObjectText):find(b.HOSE_TEXT,1,true)then local v=ev(o)if v and(v-rt.Position).Magnitude<pd then p,pd=o,(v-rt.Position).Magnitude end end end end
if p and fireproximityprompt then a.Text="ดึงสายน้ำมัน... ("..attempt.."/4)"
local md,los,hd,en=p.MaxActivationDistance,p.RequiresLineOfSight,p.HoldDuration,p.Enabled
pcall(function()p.Enabled=true p.MaxActivationDistance=pd+20 p.RequiresLineOfSight=false end)task.wait(0.3)
pcall(function()p.HoldDuration=0 end)pcall(fireproximityprompt,p)local t0=os.clock()while not hasHose()and os.clock()-t0<3 do task.wait(0.1)end
pcall(function()p.MaxActivationDistance,p.RequiresLineOfSight,p.HoldDuration,p.Enabled=md,los,hd,en end)
else a.Text=p and"ตัวรันนี้ดึงสายจากไกลไม่ได้"or"ไม่เจอปุ่ม หยิบสายน้ำมัน | รอ..."task.wait(1)end end return hasHose()end
-- เติมน้ำมัน: ต้องเดินไปท้ายเรือ (ตรงเครื่อง) ปุ่มจึงใช้ได้ และปุ่มเป็นแบบกดเริ่ม/กดหยุด
local function findFuel(word)local _,x=y()if not x then return nil end local best,bd=nil,40
for _,o in ipairs(workspace:GetDescendants())do if o:IsA("ProximityPrompt")and o.Enabled then local s=(o.ActionText or"").." "..(o.ObjectText or"")local v=ev(o)
if v and s:find(word,1,true)and not s:find(b.HOSE_TEXT,1,true)then local d=(v-x.Position).Magnitude if d<bd then best,bd=o,d end end end end return best,bd end
local function filling()if q("หยุดเติม",false)then return true end local p,d=findFuel("หยุดเติม")return p~=nil and d<=14 end
local function stepTo(v,near,sec)local h,x=y()if not(h and x)then return end h:MoveTo(v)local t0=os.clock()
while os.clock()-t0<sec and not c.abort do task.wait(0.1)h,x=y()if not x or U(x.Position,v)<=near then break end if au and cK(au.Y)then h:MoveTo(au)return end end
if h and x then h:MoveTo(x.Position)end end
-- ปุ่มเติมของเรือจะ [ปิด] จนกว่าจะยืนใกล้พอ: หาปุ่มทั้งที่ปิดอยู่ แล้วเดินเข้าไปหา
local function fuelPrompt()local _,x=y()if not x then return nil end local o=au or x.Position local best,bs=nil,1e9
for _,q in ipairs(workspace:GetDescendants())do if q:IsA("ProximityPrompt")then local s=(q.ActionText or"").." "..(q.ObjectText or"")local v=ev(q)
if v and s:find(b.REFUEL_TEXT,1,true)and not s:find(b.HOSE_TEXT,1,true)then local d=(v-o).Magnitude
if d<40 then local score=d-(q.Enabled and 100 or 0)-((q.ObjectText or""):find("เรือ",1,true)and 20 or 0)if score<bs then best,bs=q,score end end end end end return best end
local function goNear(v,lim)stepTo(v,lim,3)local h,x=y()if not(h and x)then return end
if U(x.Position,v)>lim then local g0=os.clock() -- เดินไม่ถึง: เลื่อนตัวเข้าไปด้วยความเร็วเดิน
while os.clock()-g0<2 and not c.abort do local dt=task.wait()h,x=y()if not x then return end
local d=Vector3.new(v.X-x.Position.X,0,v.Z-x.Position.Z)if d.Magnitude<=lim then break end
x.CFrame=x.CFrame+d.Unit*math.min(16*dt,d.Magnitude)x.AssemblyLinearVelocity=d.Unit*16 end
h,x=y()if x then x.AssemblyLinearVelocity=Vector3.zero end end end
local function fuelFire()if filling()then return true end if not fireproximityprompt then return false end
a.Text="เดินไปที่จุดเติมน้ำมันบนเรือ..."local p=fuelPrompt()
if not p then a.Text="ไม่เจอปุ่มเติมน้ำมัน"task.wait(1.5)return false end
local lim=math.max((p.MaxActivationDistance or 8)-3,2)local v=ev(p)local _,x=y()
if v and x and U(x.Position,v)>lim then goNear(v,lim)end
local t0=os.clock()while not p.Enabled and os.clock()-t0<1.5 and not c.abort do task.wait(0.1)end
if not p.Enabled and v then goNear(v,1.5)task.wait(0.6)end
if filling()then return true end a.Text=p.Enabled and"กดเติมน้ำมัน..."or"ปุ่มยังปิด | ลองกดเลย"
local en,los,hd=p.Enabled,p.RequiresLineOfSight,p.HoldDuration pcall(function()p.Enabled=true p.RequiresLineOfSight=false p.HoldDuration=0 end)task.wait(0.2)
pcall(fireproximityprompt,p)task.wait(1.2)pcall(function()p.RequiresLineOfSight,p.HoldDuration,p.Enabled=los,hd,en end)return true end
local blind=b.REFUEL_BLIND or 8 local try=0 while true do try=try+1
if not hoseTake()then if c.abort then return end J=false c.abort=true bv.Text="AUTO FISH : OFF"bv.BackgroundColor3=Color3.fromRGB(66,88,104)a.Text="ดึงสายน้ำมันไม่ได้ | หยุดรอที่ปั๊ม"return end
task.wait(0.5)a.Text="เติมน้ำมัน..."local t0=os.clock()if not fuelFire()then ak(b.REFUEL_TEXT,b.REFUEL_HOLD,3,false)end local lf,lt=nil,os.clock()local unk=os.clock()
while not c.abort and os.clock()-t0<b.REFUEL_TIMEOUT do local f,m=cI()local tg=m or b.FUEL_MAX if f and f>=tg-b.FUEL_FULL_TOL then a.Text=string.format("น้ำมันเต็ม %.0f/%d | หยุดเติม",f,tg)break end if f then unk=os.clock()if not lf or f>lf+0.01 then lf=f lt=os.clock()elseif os.clock()-lt>3 then a.Text="น้ำมันไม่ขึ้น | กดเติมใหม่"if not fuelFire()then ak(b.REFUEL_TEXT,b.REFUEL_HOLD,2,false)end lt=os.clock()end a.Text=string.format("เติมน้ำมัน... %.1f/%d",f,tg)else if os.clock()-unk>blind then a.Text="อ่านค่าน้ำมันไม่ได้ | ขึ้นเรือไปเช็คเอง"break end a.Text="เติมน้ำมัน... (อ่านค่าไม่ได้ รอ "..math.ceil(blind-(os.clock()-unk)).."s)"end task.wait(0.2)end
if c.abort then return end if not aW("กลับจากปั๊ม")then a.Text="กลับขึ้นเรือไม่ได้"return end task.wait(1)local f2,m2=cI()local tg2=m2 or b.FUEL_MAX if f2==nil or f2>=tg2-b.FUEL_FULL_TOL-1 or try>=2 then a.Text="น้ำมันบนเรือ: "..(f2 and string.format("%.1f/%d",f2,tg2)or"อ่านไม่ได้").." | ไปต่อ"task.wait(0.8)break end a.Text=string.format("น้ำมันบนเรือ %.1f/%d ยังไม่เต็ม | ลงไปเติมอีกรอบ",f2,tg2)task.wait(0.8)h=y()if h then h.Sit=false h.Jump=true end task.wait(1)end K(false)
-- เติมเสร็จ: ไปจุดตกปลาตามเส้นทางขาย (เข้าเส้นที่จุดใกล้ที่สุด) ถ้ายังไม่มีเส้นทางขายค่อยย้อนเส้นเติม
local RF=c.waypoints if#RF<2 then RF={}for i=#F,1,-1 do table.insert(RF,F[i])end end
if not aG(RF,"ไปจุดตกปลา",true)then a
.Text="ขับกลับไม่สำเร็จ"return end o()c.X.settleBoat()task.wait(b.ARRIVE_WAIT or 3)h=y()if h then h.Sit=false h.Jump=true end task.wait(1)a.Text="เติมน้ำมันเสร็จ | กลับจุดตกปลาแล้ว"
end local function ct()if c.active then return end c.active=true c.abort=false c.kind="fuel"local ok,cN=pcall(dI)c.active=false if not c.abort
then c.lastFuelEnd=os.clock()end o()K(false)if not ok then warn("FUEL ERROR:",cN)a.Text="ERR: "..tostring(cN)end
if ok and not c.abort then pcall(c.X.verifySpot)end end aX.MouseButton1Click:Connect(function()if c.active then c.abort=true o()a.Text="ยกเลิก"return end if#c.fuelPoints<1 then a.Text="ต้องอัดทางเติมก่อน (เริ่มที่ปั๊ม ขับไปจุดตกปลา)"return end al(aX,"ขับไปเติมน้ำมันเอง",true)if J then e="FUEL_TRIP"else task
.spawn(ct)end end)task.spawn(function()while bt.Parent do al(aX,"ขับไปเติมน้ำมันเอง",(c.active and c.kind=="fuel")or e=="FUEL_TRIP")task.wait(
0.3)end end)task.spawn(function()while bt.Parent do while e=="FISHING"and bt.Parent do task.wait(0.3)end local f,m=cI()local cb=ds()local eL={}for _,dt in ipairs(b.FULL_CAPS or{})do table.insert(
eL,(cb[dt]and cb[dt]or"-").."/"..dt)end local fi=" | "..table.concat(eL," ")..(aJ()and" ขาย!"or"")aS.Text=f and string.format("FUEL %.1f/%d"
,f,m or b.FUEL_MAX)..fi or"AUTO FISH"..fi task.wait(1.5)end end)c.PF={on=false,min=0,minW=0}
b.DISCARD_DRY=false
do local file="AutoFishSell_price.json"
pcall(function()if readfile and isfile and isfile(file)then local t=bQ:JSONDecode(readfile(file))c.PF.on=t.on==true c.PF.min=tonumber(t.min)or 0 c.PF.minW=tonumber(t.minW)or 0 end end)
local btn=aw("คัดปลา",0,0,280,33,Color3.fromRGB(24,56,76))al(btn,"คัดปลา",c.PF.on)
local info=Instance.new("TextLabel")info.Size=UDim2.fromOffset(280,58)c.X.info=info info.LayoutOrder=4 info.BackgroundColor3=Color3.fromRGB(18,62,66)info.TextColor3=Color3.fromRGB(150,240,190)info.TextSize=12 info.TextWrapped=true info.BorderSizePixel=0 info.Parent=c.UI.pages["คัดปลา"]cs(info,8)
local function refresh()if not c.PF.on then info.Text="ปิดคัดปลา | เก็บทุกตัว"return end local r={}if c.PF.min>0 then r[#r+1]="ราคาต่ำกว่า ฿"..c.PF.min end if c.PF.minW>0 then r[#r+1]="หนักต่ำกว่า "..c.PF.minW.." กก."end info.Text=#r>0 and("ปล่อยปลาที่ "..table.concat(r," หรือ ").."\nนอกนั้นเก็บ")or"ยังไม่ได้ตั้งราคา/น้ำหนัก | เก็บทุกตัว"end
local function save()refresh()c.X.pfText=info.Text pcall(function()if writefile then writefile(file,bQ:JSONEncode(c.PF))end end)end
btn.MouseButton1Click:Connect(function()c.PF.on=not c.PF.on al(btn,"คัดปลา",c.PF.on)save()if c.PF.on and c.X.onCatch then c.X.onCatch()end end)
c.UI.stepper(2,"ราคาต่ำสุด",50,"฿",function()return c.PF.min end,function(v)c.PF.min=v save()end)
c.UI.stepper(3,"น้ำหนักต่ำสุด",1,"",function()return c.PF.minW end,function(v)c.PF.minW=v save()end)
local nowBtn=aw("ทิ้งปลาตอนนี้",0,0,280,33,Color3.fromRGB(120,50,50))
nowBtn.MouseButton1Click:Connect(function()task.spawn(function()if c.X.discardFish then local ok,err=pcall(c.X.discardFish)if not ok then a.Text="ทิ้งปลา ERR: "..tostring(err)c.X.log("discard ERR "..tostring(err))end end end)end)
local spyName="จับคำสั่งถัง (ส่ง log)"
local sbtn=aw(spyName,0,0,280,33,Color3.fromRGB(24,56,76))al(sbtn,spyName,false)
sbtn.MouseButton1Click:Connect(function()local on=c.X.spy(not c.X.spyOn)al(sbtn,spyName,on and true or false)
if on then a.Text="เปิดจับคำสั่งแล้ว | กดดูในลัง แล้วทิ้งปลาถูกๆ 1 ตัวเอง จากนั้นวางในแชท"end end)
refresh()end
local af={on=false,kind=nil,pts={}}local function cA()ck.Text=(af.on and af.
kind=="sell")and"■ หยุดอัดทางขาย"or"● อัดทางขาย"ci.Text=(af.on and af.kind=="fuel")and"■ หยุดอัดทางเติม"or"● อัดทางเติม"end local function eO(
)if not af.on then return end local i=t()if i then local dk=af.pts[#af.pts]if not dk or(i.Position-dk).Magnitude>3 then table.insert(af.pts,
i.Position)end end af.on=false local pts=af.pts if#pts<2 then a.Text="อัดเส้นทางไม่สำเร็จ (จุดน้อยเกินไป)"else if af.kind=="sell"then c.waypoints
=pts else local r={}for i=#pts,1,-1 do table.insert(r,pts[i])end c.fuelPoints=r end O()a.Text="บันทึกเส้นทาง"..(af.kind=="sell"and"ขาย"or"เติม"
).." "..#pts.." จุดแล้ว"end cA()end local function cR(kind)if af.on then eO()return end if J then a.Text="ปิด AUTO FISH ก่อนอัดเส้นทาง"return
end local i=t()if not i then a.Text="นั่งขับเรือก่อน แล้วค่อยกดอัดเส้นทาง"return end af.on=true af.kind=kind af.pts={i.Position}if kind=="sell"then c.dock=i.CFrame else c.fuelDock=i.CFrame end a.Text="เริ่มอัดเส้นทาง"
..(kind=="sell"and"ขาย (เริ่มที่ท่าขาย ขับไปจุดตกปลา)"or"เติม (เริ่มที่ปั๊ม ขับไปจุดตกปลา)").." ขับไปได้เลย"cA()end ck.MouseButton1Click:Connect(
function()cR("sell")end)ci.MouseButton1Click:Connect(function()cR("fuel")end)task.spawn(function()while bt.Parent do if af.on then local i=t(
)if i then local dk=af.pts[#af.pts]if not dk or(i.Position-dk).Magnitude>=b.REC_STEP then table.insert(af.pts,i.Position)a.Text="กำลังอัดเส้นทาง... "
..#af.pts.." จุด"end else a.Text="อัดเส้นทาง: ไม่ได้นั่งเรือ (กดหยุดเพื่อบันทึก)"end end task.wait(0.25)end end)ff.MouseButton1Click:Connect(
function()local i=t()if not i then a.Text="ต้องกด ขับ (นั่งคนขับ) ก่อนบันทึกจุด"return end if#c.waypoints==0 then c.dock=i.CFrame end table.insert(c.waypoints,i.Position)O()a.Text="บันทึกจุดที่ "
..#c.waypoints.." แล้ว (จุด1=ท่าขาย, จุดสุดท้าย=จุดตกปลา)"end)fh.MouseButton1Click:Connect(function()c.waypoints={}c.npcPoint=nil c.dock=nil O()a.Text=
"ล้างจุดทั้งหมดแล้ว"end)fc.MouseButton1Click:Connect(function()local _,x=y()if x then c.npcPoint=x.Position O()a.Text="บันทึกจุดยืนหน้าพ่อค้าแล้ว"
end end)bL.MouseButton1Click:Connect(function()if c.active then c.abort=true o()a.Text="ยกเลิกการขาย"return end if#c.waypoints<2 then a.Text
="ต้องมีอย่างน้อย 2 จุด (ท่าขาย → จุดตกปลา)"return end al(bL,"ขับเรือไปขายเอง",true)if J then e="SELL_TRIP"else task.spawn(cm)end end)task.spawn(
function()while bt.Parent do al(bL,"ขับเรือไปขายเอง",(c.active and c.kind=="sell")or e=="SELL_TRIP")task.wait(0.3)end end)local function dM(
bM)local aH=dC()local bX=aH and aH:FindFirstChild("Fish")local bT=aH and aH:FindFirstChild("Zone")if not(bX and bT and bX.Visible and bT.Visible
)then n()l()return end local f=os.clock()local dY=bX.AbsolutePosition.X+bX.AbsoluteSize.X/2 local eg=bT.AbsolutePosition.X+bT.AbsoluteSize.X
/2 local lead=ch if ag and M then local dt=f-M if dt>0.001 and dt<0.6 then lead=math.clamp(dt*1.5,ch,0.3) local fl=math.clamp((dY-ag)/dt,-cL,cL)B=B*0.35+fl*0.65 else B=0 end end ag=dY M
=f local fA=math.clamp(B*lead,-bi,bi)local cv=dY+fA-eg if cv>1 then fp()a.Text="แรงปลา "..bM.." กก. | ตามปลา →"elseif cv<-1 then n()a.Text="แรงปลา "
..bM.." กก. | ตามปลา ←"else a.Text="กำลังจับปลา..."end end local function z()if e=="HANDLE_FISH"then c.castAt=os.clock()+1 end aI=0 H=0 d=os.clock()e="ENSURE_ROD"end local function aN()
Q=os.clock()ax=Q I=0 H=0 u=nil e="HANDLE_FISH"if c.X.onCatch then c.X.onCatch()end end local function dA()m=false l()z()a.Text="เริ่มทำงาน | เตรียมเบ็ด..."end local function hereStart()o()if J then m=false z()a.Text="ตกปลาอัตโนมัติ | ถือเบ็ดแล้วเริ่มตกเลย"end end local function toggleAuto()J=not J local spotOn=J and not HM bv.Text=spotOn and"AUTO FISH : ON"or"AUTO FISH : OFF"bv.BackgroundColor3=spotOn and Color3.fromRGB(22,150,135)or Color3.fromRGB(66,88,104)m=false hb.Text=(J and HM)and"ตกปลาอัตโนมัติ: ON"or"ตกปลาอัตโนมัติ"hb.BackgroundColor3=(J and HM)and Color3.fromRGB(22,150,135)or Color3.fromRGB(45,110,180)if not J then HM=false hb.Text="ตกปลาอัตโนมัติ"hb.BackgroundColor3=Color3.fromRGB(45,110,180)n()l()c.abort=true o()e="IDLE"a.Text="หยุดทำงาน"else c.abort=false c.lastEnd=-1e9 c.lastFuelEnd=-1e9 dA()if HM then e="IDLE"a.Text="ตกปลาอัตโนมัติ | ถือเบ็ด..."task.spawn(hereStart)elseif#c.waypoints>=2 then e="GOTO_SPOT"a.Text="เช็คว่าอยู่จุดตกปลาไหม..."end end
end bv.MouseButton1Click:Connect(function()HM=false toggleAuto()end)hb.MouseButton1Click:Connect(function()if J then toggleAuto()else HM=true toggleAuto()end end)local dumpAt=-1e9
local function bucketFull()local bc,cap=aO:GetAttribute("BucketCount"),aO:GetAttribute("BucketCap")if bc and cap then return bc>=cap end return(ds()[b.BUCKET_CAP]or 0)>=b.BUCKET_CAP end
c.X.priceOf=function(t)local best=nil for _,k in ipairs({"plain","price","show","value","sell","sellPrice","total"})do local v=tonumber(t[k])if v and(not best or v>best)then best=v end end return best end
-- ===== ทิ้งปลาที่ต่ำกว่าเกณฑ์ในเมนู "คัดปลา" ผ่านรีโมต (FishBucket:InvokeServer("Discard", {รหัสปลา})) =====
-- DISCARD_DRY=true  = แค่ดูว่าเจอปลากี่ตัว+บันทึก log ยังไม่ทิ้งจริง (ค่าเริ่มต้น เพื่อความปลอดภัย)
-- เมื่อ log ใน AutoFishSell_remote_log.txt ถูกต้องแล้ว ค่อยเปลี่ยนเป็น false
if b.DISCARD_REMOTE==nil then b.DISCARD_REMOTE=true end
b.DISCARD_DRY=false
c.X.fb=function()local f=c.X.fbr if f and f.Parent then return f end
for _,o in ipairs(game:GetService("ReplicatedStorage"):GetDescendants())do
if o.Name=="FishBucket"and o:IsA("RemoteFunction")then c.X.fbr=o return o end end return nil end
c.X.discardBucket=function(quiet) local function say(t)if not quiet then a.Text=t end end
local function lg(t)if not quiet then c.X.log(t)end end
if not b.DISCARD_REMOTE then return false end
local mn,mw=(c.PF and c.PF.on and c.PF.min)or 0,(c.PF and c.PF.on and c.PF.minW)or 0
if mn<=0 and mw<=0 then say("ทิ้งปลา: ยังไม่ได้เปิดคัดปลาหรือยังไม่ตั้งราคา (ไม่ทิ้งอะไร)")return true end
local fr=c.X.fb()
if not fr then lg("discard: ไม่เจอรีโมต FishBucket")say("ทิ้งปลา: ไม่เจอรีโมต (ไม่ทิ้ง)")return true end
local ok,q=pcall(fr.InvokeServer,fr,"List")
if not ok then lg("discard: Quote error "..tostring(q))say("ทิ้งปลา: ขอรายการปลาไม่ได้ (ดู log)")return true end
local items=type(q)=="table"and type(q.data)=="table"and q.data.items
c.X.bktStat=type(items)=="table"and(#items.." ตัว")or"อ่านไม่ได้"
if type(items)~="table"or#items==0 then
local dq=c.X.dump(q)lg("discard: ไม่เจอรายการปลา | "..dq)
if not quiet and setclipboard then pcall(setclipboard,"List FishBucket -> "..dq:sub(1,8000))say("ทิ้งปลา: ไม่เจอรายการปลา | คัดลอกคำตอบของเกมไว้แล้ว วางในแชทให้ผมดูได้เลย")else say("ทิ้งปลา: ไม่เจอรายการปลา (ถังว่าง หรือคำสั่งไม่ตรง)")end
return true end
c.X.checked=os.date("%X")
local ids,keep,dl={},0,{}
for _,it in ipairs(items)do
if type(it)=="table"and it.id then
local pr=c.X.priceOf(it)
local w=tonumber(it.weightKg)or tonumber(it.kg)or tonumber(it.weight)
if(pr and mn>0 and pr<mn)or(w and mw>0 and w<mw)then ids[#ids+1]=it.id dl[#dl+1]=tostring(it.species)..":"..tostring(pr)..":"..tostring(w)else keep=keep+1 end
end end
if b.DISCARD_DRY then
lg("discard DRY: จะทิ้ง "..#ids.." เก็บ "..keep.." | ราคาต่ำสุด "..mn.." น้ำหนักต่ำสุด "..mw.." | ตัวอย่างปลา "..c.X.dump(items[1]))
say("ทดสอบทิ้งปลา: จะทิ้ง "..#ids.." เก็บ "..keep.." (ยังไม่ทิ้งจริง)")
return true end
if #ids==0 then lg("discard: ไม่มีปลาที่ต่ำกว่าเกณฑ์ เก็บ "..keep.." | ตัวอย่างปลา "..c.X.dump(items[1]))say("ทิ้งปลา: ไม่มีปลาต่ำกว่าเกณฑ์ (เก็บ "..keep..")")return true end
c.X.log("discard รายการ(ถัง): "..table.concat(dl,", "))
local total=0
for i=1,#ids,20 do
local chunk={}for j=i,math.min(i+19,#ids)do chunk[#chunk+1]=ids[j]end
local ok2,r=pcall(fr.InvokeServer,fr,"Discard",chunk)
if ok2 and type(r)=="table"and r.ok~=false then total=total+#chunk
else c.X.log("discard ล้มเหลว: "..c.X.dump(r))break end
task.wait(0.2)
end
c.X.dropped=(c.X.dropped or 0)+total a.Text="ทิ้งปลาต่ำกว่าเกณฑ์แล้ว "..total.." ตัว | เก็บ "..keep
c.X.log("discard: ทิ้ง "..total.." เก็บ "..keep)
return true end
-- ปลาในลังบนเรือ: StoreView:InvokeServer("Boat") แล้ว InvokeServer("BoatDiscard",{รหัสปลา})
c.X.discardBoat=function(quiet)
local mn,mw=(c.PF and c.PF.on and c.PF.min)or 0,(c.PF and c.PF.on and c.PF.minW)or 0
if mn<=0 and mw<=0 then return end
local fr=c.X.svr
if not(fr and fr.Parent)then fr=nil for _,o in ipairs(game:GetService("ReplicatedStorage"):GetDescendants())do if o.Name=="StoreView"and o:IsA("RemoteFunction")then fr=o break end end c.X.svr=fr end
if not fr then c.X.boatStat="ไม่เจอรีโมต"return end
local ok,r=pcall(fr.InvokeServer,fr,"Boat")
local d=ok and type(r)=="table"and r.data
if type(d)~="table"then c.X.boatStat="อ่านไม่ได้"return end
if d.mine==false then c.X.boatStat="ไม่ใช่เรือเรา"return end
local ids,seen,count,dl={},{},0,{}
local function scan(t)if type(t)~="table"then return end
if t.id then if seen[t.id]then return end seen[t.id]=true count=count+1
local pr=c.X.priceOf(t)local w=tonumber(t.weightKg)
if(pr and mn>0 and pr<mn)or(w and mw>0 and w<mw)then ids[#ids+1]=t.id dl[#dl+1]=tostring(t.species)..":"..tostring(pr)..":"..tostring(w)end return end
for _,v in pairs(t)do scan(v)end end
scan(d.crates)scan(d.items)
c.X.boatStat=count.." ตัว"
if#ids==0 then if not quiet then task.wait(1.5)a.Text="ลัง: เจอ "..count.." ตัว | ไม่มีตัวต่ำกว่าเกณฑ์"end return end
c.X.log("discard รายการ(ลัง): "..table.concat(dl,", "))
local ok2,r2=pcall(fr.InvokeServer,fr,"BoatDiscard",ids)
if ok2 and type(r2)=="table"and r2.ok~=false then c.X.dropped=(c.X.dropped or 0)+#ids a.Text="ทิ้งปลาในลังต่ำกว่าเกณฑ์ "..#ids.." ตัว"c.X.log("boat discard "..#ids)
else c.X.log("boat discard ล้มเหลว: "..c.X.dump(r2))a.Text="ทิ้งปลาในลังไม่สำเร็จ: "..tostring(type(r2)=="table"and r2.key or r2)end end
c.X.swapPrices=function()if not c.CK.rel()then return nil end for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and c.CK.vis(v)then local tx=(v.Text:gsub("<[^>]+>",""):gsub(",",""))if tx:find("→",1,true)or tx:find("->",1,true)then local x,y=tx:match("(%d+)%D+(%d+)")x,y=tonumber(x),tonumber(y)if x and y and y>x then return x,y,v end end end end return nil end
c.X.bucketCount=function()local fr=c.X.fb()if not fr then return nil end local ok,q=pcall(fr.InvokeServer,fr,"List")if ok and type(q)=="table"and type(q.data)=="table"then if type(q.data.items)=="table"then return#q.data.items end return tonumber(q.data.count)end return nil end
c.X.discardFish=function(quiet)
if not c.X.boatBusy or os.clock()-c.X.boatBusy>8 then c.X.boatBusy=os.clock()
task.spawn(function()local ran2,err2=pcall(c.X.discardBoat,quiet)c.X.boatBusy=nil
if not ran2 then c.X.boatStat="ERR"c.X.log("boat ERR "..tostring(err2))if not quiet then a.Text="ลัง ERR: "..tostring(err2)end end end)end
local ran,res=pcall(c.X.discardBucket,quiet)
c.X.checked=os.date("%X")
if not ran then c.X.log("bucket ERR "..tostring(res))end
return ran and res end
-- ทิ้งเบื้องหลังต่อเนื่อง: ทั้งปลาที่ค้างในถังและปลาตัวใหม่ (ทำงานเมื่อเปิดคัดปลา + ปิดโหมดทดสอบ + AUTO FISH ทำงานอยู่)
c.X.onCatch=function()
if not(b.DISCARD_REMOTE and not b.DISCARD_DRY and c.PF and c.PF.on and((c.PF.min or 0)>0 or(c.PF.minW or 0)>0))then return end
if c.active or c.X.discBusy then return end
c.X.discBusy=true
task.spawn(function()task.wait(0.8)pcall(c.X.discardFish,true)c.X.discBusy=false end)end
task.delay(3,function()if c.X.onCatch then c.X.onCatch()end end)
local aJ0=aJ
aJ=function()
local r=aJ0()
if r and not c.active and b.DISCARD_REMOTE and not b.DISCARD_DRY and c.PF and c.PF.on and((c.PF.min or 0)>0 or(c.PF.minW or 0)>0)then
local w0=os.clock()
while c.X.discBusy and os.clock()-w0<2 do task.wait(0.1)end
if os.clock()-(c.X.preAt or-9)>3 then
c.X.preAt=os.clock()c.X.discBusy=true
pcall(c.X.discardFish,true)
c.X.discBusy=false task.wait(0.6)
end
r=aJ0()
end
return r end
b.DISCARD_POLL=b.DISCARD_POLL or 2
task.spawn(function()while bt.Parent do task.wait(b.DISCARD_POLL)
if c.X.discBusy and os.clock()-(c.X.busyAt or os.clock())>10 then c.X.discBusy=false end
if c.X.discBusy then c.X.busyAt=c.X.busyAt or os.clock()else c.X.busyAt=nil end
if e~="FISHING"and not c.X.discBusy and not c.X.spyOn and b.DISCARD_REMOTE and not b.DISCARD_DRY and c.PF and c.PF.on and((c.PF.min or 0)>0 or(c.PF.minW or 0)>0)then
c.X.discBusy=true local ran,err=pcall(c.X.discardFish,true)c.X.discBusy=false
if c.X.info then c.X.info.Text=c.X.pfText.."\n"..(ran and c.X.checked and("ตรวจ "..c.X.checked.." | ถัง "..(c.X.bktStat or"-").." | ลัง "..(c.X.boatStat or"-").." | ทิ้ง "..(c.X.dropped or 0))or"ตรวจถังไม่ได้")end
end end end)
-- เครื่องมือจับคำสั่งของเมนูถัง: เปิดแล้วเปิดเมนูถัง/ทิ้งปลา 1 ตัวด้วยมือ ผลจะถูกเขียนลง log
c.X.spyOn=false c.X.spyHooked=false c.X.spyN={}
c.X.spy=function(on)
c.X.spyOn=on if on then c.X.spyN={}c.X.spyBuf=""end
if not on or c.X.spyHooked then return on end
if not(hookmetamethod and getnamecallmethod)then a.Text="Executor นี้ไม่รองรับการจับคำสั่ง (ไม่มี hookmetamethod)"c.X.spyOn=false return false end
local old
local function note(self,m,args,res)pcall(function()
local act=type(args[1])=="string"and args[1]or""local key=self.Name.."/"..act
c.X.spyN[key]=(c.X.spyN[key]or 0)+1
if c.X.spyN[key]<=3 or act:find("Discard",1,true)then
local line="SPY "..m.." "..self:GetFullName().." args="..c.X.dump(args)..(res and(" -> "..c.X.dump(res))or"")
line=line:sub(1,2500)c.X.log(line)
c.X.spyBuf=(c.X.spyBuf or"")..line.."\n"
if#c.X.spyBuf>20000 then c.X.spyBuf=c.X.spyBuf:sub(-20000)end
if setclipboard then pcall(setclipboard,c.X.spyBuf)end
a.Text="จับคำสั่ง "..key.." แล้ว | คัดลอกไว้ให้ วางในแชทได้เลย"
end end)end
local fn=function(self,...)
local m=getnamecallmethod()
if c.X.spyOn and(m=="InvokeServer"or m=="FireServer")and typeof(self)=="Instance"and not(checkcaller and checkcaller())then
local args=table.pack(...)
if m=="FireServer"then task.defer(note,self,m,args)return old(self,...)end
local res=table.pack(old(self,...))
task.defer(note,self,m,args,res)
return table.unpack(res,1,res.n)
end
return old(self,...)
end
if newcclosure then fn=newcclosure(fn)end
c.X.spyHooked=pcall(function()old=hookmetamethod(game,"__namecall",fn)end)
if not c.X.spyHooked then c.X.spyOn=false end
return c.X.spyHooked end
local function dumpBucket()dumpAt=os.clock()if c.X.discardFish and c.X.discardFish()then return end local ch=aO.Character local hum=ch and ch:FindFirstChildOfClass("Humanoid")if not hum then return end
local function tx(v)return((v.Text or""):gsub("<[^>]+>",""))end
local function fd(pat,root)for _,v in ipairs((root or pg):GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)then local t=tx(v)if t:match(pat)then return v,t end end end return nil end
local function clk(g)if not(g and g.Parent)then return false end local gx,gy=ai(g)pcall(function()bu:SendMouseMoveEvent(gx,gy,game)end)pcall(function()bu:SendMouseButtonEvent(gx,gy,0,true,game,0)end)task.wait(0.06)pcall(function()bu:SendMouseButtonEvent(gx,gy,0,false,game,0)end)cJ()return true end
local function menuRoot()local l=fd("^%s*ถังปลา%s*%d+")if not l then return nil end local h=l while h.Parent and h.Parent~=pg do h=h.Parent end return h end
a.Text="ถังเต็ม | หยิบถังขึ้นมา..."if aE()then ae()task.wait(0.8)end
local tool=nil for _,tl in ipairs(aO.Backpack:GetChildren())do if tl:IsA("Tool")and(tl:GetAttribute("FishBucketItem")or tl.Name=="Fish bucket")then tool=tl break end end
if not tool then local ct2=ch:FindFirstChildOfClass("Tool")if ct2 and(ct2:GetAttribute("FishBucketItem")or ct2.Name=="Fish bucket")then tool=ct2 end end
if not tool then a.Text="ไม่พบถังปลาในกระเป๋า"return end
pcall(function()hum:EquipTool(tool)end)task.wait(1.0)
task.wait(0.5)local root=nil local t0=os.clock()
local function fireBtn(bt2)if not bt2 then return end
if bt2.Parent and k(bt2)then clk(bt2)task.wait(0.6)root=menuRoot()if root then return end end
for _,ev in ipairs({"Activated","MouseButton1Click","MouseButton1Down","MouseButton1Up"})do local sig=bt2[ev]
if getconnections then pcall(function()for _,cn2 in ipairs(getconnections(sig))do cn2:Fire()end end)end
if firesignal then pcall(firesignal,sig)end end
task.wait(0.6)root=menuRoot()end
while os.clock()-t0<5 and not root do
local sgb=pg:FindFirstChild("NS_BucketButton")local lbl=fd("^%s*ดูถัง%s*$")local btn2=nil
if lbl then local h=lbl while h and h~=pg do if h:IsA("GuiButton")then btn2=h break end h=h.Parent end if not btn2 then clk(lbl)task.wait(0.6)root=menuRoot()end end
if not root and not btn2 and sgb then for _,d3 in ipairs(sgb:GetDescendants())do if d3:IsA("GuiButton")then btn2=d3 break end end end
if not root then fireBtn(btn2)end
if not root then task.wait(0.3)end end
if not root then a.Text="เปิดเมนูถังไม่ได้"pcall(function()hum:UnequipTools()end)return end
task.wait(0.4)local card=nil
for _,v in ipairs(root:GetDescendants())do if v:IsA("TextLabel")and k(v)and tx(v):match("^%s*[%d,]+%s*$")then local sf=v:FindFirstAncestorOfClass("ScrollingFrame")if sf then local cd=v while cd.Parent and cd.Parent~=sf and not cd.Parent:FindFirstChildOfClass("UIGridLayout")do cd=cd.Parent end
local kg=false for _,d2 in ipairs(cd:GetDescendants())do if d2:IsA("TextLabel")and tx(d2):find("กก",1,true)then kg=true break end end if kg then card=cd break end end end end
local function fdAny(rt,has,needDigit,notHas)for _,v in ipairs(rt:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)then local t=tx(v)
if t:find(has,1,true)and(not needDigit or t:find("%d"))and(not notHas or not t:find(notHas,1,true))then return v,t end end end return nil end
local function waitFor(fn,sec)local t1=os.clock()while os.clock()-t1<sec do local r=fn()if r then return r end task.wait(0.15)end return nil end
local done=false local step="ไม่เจอการ์ดปลา"
if card then clk(card)task.wait(0.4)step="ไม่เจอปุ่ม ทิ้ง"local tb=waitFor(function()return fd("^%s*ทิ้ง%s*$",root)end,2)
if tb then clk(tb)task.wait(0.6)step="ไม่เจอปุ่ม เลือกทั้งหมด"local all=waitFor(function()return fdAny(root,"เลือกทั้งหมด")end,2)
if all then clk(all)task.wait(0.6)end step="ไม่เจอปุ่ม ทิ้ง N ตัว"local btn=waitFor(function()return fdAny(root,"ทิ้ง",true,"เลย")end,3)
if btn then clk(btn)task.wait(0.7)step="ไม่เจอปุ่ม ทิ้งเลย"local ok2=waitFor(function()return fdAny(pg,"ทิ้งเลย")end,3)
if ok2 then clk(ok2)task.wait(1)done=true else local cx=fdAny(pg,"ยกเลิก")if cx then clk(cx)end end end end end
a.Text=done and"ทิ้งปลาในถังหมดแล้ว | ตกปลาต่อ"or("ทิ้งปลาไม่สำเร็จ | "..step)
local closed=false for _,v in ipairs(root:GetDescendants())do if v:IsA("GuiButton")and k(v)then local t=v:IsA("TextButton")and tx(v)or""if t:match("^%s*[Xx×✕]%s*$")or v.Name:lower():find("close",1,true)then clk(v)closed=true break end end end
if not closed then pcall(function()bu:SendKeyEvent(true,Enum.KeyCode.Escape,false,game)task.wait(0.05)bu:SendKeyEvent(false,Enum.KeyCode.Escape,false,game)end)end
task.wait(0.5)pcall(function()hum:UnequipTools()end)task.wait(0.3)end
local function tick()if not J then if HM then HM=false hb.Text="ตกปลาอัตโนมัติ"hb.BackgroundColor3=Color3.fromRGB(45,110,180)end n()task.wait(0.1)return end local f=os.clock()local cz=cn()and not c.SK.on if c.SK.on then if c.SK.busy then a.Text="ข้ามมินิเกม | กำลังทำงาน..."n()return end if c.SK.nx then c.SK.nx=false c.castAt=os.clock()+1 z()return end if e=="FISHING"or e=="OPEN_MINIGAME"or e=="WAIT_TRACK"then n()l()m=false z()return end end if e=="FISHING"then local bM=dH()if cz then
m=true if bM and not HM and bM<cM then n()l()m=false e="STORE_ROD"a.Text="แรงปลาต่ำกว่า "..cM.." | เก็บเบ็ด"d=f else dM(bM or 0)end elseif m then n()l(
)d=f e="SUCCESS_WAIT"a.Text="มินิเกมจบแล้ว | รอ "..bH.." วินาที..."else n()l()a.Text="รอข้อมูลมินิเกม..."end elseif e=="SUCCESS_WAIT"then n(
)if f-d>=bH or(f-d>=0.2 and aE())then m=false aN()a.Text="ตรวจปลา..."end elseif e=="HANDLE_FISH"then n()if HM then if not aE()then c.X.sw0=nil c.X.swTry=nil z()return end if f-H<0.3 then return end H=f local so,sn,sl=c.X.swapPrices()if sl and(c.X.swTry or 0)<(b.SWAP_RETRY or 3)*2 then c.X.swTry=(c.X.swTry or 0)+1 a.Text="สลับ "..tostring(so).." → "..tostring(sn).." | กดสลับก่อน ("..c.X.swTry..")"eA(sl)task.wait(0.2)return end if I>=aL then a.Text="จัดการปลาไม่สำเร็จ | ปล่อยปลา"ae()z()return end I=I+1 local _w,pr=dV()local _bn,sw=dd()if c.PF.on and not(sw and not eb())and((pr and pr<c.PF.min)or(_w and _w<c.PF.minW))then a.Text="คัดออก (สลับไม่ได้): ราคา "..tostring(pr or"?").." น้ำหนัก "..tostring(_w or"?").." | ปล่อยปลา"ae()task.wait(0.1)return end if eb()then a.Text="ราคา "..tostring(pr or"?").." แต่สลับไม่ได้ | ปล่อยปลา"ae()task.wait(0.1)return end if sw then a.Text="ราคา "..tostring(pr or"?").." | กดสลับ"eA(sw)task.wait(0.2)return end if not c.X.sw0 then c.X.sw0=f end if f-c.X.sw0<b.SWAP_WAIT then a.Text="รอปุ่มสลับ... "..string.format("%.1f",b.SWAP_WAIT-(f-c.X.sw0))return end c.X.sw0=nil a.Text="ไม่มีปุ่มสลับ | ปล่อยปลา"ae()task.wait(0.1)return end if f-H<0.3 then return end H=f local aZ=aE()
if aZ and c.PF.on and I<aL then local pw,pr=dV()local _s0,sw0=dd()local _o2,_n2,_l2=c.X.swapPrices()if((pr and pr<c.PF.min)or(pw and pw<c.PF.minW))and not(sw0 and not eb())and not _l2 then I=I+1 a.Text="คัดออก: ราคา "..tostring(pr or"?").." น้ำหนัก "..tostring(pw or"?").." | ปล่อยปลา"ae()Q=os.clock()return end end
if aZ and aJ(
)then e="SELL_TRIP"a.Text="ลังและถังเต็ม | ไปขายปลา (ปลาในมือขายด้วย)"return end if u and not aZ then local p=u u=nil if p.idx and s[p.idx]then
if p.w then s[p.idx]={w=p.w,p=p.p}else table.remove(s,p.idx)end end end if not aZ then c.X.sw0=nil c.X.nc0=nil c.X.swF=0 if f-Q>=cD then a.Text="จัดการปลาเสร็จ"z()end return end
local P,bJ=dV()local ec=bE()local bN,aC=dd()if not aC and ec and ec>=bV and not eb()then aC=c.CK.swGeo()end if ec==0 then s={}end if u then local p=u u=nil local ew=false if P and p.w then ew=math.abs(P-p
.w)<=aj elseif(not P)and bN and p.tw then ew=math.abs(bN-p.tw)<=aj end if not ew then c.X.swF=0 end if ew then c.X.swF=(c.X.swF or 0)+1 if c.X.swF>b.SWAP_RETRY then a.Text="สลับไม่ได้ | ปล่อยปลา"ae()Q=os.clock()return end a.Text="สลับไม่ติด | ลองสลับใหม่ ("..c.X.swF.."/"..b.SWAP_RETRY..")" elseif
p.idx and s[p.idx]then if p.w then s[p.idx]={w=p.w,p=p.p}else table.remove(s,p.idx)end end end local noSw=eb()or(not aC and ec and ec>=bV)if noSw and(not P or P>=dw)then if not c.X.sw0 then c.X.sw0=f end if f-c.X.sw0<b.SWAP_WAIT then a.Text="รอปุ่มสลับขึ้นก่อน... "..string.format("%.1f",b.SWAP_WAIT-(f-c.X.sw0))return end end if not eb()then c.X.nc0=nil end if eb()and not aC then if not c.X.nc0 then c.X.nc0=f end if f-c.X.nc0<1 then a.Text="ยืนยัน: ไม่มีตัวที่ถูกกว่า..."return end if I>=aL then a.Text="ปล่อยไม่สำเร็จ | ข้ามไป"
z()return end I=I+1 a.Text="ไม่มีตัวที่ถูกกว่า | ปล่อยปลา"ae()Q=os.clock()ax=os.clock()task.wait(0.1)return end local bB=false if not P then
if aC or q("ผูกข้างเรือ",false)or f-ax>=aR then bB=true end end local eN=(P and P>=dw)or bB or aC~=nil if eN then if I>=aL then a.Text="จัดการไม่สำเร็จ | ปล่อยปลา"
ae()z()return end I=I+1 local dq="น้ำหนัก "..tostring(P or"?").." ราคา "..tostring(bJ or"?").." | ข้างเรือ "..tostring(ec or"?").." | สลับ "
..tostring(bN or(aC and"มี"or"ไม่มี"))local fy=(aC~=nil)or(ec and ec>=bV)if fy then if not aC then local sp2=nil for _,pp in ipairs(workspace:GetDescendants())do if pp:IsA("ProximityPrompt")and pp.Enabled and((pp.ActionText or"").." "..(pp.ObjectText or"")):find("สลับ",1,true)then sp2=pp break end end
if sp2 and fireproximityprompt then a.Text=dq.." | กดสลับ (ปุ่มบนเรือ)"pcall(fireproximityprompt,sp2)task.wait(0.8)else
local seen={}for _,v in ipairs(pg:GetDescendants())do if(v:IsA("TextLabel")or v:IsA("TextButton"))and k(v)and v.Text~=""and#seen<60 then seen[#seen+1]=(v.Text:gsub("<[^>]+>",""))end end
if setclipboard then pcall(setclipboard,"ไม่เจอปุ่มสลับ: "..dq.." || "..table.concat(seen," ; "))end a.Text="ไม่เจอปุ่มสลับ | ปล่อยปลา (คัดลอกข้อมูลไว้แล้ว)"ae()end else local idx=bN
and cW(bN)c.X.sw0=nil a.Text=dq..
" | สลับก่อน (มีปุ่มสลับ)"u={w=P,p=bJ,idx=idx,tw=bN}eA(aC)task.wait(0.2)end else a.Text=dq.." | ผูกข้างเรือ"if eq()then if P then table.insert(
s,{w=P,p=bJ})while#s>bV do table.remove(s,1)end end else a.Text=dq.." | ไม่พบปุ่มผูก"end end Q=os.clock()task.wait(0.1)elseif f-ax>=aR then a
.Text="ปลาเบา | ไปโยนต่อ"z()end elseif e=="ENSURE_ROD"then n()if f<(c.castAt or 0)then return end if f-H<0.3 then return end H=f if cz then m=true l()e="FISHING"a.Text="พบมินิเกม | เริ่ม Auto Fish"
elseif bR()and not c.SK.on then e="OPEN_MINIGAME"d=f a.Text="ปลากินเบ็ดแล้ว!"elseif HM and c.PF and c.PF.on and((c.PF.min or 0)>0 or(c.PF.minW or 0)>0)and not aE()and os.clock()-dumpAt>15 and bucketFull()then e="DUMP_BUCKET"a.Text="ถังเต็ม | ทิ้งปลาในถัง"elseif not HM and aJ()then e="SELL_TRIP"a.Text="ลังและถังเต็ม | ไปขายปลา"elseif aE()then aN(
)a.Text="ยังถือปลาอยู่ | จัดการปลา"elseif b.AUTO_FUEL and not HM and#c.fuelPoints>=1 and os.clock()-c.lastFuelEnd>=b.FUEL_COOLDOWN and et(
)then e="FUEL_TRIP"a.Text="น้ำมันเหลือน้อย | ไปเติมน้ำมัน"elseif not HM and aJ()then e="SELL_TRIP"a.Text="ลังและข้างเรือเต็ม | ไปขายปลา"elseif t()and not
c.active then local hh=y()if hh then hh.Sit=false hh.Jump=true end d=f+1 a.Text="ลงจากที่นั่งก่อนตกปลา"elseif not dg()and aI<2 then if aI==0 or f-d>=1 then if cb()then aI=aI+1 d=f a.Text="ถือเบ็ด..."else a.Text="ไม่พบช่องเบ็ด"end end else e="RECAST"d=f end elseif e=="DUMP_BUCKET"then n()dumpBucket()if J then m=false z()end elseif e=="GOTO_SPOT"then n()gt()if J then m=false z()end elseif e=="SELL_TRIP"then n()if HM then toggleAuto()a.Text="เต็มแล้ว | หยุดตกปลา (ปุ่มนี้ไม่ขับไปขายเอง)"else cm(
)if J then m=false z()end end elseif e=="FUEL_TRIP"then n()ct()if J then m=false z()end elseif e=="RECAST"then n()if cz then m=true l()e="FISHING"
a.Text="พบมินิเกม | เริ่ม Auto Fish"elseif f-d>=V and f-H>=0.15 then H=f if aE()then aN()a.Text="ยังถือปลาอยู่ | จัดการปลา"elseif not HM and aJ()then e=
"SELL_TRIP"a.Text="เต็มแล้ว | ไปขายปลา"elseif(fC()or true)and cC()then e="WAIT_BITE"d=f a.Text="โยนเบ็ดแล้ว | รอปลากิน..."end end elseif e=="STORE_ROD"then if
f-d>=V then if cb()then e="EQUIP_ROD"d=f a.Text="เก็บเบ็ดแล้ว"else a.Text="ไม่พบช่องเบ็ด"end end elseif e=="EQUIP_ROD"then if f-d>=0.5 then if
cb()then e="CAST_ROD"d=f a.Text="ถือเบ็ดแล้ว"else a.Text="ไม่พบช่องเบ็ด"end end elseif e=="CAST_ROD"then if f-d>=V and(fC()or true)and cC()then e="WAIT_BITE"
d=f a.Text="โยนเบ็ดแล้ว | รอปลากิน..."end elseif e=="WAIT_BITE"then n()if cz then m=true l()e="FISHING"a.Text="พบมินิเกม | เริ่ม Auto Fish"elseif
bR()and not c.SK.on then e="OPEN_MINIGAME"d=f a.Text="ปลากินเบ็ดแล้ว!"elseif f-d>=3 and f-H>=1 and not HM and(function()H=f return aJ()end)()then e="SELL_TRIP"a.Text="เต็มแล้ว | ไปขายปลา"
elseif f-d>=1.5 and not dg()then z()a.Text="เบ็ดไม่ได้อยู่ในมือ (ถูกเก็บ) | ถือเบ็ดแล้วโยนใหม่"
elseif f-d>=bO then if dg()then e="STORE_ROD"d=f a.Text="รอปลาเกิน "..bO.." วิ | เก็บเบ็ด-ถือใหม่-โยนใหม่"else z()a.Text="รอปลาเกิน "..bO.." วิ | ถือเบ็ดแล้วโยนใหม่"end end elseif e=="OPEN_MINIGAME"then if f-d>=0.1 then cC()e="WAIT_TRACK"d=f a.Text
="กดเปิดมินิเกมแล้ว..."end elseif e=="WAIT_TRACK"then n()if cz then m=true l()e="FISHING"a.Text="พบมินิเกม | เริ่ม Auto Fish"elseif f-d>=8 then
z()end end end task.spawn(function()while bt.Parent do local ok,cN=pcall(tick)if not ok then warn("AUTO FISH ERROR:",cN)a.Text="ERR: "..tostring(
cN)task.wait(0.5)end task.wait(em)end n()o()K(false)end)if cZ then a.Text="โหลดจุดที่เซฟไว้แล้ว: ขาย "..#c.waypoints.." จุด, เติม "..#c.fuelPoints
.." จุด"end

task.spawn(function()
local skK=c.SK local RS=game:GetService("ReplicatedStorage")
local skR=RS:WaitForChild("Remotes",10)local oks,skS=pcall(function()return require(RS.Shared.ReelSim)end)
local function skRun(p,ub,dn,L,md)local s2=skS.new(p)local mt=skS.maxSteps(p)local T,h,px,last={},false,nil,-99
for i=1,100000 do local zs=p.v2 and s2.zs or p.zoneSize local ct=s2.zonePos+zs*0.5 local y=p.v2 and s2.shown or s2.fishPos
local vy=px and(y-px)or 0 px=y local yy=y+vy*L local w=h
if ct+ub<yy then w=true elseif yy<ct-dn then w=false end
if p.waitFirst and s2.steps==0 then w=true end
if w~=h and s2.steps>0 and s2.steps-last<md then w=h end
if w~=h and#T<skS.MAX_TOGGLES then h=w T[#T+1]=s2.steps last=s2.steps end
skS.step(s2,h)
if s2.broken then return false elseif s2.progress>=1 then return true,T,s2.steps elseif not(s2.progress>0 and mt>s2.steps)then return false end
end return false end
-- ค้นหาละเอียด (ใช้เมื่อสูตรเร็วคำนวณไม่ชนะ) เก็บหลายทางเลือกพร้อมกันแล้วตัดทางที่สายขาดทิ้ง
local function skCopy(v,seen)
if type(v)~="table"then if typeof(v)=="Random"then return v:Clone()end return v end
if seen[v]then return seen[v]end local o={}seen[v]=o
for k,x in pairs(v)do o[k]=skCopy(x,seen)end
return setmetatable(o,getmetatable(v))end
local function skCheck(p,T)local s2=skS.new(p)local mt=skS.maxSteps(p)local h,j=false,1
while true do if T[j]==s2.steps then h=not h j=j+1 end local before=s2.steps skS.step(s2,h)
if s2.broken then return false elseif s2.progress>=1 then return true,s2.steps elseif not(s2.progress>0 and mt>s2.steps)or s2.steps<=before then return false end end end
local function skBeam(p,D,width,limit)
local mt=skS.maxSteps(p)local t0=os.clock()local ty=t0
local beam={{s=skS.new(p),h=false,T=nil,n=0}}
while#beam>0 and os.clock()-t0<limit do
local cells={}
for _,node in ipairs(beam)do
for c2=1,2 do local h=c2==1
local n=node.n+(h~=node.h and 1 or 0)
if n<=skS.MAX_TOGGLES then
local s2=skCopy(node.s,{[p]=p})local T=node.T
if h~=node.h then T={at=s2.steps,prev=T}end
local alive,won=true,false
for _=1,D do skS.step(s2,h)
if s2.broken then alive=false break elseif s2.progress>=1 then won=true break elseif not(s2.progress>0 and mt>s2.steps)then alive=false break end end
if won then local list={}while T do table.insert(list,1,T.at)T=T.prev end
local good,ns=skCheck(p,list)if good then return true,list,ns end alive=false end
if alive then
local zs=p.v2 and s2.zs or p.zoneSize local y=p.v2 and s2.shown or s2.fishPos
local gap=math.abs(s2.zonePos+zs*0.5-y)
local score=s2.progress-gap*0.3-n*0.0002
local key=(h and"1"or"0")..":"..math.floor(s2.zonePos*30)..":"..math.floor(s2.progress*30)
local old=cells[key]
if not old or score>old.score then cells[key]={s=s2,h=h,T=T,n=n,score=score}end
end end end
if os.clock()-ty>0.03 then task.wait()ty=os.clock()end
end
beam={}for _,v in pairs(cells)do beam[#beam+1]=v end
table.sort(beam,function(x,y)return x.score>y.score end)
for i=#beam,width+1,-1 do beam[i]=nil end
end
return false end
local function skSolve(p)
local best,bT,bn local function tr(ub,dn,L,md)local ok,T,ns=skRun(p,ub,dn,L,md)if ok and(not bn or ns<bn)then best,bT,bn=true,T,ns end end
for _,v in ipairs({0.015,0,0.03,0.06,0.1})do tr(v,v,0,0)end
local t0=os.clock()local rn=Random.new()
for i=1,800 do if os.clock()-t0>(best and 0.3 or 0.6)then break end
tr(rn:NextNumber(0,0.12),rn:NextNumber(0,0.12),rn:NextNumber(0,25),rn:NextInteger(0,8))
if i%15==0 then task.wait()end end
if best then return true,bT,bn end
a.Text="ข้ามมินิเกม: ปลาแรง คำนวณละเอียด..."
for _,cfg in ipairs({{6,80,1.2},{4,250,3},{2,500,4}})do local ran,ok,T,ns=pcall(skBeam,p,cfg[1],cfg[2],cfg[3])if not ran then c.X.log("beam ERR "..tostring(ok))break end if ok then return true,T,ns end end
return false,{},skS.maxSteps(p)end
local function skF(id)local th=os.clock()local h=skR.HookFish:InvokeServer(id)
if not(type(h)=="table"and h.ok)then a.Text="ข้ามมินิเกม: hook "..tostring(type(h)=="table"and h.key or h)return end
local hooked=os.clock()local ok2,T,ns=skSolve(h.args.params)
if not ok2 then a.Text="ข้ามมินิเกม: คำนวณแพ้ (แรงดึง "..tostring(h.args.params.pullKg).." กก.) ปล่อยปลา"skR.MinigameResult:InvokeServer(id,false,{},ns,nil)return end
local need=ns*skS.STEP+0.25+math.random()*0.25 -- รอเท่าเวลาเล่นจริงของปลาตัวนี้ (ส่งก่อนนั้นเกมตีเป็นปลาหลุด)
while os.clock()-hooked<need do if not(skK.on and J)then return end a.Text=string.format("ข้ามมินิเกม: รอดึง %.1f วิ",need-(os.clock()-hooked))task.wait(0.1)end
local r=skR.MinigameResult:InvokeServer(id,true,T,ns,nil)
local fi=type(r)=="table"and r.args and r.args.fish
a.Text="ข้ามมินิเกม "..(type(r)=="table"and tostring(r.key)or"?")..string.format(" %.1fs",ns*skS.STEP)..(fi and(" "..tostring(fi.species).." "..tostring(fi.weightKg).." กก.")or"")
if fi and r.args.great then pcall(function()skR.GreatCatchChoice:InvokeServer(fi.id,"Keep",math.floor(fi.weightKg*21.45))end)end if c.X.onCatch then c.X.onCatch()end end
skR.FishingEvent.OnClientEvent:Connect(function(k,dd)
if not J or type(dd)~="table"then return end
if not skK.on then
if k=="Bite"and(e=="WAIT_BITE"or e=="ENSURE_ROD")then e="OPEN_MINIGAME"d=os.clock()a.Text="ปลากินเบ็ดแล้ว! (สัญญาณเกม)"end
return end
if k=="Bite"then if skK.busy then return end skK.busy=true
task.spawn(function()local ok3,er=pcall(skF,dd.castId)if not ok3 then a.Text="ข้ามมินิเกม ERR "..tostring(er)end skK.busy=false skK.nx=true end)
elseif k=="Lost"and not skK.busy then skK.nx=true end end)
local skb=aw("ข้ามมินิเกม",113,290,104,30,Color3.fromRGB(66,88,104))skb.TextSize=11 skb.TextWrapped=true al(skb,"ข้ามมินิเกม",false)
skK.on=false al(skb,"ข้ามมินิเกม",false)
skb.MouseButton1Click:Connect(function()
if not skK.on and not(skR and oks and skS)then a.Text="ข้ามมินิเกมไม่ได้: โหลด ReelSim ไม่สำเร็จ"return end
skK.on=not skK.on skK.busy=false skK.nx=false al(skb,"ข้ามมินิเกม",skK.on)
if skK.on then n()l()m=false a.Text="ข้ามมินิเกม ON | ปิดตามปลาแล้ว"if not J then HM=false toggleAuto()end
else a.Text="ข้ามมินิเกม OFF | กลับไปตามปลา"end end)
end)
-- กันตัวละครค้างกลางอากาศ: ปลดล็อกเรือ + ปลดสถานะค้าง (ไม่ยุ่งกับฟังก์ชันอื่น)
task.spawn(function()
local stuck=0
while bt.Parent do
task.wait(0.5)
local h,x=y()
if not(h and x)then stuck=0
else
local seated=t()~=nil
if c.hold and not J then c.hold=nil end
if c.hold and not c.active and not seated and h.MoveDirection.Magnitude>0.1 then c.hold=nil end
if c.active or c.abort or seated then stuck=0
else
local st=h:GetState()
local air=h.FloorMaterial==Enum.Material.Air and st~=Enum.HumanoidStateType.Swimming and st~=Enum.HumanoidStateType.Climbing
local slow=x.AssemblyLinearVelocity.Magnitude<0.5
if(air and slow)or x.Anchored or h.PlatformStand or(st==Enum.HumanoidStateType.Seated and h.SeatPart==nil)then stuck=stuck+0.5 else stuck=0 end
if stuck>=2 then
stuck=0
c.hold=nil
pcall(K,false)
for _,w in ipairs(x:GetChildren())do if w:IsA("Weld")and w.Name=="SeatWeld"then w:Destroy()end end
h.PlatformStand=false h.Sit=false x.Anchored=false
x.AssemblyLinearVelocity=Vector3.new(0,-4,0)
x.CFrame=x.CFrame+Vector3.new(0,1.5,0)
h:ChangeState(Enum.HumanoidStateType.GettingUp)
a.Text="แก้ตัวละครค้าง | ปล่อยล็อกเรือแล้ว"
end
end
end
end
end)
-- เปิด AUTO FISH อัตโนมัติทุกครั้งที่รันสคริปต์
task.delay(1,function()if bt.Parent and not J then toggleAuto()end end)
