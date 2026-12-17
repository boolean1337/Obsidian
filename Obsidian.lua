-- Obsidian UI 2.0-alpha.3 | library
local Library = {Version = "2.0-alpha.3"}
local windows = {}
local plugins = {}
local themes = {Dark=0, Graphite=12, Black=-12}
Library.Theme='Dark'
function Library:SetTheme(name) assert(themes[name]~=nil,'Unknown theme'); self.Theme=name end
function Library:RegisterPlugin(name,init) assert(type(init)=='function','Expected initializer'); assert(not plugins[name],'Plugin already registered'); local result=init(self); plugins[name]=result or true; return result end
function Library:GetPlugin(name) return plugins[name] end
function Library:RemovePlugin(name) local p=plugins[name]; if type(p)=='table' and type(p.Destroy)=='function' then p:Destroy() end; plugins[name]=nil end
local serial, top = 0, 100
function Library:CreateWindow(options)
options = options or {}
local Players = game:GetService('Players')
local UIS = game:GetService('UserInputService')
local TS = game:GetService('TweenService')
local RS = game:GetService('RunService')
local parent = Players.LocalPlayer:WaitForChild('PlayerGui')
if type(gethui) == 'function' then local ok,p = pcall(gethui); if ok and p then parent=p end end
if serial==0 then for _,child in ipairs(parent:GetChildren()) do if child:IsA('ScreenGui') and (child.Name=='ObsidianUI' or child.Name:match('^ObsidianUI_')) then child:Destroy() end end end
serial+=1; top+=1
local id=serial
local dimensions=options.Size or Vector2.new(560,390)
local ww,wh=math.max(420,dimensions.X),math.max(300,dimensions.Y)
local function c(n) local v=math.clamp(n+(n<100 and (themes[options.Theme or Library.Theme] or 0) or 0),0,255); return Color3.fromRGB(v,v,v) end
local function new(class,p,props)
 local o=Instance.new(class); for k,v in pairs(props or {}) do o[k]=v end; o.Parent=p; return o
end
local function round(o,r)
 local corner=o:FindFirstChildOfClass('UICorner') or new('UICorner',o)
 corner.CornerRadius=typeof(r)=='UDim' and r or UDim.new(0,r)
end
local function tween(o,t,props) TS:Create(o,TweenInfo.new(t,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),props):Play() end
local function frame(p,size,pos,color) return new('Frame',p,{Size=size,Position=pos,BackgroundColor3=color,BorderSizePixel=0}) end
local function text(p,s,size,pos,n,color,bold)
 return new('TextLabel',p,{BackgroundTransparency=1,Size=size,Position=pos,Text=s,TextSize=n,TextColor3=color,Font=bold and Enum.Font.GothamMedium or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})
end
local function button(p,s,size,pos,bg,fg)
 local b=new('TextButton',p,{Size=size,Position=pos,BackgroundColor3=bg,BorderSizePixel=0,AutoButtonColor=false,Text=s,TextSize=13,Font=Enum.Font.GothamMedium,TextColor3=fg}); round(b,6); return b
end
local gui=new('ScreenGui',parent,{Name='ObsidianUI_'..id,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=top,ZIndexBehavior=Enum.ZIndexBehavior.Global})
local connections={}; local function bind(signal,fn) local x=signal:Connect(fn); table.insert(connections,x); return x end
local window=frame(gui,UDim2.fromOffset(ww,wh),UDim2.fromScale(.5,.5),c(25)); window.AnchorPoint=Vector2.new(.5,.5); round(window,14); window.ClipsDescendants=true
local scale=new('UIScale',window,{Scale=1})
local header=frame(window,UDim2.new(1,0,0,48),UDim2.fromOffset(0,0),c(25))
round(header,14)
frame(header,UDim2.new(1,0,0,24),UDim2.fromOffset(0,24),c(25))
text(header,options.Title or 'Obsidian',UDim2.new(1,-110,1,0),UDim2.fromOffset(18,0),15,c(237),true)
local function control(label,offset)
 local b=button(header,label,UDim2.fromOffset(34,30),UDim2.new(1,offset,0,9),c(25),c(150))
 b.MouseEnter:Connect(function() tween(b,.15,{BackgroundColor3=c(38),TextColor3=c(235)}) end)
 b.MouseLeave:Connect(function() tween(b,.15,{BackgroundColor3=c(25),TextColor3=c(150)}) end)
 return b
end
local minimize=control('_',-82)
local close=control('X',-44)
close.Activated:Connect(function() gui:Destroy() end)
local side=frame(window,UDim2.new(0,140,1,-48),UDim2.fromOffset(0,48),c(25))
round(side,14)
frame(side,UDim2.new(1,0,0,20),UDim2.new(),c(25))
frame(side,UDim2.new(0,20,1,0),UDim2.new(1,-20,0,0),c(25))
local content=frame(window,UDim2.new(1,-140,1,-48),UDim2.fromOffset(140,48),c(20)); content.ClipsDescendants=true; round(content,14)
local nav=new('ScrollingFrame',side,{Size=UDim2.new(1,0,1,-24),Position=UDim2.fromOffset(0,12),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y})
local tabs={}; local active
local function tab(name,description)
 local index=#tabs
 local b=button(nav,name,UDim2.new(1,-20,0,36),UDim2.fromOffset(10,index*44),c(25),c(145)); b.TextXAlignment=Enum.TextXAlignment.Left; new('UIPadding',b,{PaddingLeft=UDim.new(0,14)})
 local marker=frame(b,UDim2.fromOffset(2,18),UDim2.fromOffset(-14,9),c(220)); round(marker,1); marker.Visible=false
 local page=new('ScrollingFrame',content,{Size=UDim2.new(1,-36,1,-32),Position=UDim2.fromOffset(18,16),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=c(75),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false,ScrollingDirection=Enum.ScrollingDirection.Y})
 new('UIListLayout',page,{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder}); new('UIPadding',page,{PaddingRight=UDim.new(0,8),PaddingBottom=UDim.new(0,8)})
 local heading=frame(page,UDim2.new(1,0,0,46),UDim2.new(),c(20)); heading.BackgroundTransparency=1; text(heading,name,UDim2.new(1,0,0,23),UDim2.new(),18,c(238),true); text(heading,description,UDim2.new(1,0,0,18),UDim2.fromOffset(0,25),11,c(135))
 local entry={button=b,page=page,marker=marker}; table.insert(tabs,entry)
 local function selectTab()
  if active==entry then return end
  for _,v in ipairs(tabs) do v.page.Visible=v==entry; v.marker.Visible=v==entry; tween(v.button,.18,{BackgroundColor3=v==entry and c(40) or c(25),TextColor3=v==entry and c(238) or c(145)}) end
  active=entry; page.Position=UDim2.fromOffset(24,16); tween(page,.22,{Position=UDim2.fromOffset(18,16)})
 end
 b.Activated:Connect(selectTab); b.MouseEnter:Connect(function() if active~=entry then tween(b,.15,{BackgroundColor3=c(32)}) end end); b.MouseLeave:Connect(function() if active~=entry then tween(b,.15,{BackgroundColor3=c(25)}) end end)
 if not active then selectTab() end
 return page
end
local function row(p,h,separator)
 local r=frame(p,UDim2.new(1,0,0,h),UDim2.new(),c(20)); r.LayoutOrder=#p:GetChildren(); r.BackgroundTransparency=1
 if separator then frame(r,UDim2.new(1,0,0,1),UDim2.new(0,0,1,-1),c(37)) end
 return r
end
local function toggle(p,name,value,callback)
 local r=row(p,44,true); text(r,name,UDim2.new(1,-65,1,-1),UDim2.new(),13,c(222))
 local b=button(r,'',UDim2.fromOffset(48,26),UDim2.new(1,-48,.5,-13),value and c(214) or c(55),c(20)); round(b,UDim.new(.5,0))
 local knob=frame(b,UDim2.fromOffset(18,18),UDim2.new(value and 1 or 0,value and -13 or 13,.5,0),value and c(36) or c(160)); knob.AnchorPoint=Vector2.new(.5,.5); round(knob,UDim.new(.5,0))
 local function draw() tween(b,.22,{BackgroundColor3=value and c(214) or c(55)}); tween(knob,.22,{Position=UDim2.new(value and 1 or 0,value and -13 or 13,.5,0),BackgroundColor3=value and c(36) or c(160)}) end
 local handle={}
 function handle:Set(v) v=v==true; if value==v then return end; value=v; draw(); callback(value) end
 function handle:Get() return value end
 b.Activated:Connect(function() handle:Set(not value) end)
 return handle
end
local sliderInput,sliderUpdate
local function slider(p,name,min,max,value,callback)
 local r=row(p,64,true); text(r,name,UDim2.new(1,-60,0,22),UDim2.new(),13,c(222))
 local number=text(r,tostring(value),UDim2.fromOffset(60,22),UDim2.new(1,-60,0,0),12,c(160)); number.TextXAlignment=Enum.TextXAlignment.Right
 local hit=button(r,'',UDim2.new(1,0,0,30),UDim2.fromOffset(0,24),c(20),c(20)); hit.BackgroundTransparency=1
 local track=frame(hit,UDim2.new(1,-12,0,4),UDim2.new(0,6,.5,-2),c(48)); round(track,2)
 local fill=frame(track,UDim2.fromScale((value-min)/(max-min),1),UDim2.new(),c(210)); round(fill,2)
 local knob=frame(track,UDim2.fromOffset(12,12),UDim2.fromScale((value-min)/(max-min),.5),c(230)); knob.AnchorPoint=Vector2.new(.5,.5); round(knob,6)
 local function update(x) local a=math.clamp((x-track.AbsolutePosition.X)/math.max(track.AbsoluteSize.X,1),0,1); local v=math.round(min+a*(max-min)); a=(v-min)/(max-min); tween(fill,.09,{Size=UDim2.fromScale(a,1)}); tween(knob,.09,{Position=UDim2.fromScale(a,.5)}); if v~=value then value=v; number.Text=tostring(v); callback(v) end end
 hit.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sliderInput=i; sliderUpdate=update; update(i.Position.X) end end)
end
local function textbox(p,name,placeholder,callback)
 local r=row(p,48,true); text(r,name,UDim2.new(.45,0,1,0),UDim2.new(),13,c(222))
 local b=new('TextBox',r,{Size=UDim2.new(.55,0,0,32),Position=UDim2.new(.45,0,.5,-16),BackgroundColor3=c(36),BorderSizePixel=0,Text='',PlaceholderText=placeholder,PlaceholderColor3=c(120),TextColor3=c(230),TextSize=12,Font=Enum.Font.Gotham,ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left}); round(b,6); new('UIPadding',b,{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)})
 b.Focused:Connect(function() tween(b,.18,{BackgroundColor3=c(49)}) end); b.FocusLost:Connect(function() tween(b,.18,{BackgroundColor3=c(36)}); callback(b.Text) end)
end
local function action(p,name,callback)
 local r=row(p,40,false); local b=button(r,name,UDim2.new(1,0,0,34),UDim2.fromOffset(0,3),c(220),c(20))
 b.MouseEnter:Connect(function() tween(b,.15,{BackgroundColor3=c(240)}) end); b.MouseLeave:Connect(function() tween(b,.15,{BackgroundColor3=c(220)}) end)
 b.MouseButton1Down:Connect(function() tween(b,.08,{BackgroundColor3=c(175)}) end); b.MouseButton1Up:Connect(function() tween(b,.15,{BackgroundColor3=c(220)}) end); b.Activated:Connect(callback)
end
local target=options.Position or Vector2.new((id-1)*24,(id-1)*24); local current=target; local dragInput,dragStart,dragOrigin
local smooth=true
local drag=frame(header,UDim2.new(1,-90,1,0),UDim2.new(),c(25)); drag.BackgroundTransparency=1; drag.Active=true
 drag.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then top+=1; gui.DisplayOrder=top; dragInput=i; dragStart=Vector2.new(i.Position.X,i.Position.Y); dragOrigin=target end end)
bind(UIS.InputChanged,function(i)
 if sliderInput and (i==sliderInput or (sliderInput.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then sliderUpdate(i.Position.X) end
 if dragInput and (i==dragInput or (dragInput.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then target=dragOrigin+Vector2.new(i.Position.X,i.Position.Y)-dragStart end
end)
bind(UIS.InputEnded,function(i) if i==dragInput then dragInput=nil end; if i==sliderInput then sliderInput=nil; sliderUpdate=nil end end)
bind(UIS.InputBegan,function(i,processed) if options.Hotkey~=false and not processed and not UIS:GetFocusedTextBox() and (i.KeyCode==Enum.KeyCode.RightShift or i.KeyCode==Enum.KeyCode.Insert) then window.Visible=not window.Visible; dragInput=nil; sliderInput=nil end end)
bind(RS.RenderStepped,function(dt)
 local cam=workspace.CurrentCamera; if not cam then return end; local v=cam.ViewportSize
 scale.Scale=math.min(1,math.max(.1,math.min((v.X-24)/ww,(v.Y-24)/wh)))
 local x=math.max(0,(v.X-ww*scale.Scale)/2-8); local y=math.max(0,(v.Y-wh*scale.Scale)/2-8)
 target=Vector2.new(math.clamp(target.X,-x,x),math.clamp(target.Y,-y,y)); current=current:Lerp(target,smooth and 1-math.exp(-24*dt) or 1); window.Position=UDim2.new(.5,current.X,.5,current.Y)
end)
local function hide()
 window.Visible=false; dragInput=nil; sliderInput=nil; sliderUpdate=nil
end
minimize.Activated:Connect(hide)
gui.Destroying:Connect(function() for _,connection in ipairs(connections) do connection:Disconnect() end end)
local api={}
windows[id]=api
 gui.Destroying:Connect(function() windows[id]=nil end)
local activeItems={}
local arrayEnabled=true
local overlay=frame(gui,UDim2.fromOffset(240,400),UDim2.new(1,-12,0,12),c(20)); overlay.AnchorPoint=Vector2.new(1,0); overlay.BackgroundTransparency=1
local layout=new('UIListLayout',overlay,{HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder})
local function refreshArray()
 local names={}; for name,on in pairs(activeItems) do if on then table.insert(names,name) end end
 local measure=game:GetService('TextService')
 local function width(name) return measure:GetTextSize(name,13,Enum.Font.GothamMedium,Vector2.new(1000,30)).X end
 table.sort(names,function(a,b) if width(a)==width(b) then return a<b end return width(a)>width(b) end)
 for _,child in ipairs(overlay:GetChildren()) do if child:IsA('TextLabel') then child:Destroy() end end
 for i,name in ipairs(names) do
  local item=text(overlay,name,UDim2.fromOffset(width(name)+24,26),UDim2.new(),13,c(230),true); item.BackgroundColor3=c(20); item.BackgroundTransparency=0; item.TextXAlignment=Enum.TextXAlignment.Center; item.LayoutOrder=i; round(item,5)
 end
end
function api:ArrayList(o) overlay.Visible=not o or o.Enabled~=false; return {SetVisible=function(_,v) overlay.Visible=v end,Set=function(_,name,v) activeItems[name]=v; refreshArray() end} end
local watermark=text(gui,'',UDim2.fromOffset(260,30),UDim2.fromOffset(12,12),13,c(230),true); watermark.BackgroundColor3=c(20); watermark.BackgroundTransparency=0; watermark.TextXAlignment=Enum.TextXAlignment.Center; round(watermark,6); watermark.Visible=false
local wmTitle='Obsidian'; local elapsed,frames=0,0
bind(RS.RenderStepped,function(dt)
 elapsed+=dt; frames+=1
 if elapsed>=.5 then
  local fps=math.round(frames/elapsed); elapsed=0; frames=0
  local ok,ping=pcall(function() return Players.LocalPlayer:GetNetworkPing()*1000 end)
  watermark.Text=wmTitle..'   '..fps..' FPS   '..(ok and math.round(ping)..' ms' or 'Ping unavailable')..'   '..Library.Version
 end
end)
function api:Watermark(o) o=o or {}; wmTitle=o.Title or 'Obsidian'; watermark.Visible=o.Enabled~=false; return {SetVisible=function(_,v) watermark.Visible=v end} end
local capture
local keys={}
local function inputKey(i) if i.UserInputType==Enum.UserInputType.Keyboard then return i.KeyCode end; if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.MouseButton2 or i.UserInputType==Enum.UserInputType.MouseButton3 then return i.UserInputType end end
bind(UIS.InputBegan,function(i,processed)
 local key=inputKey(i); if not key then return end
 if capture then if key==Enum.KeyCode.Escape then capture(nil) elseif key~=Enum.KeyCode.RightShift and key~=Enum.KeyCode.Insert then capture(key) end; return end
 if processed or UIS:GetFocusedTextBox() then return end
 for _,k in ipairs(keys) do if k.key==key and k.mode~='Always' then if k.mode=='Hold' then k.held=true; k.set(true) else k.set(not k.get()) end end end
end)
bind(UIS.InputEnded,function(i) local key=inputKey(i); for _,k in ipairs(keys) do if k.held and k.key==key then k.held=false; k.set(false) end end end)
bind(UIS.WindowFocusReleased,function() for _,k in ipairs(keys) do if k.held then k.held=false; k.set(false) end end end)
function api:Notify(o)
 o=o or {}; local n=text(gui,tostring(o.Text or o.Title or 'Notification'),UDim2.fromOffset(280,40),UDim2.new(1,-12,1,-12),13,c(230),true); n.AnchorPoint=Vector2.new(1,1); n.BackgroundColor3=c(25); n.BackgroundTransparency=0; n.TextXAlignment=Enum.TextXAlignment.Center; round(n,8); task.delay(o.Duration or 3,function() if n.Parent then tween(n,.2,{TextTransparency=1,BackgroundTransparency=1}); task.wait(.2); n:Destroy() end end)
end
local function callback(o)
 return function(...)
  if type(o.Callback)=='function' then
   local ok,err=pcall(o.Callback,...)
   if not ok then warn('[Obsidian] '..tostring(err)) end
  end
 end
end
local openPicker
function api:CreateTab(name,description)
 local page=tab(name,description or '')
 local t={}
 function t:Button(o) action(page,o.Name or 'Button',callback(o)) end
 function t:Toggle(o)
  local name=o.Name or 'Toggle'; local cb=callback(o)
  local h=toggle(page,name,o.Default==true,function(v) if o.ArrayList~=false then activeItems[name]=v; refreshArray() end; cb(v) end)
  if o.ArrayList~=false then activeItems[name]=h:Get(); refreshArray() end
  return h
 end
 function t:Label(o) local r=row(page,30,false); return text(r,type(o)=='table' and (o.Text or '') or tostring(o),UDim2.fromScale(1,1),UDim2.new(),12,c(155)) end
 function t:Section(o) local r=row(page,30,true); return text(r,type(o)=='table' and (o.Name or '') or tostring(o),UDim2.fromScale(1,1),UDim2.new(),13,c(235),true) end
 function t:Keybind(o)
  local r=row(page,44,true); text(r,o.Name or 'Keybind',UDim2.new(1,-155,1,0),UDim2.new(),13,c(222))
  local k={key=o.Default or Enum.KeyCode.Q,mode=o.Mode or 'Toggle',state=false}; local cb=callback(o)
  k.get=function() if o.Toggle then return o.Toggle:Get() end return k.state end
  k.set=function(v) k.state=v; if o.Toggle then o.Toggle:Set(v) else cb(v) end end
  local b=button(r,k.key.Name,UDim2.fromOffset(76,28),UDim2.new(1,-76,.5,-14),c(36),c(220))
  local mode=button(r,k.mode,UDim2.fromOffset(72,28),UDim2.new(1,-154,.5,-14),c(36),c(180))
  b.Activated:Connect(function() if capture then return end; b.Text='Press key'; capture=function(key) if key then k.key=key end; b.Text=k.key.Name; capture=nil end end)
  mode.Activated:Connect(function() if k.held then k.held=false; k.set(false) end; k.mode=({Toggle='Hold',Hold='Always',Always='Toggle'})[k.mode] or 'Toggle'; mode.Text=k.mode; if k.mode=='Always' then k.set(true) else k.set(false) end end)
  table.insert(keys,k); if k.mode=='Always' then k.set(true) end
  return k
 end
 function t:Dropdown(o)
  local values=o.Values or o.Options or {}; assert(#values>0,'Dropdown requires values'); local index=table.find(values,o.Default) or 1
  local r=row(page,44,true); text(r,o.Name or 'Dropdown',UDim2.new(.5,0,1,0),UDim2.new(),13,c(222))
  local b=button(r,tostring(values[index]),UDim2.new(.5,0,0,30),UDim2.new(.5,0,.5,-15),c(36),c(220)); local cb=callback(o)
  b.Activated:Connect(function() index=index%#values+1; b.Text=tostring(values[index]); cb(values[index]) end)
 end
 function t:ColorPicker(o)
  local color=o.Default or Color3.new(1,1,1)
  local h,s,v=color:ToHSV(); local a=math.clamp(o.Alpha or 1,0,1); local cb=callback(o)
  local r=row(page,44,true); text(r,o.Name or 'Color',UDim2.new(1,-100,1,0),UDim2.new(),13,c(222))
  local swatch=button(r,'',UDim2.fromOffset(48,24),UDim2.new(1,-48,.5,-12),color,c(220))
  local popup=frame(gui,UDim2.fromOffset(294,294),UDim2.new(),c(28)); popup.Visible=false; popup.ZIndex=30; round(popup,7)
  local popupScale=new('UIScale',popup,{Scale=1})
  new('UIStroke',popup,{Color=c(65),Thickness=1})
  local function panel(x,y,w,hh,col)
   local f=frame(popup,UDim2.fromOffset(w,hh),UDim2.fromOffset(x,y),col); f.ZIndex=31; f.Active=true; return f
  end
  local sv=panel(12,12,228,164,Color3.fromHSV(h,1,1))
  sv.BackgroundTransparency=0
  local saturation=frame(sv,UDim2.fromScale(1,1),UDim2.new(),Color3.new(1,1,1)); saturation.ZIndex=32; saturation.Active=false; saturation.BackgroundTransparency=0
  new('UIGradient',saturation,{Rotation=0,Transparency=NumberSequence.new(0,1)})
  local shade=frame(sv,UDim2.fromScale(1,1),UDim2.new(),Color3.new()); shade.ZIndex=33; shade.Active=false; shade.BackgroundTransparency=0
  new('UIGradient',shade,{Rotation=90,Transparency=NumberSequence.new(1,0)})
  local cursor=frame(sv,UDim2.fromOffset(12,12),UDim2.new(),c(255)); cursor.AnchorPoint=Vector2.new(.5,.5); cursor.BackgroundTransparency=1; cursor.ZIndex=34; round(cursor,6); new('UIStroke',cursor,{Color=c(255),Thickness=2}); new('UIStroke',sv,{Color=c(65)})
  local hue=panel(252,12,18,164,c(255)); local stops={}; for i=0,6 do table.insert(stops,ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6,1,1))) end
  new('UIGradient',hue,{Rotation=90,Color=ColorSequence.new(stops)})
  local hm=frame(hue,UDim2.new(1,6,0,4),UDim2.new(),c(255)); hm.AnchorPoint=Vector2.new(.5,.5); hm.ZIndex=34; new('UIStroke',hm,{Color=c(20)})
  local alpha=panel(12,188,258,14,c(255)); local ag=new('UIGradient',alpha,{Color=ColorSequence.new(c(35),color)})
  local am=frame(alpha,UDim2.fromOffset(4,20),UDim2.new(),c(255)); am.AnchorPoint=Vector2.new(.5,.5); am.ZIndex=34; new('UIStroke',am,{Color=c(20)})
  local fields={}
  local function field(x,y,w)
   local b=new('TextBox',popup,{Size=UDim2.fromOffset(w,28),Position=UDim2.fromOffset(x,y),BackgroundColor3=c(40),BorderSizePixel=0,TextColor3=c(235),TextSize=12,Font=Enum.Font.Code,ClearTextOnFocus=false,ZIndex=33}); round(b,4); return b
  end
  for i=1,4 do fields[i]=field(12+(i-1)*65,212,60) end
  local hex=field(12,250,146)
  local copy=button(popup,'Copy',UDim2.fromOffset(52,28),UDim2.fromOffset(164,250),c(45),c(230)); copy.ZIndex=33
  local paste=button(popup,'Paste',UDim2.fromOffset(52,28),UDim2.fromOffset(220,250),c(45),c(230)); paste.ZIndex=33
  local function draw(notify)
   color=Color3.fromHSV(h,s,v); swatch.BackgroundColor3=color; sv.BackgroundColor3=Color3.fromHSV(h,1,1); cursor.Position=UDim2.fromScale(s,1-v); hm.Position=UDim2.fromScale(.5,h); am.Position=UDim2.fromScale(a,.5); ag.Color=ColorSequence.new(c(35),color)
   local values={color.R,color.G,color.B,a}; for i=1,4 do if not fields[i]:IsFocused() then fields[i].Text=({'R ','G ','B ','A '})[i]..math.round(values[i]*255) end end
   if not hex:IsFocused() then hex.Text='#'..color:ToHex() end
   if notify then cb(color,a) end
  end
  local function applyHex(str)
   str=str:gsub('^#',''); if #str~=6 and #str~=8 then return false end; if not str:match('^%x+$') then return false end
   h,s,v=Color3.fromHex(str:sub(1,6)):ToHSV(); if #str==8 then a=tonumber(str:sub(7,8),16)/255 end; draw(true); return true
  end
  for i,b in ipairs(fields) do b.FocusLost:Connect(function() local n=tonumber(b.Text:match('%-?%d+%.?%d*')); if n then local values={color.R,color.G,color.B,a}; values[i]=math.clamp(n/255,0,1); h,s,v=Color3.new(values[1],values[2],values[3]):ToHSV(); a=values[4]; draw(true) else draw(false) end end) end
  hex.FocusLost:Connect(function() if not applyHex(hex.Text) then draw(false) end end)
  copy.Activated:Connect(function() if type(setclipboard)=='function' then pcall(setclipboard,'#'..color:ToHex()) else hex:CaptureFocus(); hex.SelectionStart=1; hex.CursorPosition=#hex.Text+1 end end)
  paste.Activated:Connect(function() if type(getclipboard)=='function' then local ok,str=pcall(getclipboard); if ok and type(str)=='string' and applyHex(str) then return end end; hex:CaptureFocus(); hex.SelectionStart=1; hex.CursorPosition=#hex.Text+1 end)
  local held,update
  local function dragOn(f,fn)
   f.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then held=i; update=function(pos) local p=f.AbsolutePosition; local z=f.AbsoluteSize; fn(math.clamp((pos.X-p.X)/math.max(z.X,1),0,1),math.clamp((pos.Y-p.Y)/math.max(z.Y,1),0,1)); draw(true) end; update(i.Position) end end)
  end
  dragOn(sv,function(x,y) s=x; v=1-y end); dragOn(hue,function(_,y) h=y end); dragOn(alpha,function(x) a=x end)
  bind(UIS.InputChanged,function(i) if popup.Visible and held and (i==held or (held.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then update(i.Position) end end)
  bind(UIS.InputEnded,function(i) if i==held then held=nil; update=nil end end)
  bind(UIS.WindowFocusReleased,function() held=nil; update=nil end)
  local function inside(f,p) local q,z=f.AbsolutePosition,f.AbsoluteSize; return p.X>=q.X and p.Y>=q.Y and p.X<=q.X+z.X and p.Y<=q.Y+z.Y end
  bind(UIS.InputBegan,function(i) if popup.Visible and (i.KeyCode==Enum.KeyCode.Escape or ((i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) and not inside(popup,i.Position) and not inside(swatch,i.Position))) then popup.Visible=false; held=nil end end)
  swatch.Activated:Connect(function() popup.Visible=not popup.Visible; if popup.Visible then if openPicker and openPicker~=popup then openPicker.Visible=false end; openPicker=popup end end)
  bind(RS.RenderStepped,function() if not popup.Visible then return end; if not window.Visible or not page.Visible or not inside(page,swatch.AbsolutePosition+swatch.AbsoluteSize/2) then popup.Visible=false; held=nil; return end; local cam=workspace.CurrentCamera; if not cam then return end; local z=cam.ViewportSize; local p=swatch.AbsolutePosition; local k=math.min(1,(z.X-8)/294,(z.Y-8)/294); popupScale.Scale=math.max(.1,k); local w,hh=294*popupScale.Scale,294*popupScale.Scale; popup.Position=UDim2.fromOffset(math.clamp(p.X+swatch.AbsoluteSize.X-w,0,math.max(0,z.X-w)),math.clamp(p.Y+swatch.AbsoluteSize.Y+5,0,math.max(0,z.Y-hh))) end)
  draw(false)
  local handle={}; function handle:Get() return color,a end; function handle:Set(col,opacity) h,s,v=col:ToHSV(); if opacity~=nil then a=math.clamp(opacity,0,1) end; draw(true) end; return handle
 end
 function t:Slider(o)
  local lo,hi=o.Min or 0,o.Max or 100
  assert(hi>lo,'Max must exceed Min')
  slider(page,o.Name or 'Slider',lo,hi,math.clamp(o.Default or lo,lo,hi),callback(o))
 end
 function t:Textbox(o) textbox(page,o.Name or 'Textbox',o.Placeholder or '',callback(o)) end
 function t:Checkbox(o)
  local r=row(page,36,true); text(r,o.Name or 'Checkbox',UDim2.new(1,-40,1,0),UDim2.new(),13,c(220))
  local b=button(r,'',UDim2.fromOffset(22,22),UDim2.new(1,-24,.5,-11),c(45),c(230))
  local value=o.Default==true; local handle={}
  local function draw() b.Text=value and '✓' or '' end
  function handle:Get() return value end
  function handle:Set(v) v=v==true; if value~=v then value=v; draw(); callback(o)(v) end end
  b.Activated:Connect(function() handle:Set(not value) end); draw(); return handle
 end
 function t:MultiDropdown(o)
  local selected={}; local handles={}; local handle={}
  for _,v in ipairs(o.Default or {}) do selected[v]=true end
  function handle:Get() local result={}; for _,v in ipairs(o.Values or {}) do if selected[v] then table.insert(result,v) end end; return result end
  t:Section(o.Name or 'Multi select')
  for _,v in ipairs(o.Values or {}) do handles[v]=t:Checkbox({Name=tostring(v),Default=selected[v],Callback=function(on) selected[v]=on; callback(o)(handle:Get()) end}) end
  function handle:Set(values) local wanted={}; for _,v in ipairs(values) do wanted[v]=true end; for v,h in pairs(handles) do h:Set(wanted[v]==true) end end
  return handle
 end
 function t:Searchbox(o) return t:Textbox(o) end
 function t:Image(o)
  local r=row(page,o.Height or 120,false); local image=new('ImageLabel',r,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image=o.Image or '',ScaleType=Enum.ScaleType.Fit}); return image
 end
 function t:Separator() row(page,8,true) end
 function t:ProgressBar(o)
  local r=row(page,48,false)
  local label=text(r,o.Name or 'Progress',UDim2.new(1,0,0,20),UDim2.new(),12,c(220))
  local track=frame(r,UDim2.new(1,0,0,8),UDim2.fromOffset(0,27),c(45)); round(track,4)
  local fill=frame(track,UDim2.fromScale(0,1),UDim2.new(),c(210)); round(fill,4)
  local value=0; local handle={}
  function handle:Set(v) value=math.clamp(v,0,1); fill.Size=UDim2.fromScale(value,1); label.Text=(o.Name or 'Progress')..'  '..math.round(value*100)..'%' end
  function handle:Get() return value end
  handle:Set(o.Default or 0); return handle
 end
 function t:CodeEditor(o)
  local r=row(page,o.Height or 180,false)
  local b=new('TextBox',r,{Size=UDim2.fromScale(1,1),BackgroundColor3=c(30),TextColor3=c(225),Font=Enum.Font.Code,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,MultiLine=true,ClearTextOnFocus=false,Text=o.Default or '',TextWrapped=false}); round(b,5)
  local handle={}; function handle:Get() return b.Text end; function handle:Set(v) b.Text=tostring(v) end; return handle
 end
 function t:ListView(o)
  local r=row(page,o.Height or 180,false)
  local list=new('ScrollingFrame',r,{Size=UDim2.fromScale(1,1),BackgroundColor3=c(28),BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y})
  new('UIListLayout',list,{SortOrder=Enum.SortOrder.LayoutOrder})
  local handle={}
  function handle:Set(items)
   for _,child in ipairs(list:GetChildren()) do if child:IsA('TextButton') then child:Destroy() end end
   for index,item in ipairs(items) do local b=button(list,type(item)=='table' and tostring(item.Text) or tostring(item),UDim2.new(1,-5,0,24),UDim2.new(),c(34),c(220)); b.LayoutOrder=index; b.TextXAlignment=Enum.TextXAlignment.Left; b.Activated:Connect(function() callback(o)(item,index) end) end
  end
  handle:Set(o.Items or {}); return handle
 end
 return t
end
function api:Show() window.Visible=true; top+=1; gui.DisplayOrder=top end
function api:Focus() top+=1; gui.DisplayOrder=top end
function api:SetSize(size) ww=math.max(420,size.X); wh=math.max(300,size.Y); window.Size=UDim2.fromOffset(ww,wh) end
function api:Hide() hide() end
function api:Destroy() gui:Destroy() end
function api:SetPosition(position) target=position end
function api:GetSize() return Vector2.new(ww,wh) end
function api:OnDestroy(fn) return gui.Destroying:Connect(fn) end
function api:ResetPosition() target=Vector2.new(0,0) end
return api
end
function Library:CreateConfig()
 local values={}; local config={}
 function config:Set(key,value) values[key]=value end
 function config:Get(key,default) if values[key]==nil then return default end; return values[key] end
 function config:Export() return game:GetService('HttpService'):JSONEncode(values) end
 function config:Save(path) assert(type(writefile)=='function','File API unavailable'); writefile(path,self:Export()) end
 function config:Load(path) assert(type(readfile)=='function','File API unavailable'); self:Import(readfile(path)) end
 function config:Import(source) local decoded=game:GetService('HttpService'):JSONDecode(source); assert(type(decoded)=='table','Expected config table'); values=decoded end
 return config
end
function Library:CreatePerformance()
 local w=self:CreateWindow({Title='Performance',Hotkey=false}); local t=w:CreateTab('METRICS')
 local label=t:Label('Measuring FPS...'); local elapsed,count=0,0
 local conn=game:GetService('RunService').RenderStepped:Connect(function(dt) elapsed+=dt; count+=1; if elapsed>=1 then label.Text='FPS: '..math.round(count/elapsed)..' | Lua KB: '..math.round(gcinfo()); elapsed,count=0,0 end end)
 w:OnDestroy(function() conn:Disconnect() end); return w
end
function Library:GetWindows()
 local result={}; for _,w in pairs(windows) do table.insert(result,w) end; return result
end
function Library:DestroyAll()
 for _,w in ipairs(self:GetWindows()) do w:Destroy() end
end
function Library:CreateConsole(options)
 options=options or {}
 local w=self:CreateWindow({Title='Obsidian Console',Hotkey=false})
 local t=w:CreateTab('CONSOLE','Client logs')
 local entries={}; local filter=''; local list=t:ListView({Height=190})
 local function refresh() local shown={}; for _,line in ipairs(entries) do if filter=='' or string.find(string.lower(line),filter,1,true) then table.insert(shown,line) end end; list:Set(shown) end
 local function append(level,message) table.insert(entries,os.date('%H:%M:%S')..' ['..level..'] '..tostring(message)); if #entries>150 then table.remove(entries,1) end; refresh() end
 t:Textbox({Name='Filter',Callback=function(v) filter=string.lower(v); refresh() end})
 t:Button({Name='Clear',Callback=function() table.clear(entries); refresh() end})
 local console={Window=w}
 function console:Info(v) append('INFO',v) end
 function console:Warn(v) append('WARN',v) end
 function console:Error(v) append('ERROR',v) end
 function console:Clear() table.clear(entries); refresh() end
 function console:Show() w:Show() end
 function console:Destroy() w:Destroy() end
 if options.Capture then
  local conn=game:GetService('LogService').MessageOut:Connect(function(message,kind) append(kind.Name,message) end)
  w:OnDestroy(function() conn:Disconnect() end)
 end
 return console
end
function Library:CreateExplorer(options)
 options=options or {}
 local w=self:CreateWindow({Title='Obsidian Explorer',Hotkey=false})
 local t=w:CreateTab('EXPLORER','Client-visible instances')
 local root=options.Root or game; local current=root; local selected; local filter=''; local list
 local details=t:Label('Select an instance')
 local function refresh()
  local items={}
  if current~=root then table.insert(items,{Text='..',Object=current.Parent or root,Up=true}) end
  for _,obj in ipairs(current:GetChildren()) do if filter=='' or string.find(string.lower(obj.Name),filter,1,true) then table.insert(items,{Text=obj.Name..' ['..obj.ClassName..']',Object=obj}) end end
  list:Set(items)
 end
 list=t:ListView({Height=160,Callback=function(item) selected=item.Object; if item.Up then current=selected; refresh() end; details.Text=selected:GetFullName() end})
 t:Textbox({Name='Search',Callback=function(v) filter=string.lower(v); refresh() end})
 t:Button({Name='Open selected',Callback=function() if selected then current=selected; refresh() end end})
 t:Button({Name='Properties',Callback=function()
  if not selected then return end
  local p=self:CreateWindow({Title='Properties',Hotkey=false}); local tab=p:CreateTab('DETAILS'); local items={'Name: '..selected.Name,'Class: '..selected.ClassName,'Path: '..selected:GetFullName(),'Archivable: '..tostring(selected.Archivable)}
  for k,v in pairs(selected:GetAttributes()) do table.insert(items,k..': '..tostring(v)) end
  tab:ListView({Items=items,Height=220})
 end})
 t:Button({Name='View source',Callback=function()
  if not selected or not selected:IsA('LuaSourceContainer') then return end
  local ok,source=pcall(function() if options.SourceProvider then return options.SourceProvider(selected) end; return selected.Source end)
  if ok and type(source)=='string' then self:CreateEditor({Default=source}) else w:Notify({Text='Source unavailable in this environment'}) end
 end})
 t:Button({Name='Refresh',Callback=refresh})
 refresh(); return w
end
function Library:CreateEditor(options)
 options=options or {}
 local w=self:CreateWindow({Title='Obsidian Editor',Hotkey=false})
 local t=w:CreateTab('EDITOR','Luau source')
 local editor=t:CodeEditor({Default=options.Default or '',Height=190})
 t:Button({Name='Run',Callback=function() if type(options.Run)=='function' then options.Run(editor:Get()) else w:Notify({Text='No runner configured'}) end end})
 t:Button({Name='Clear',Callback=function() editor:Set('') end})
 t:Button({Name='Copy',Callback=function() if type(setclipboard)=='function' then setclipboard(editor:Get()) end end})
 t:Button({Name='Paste',Callback=function() if type(getclipboard)=='function' then editor:Set(getclipboard()) end end})
 return {Window=w,Editor=editor}
end
return Library
