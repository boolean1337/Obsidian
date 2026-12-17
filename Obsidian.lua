-- Obsidian UI 1.2 | library
local Library = {}
function Library:CreateWindow(options)
options = options or {}
local Players = game:GetService('Players')
local UIS = game:GetService('UserInputService')
local TS = game:GetService('TweenService')
local RS = game:GetService('RunService')
local parent = Players.LocalPlayer:WaitForChild('PlayerGui')
if type(gethui) == 'function' then local ok,p = pcall(gethui); if ok and p then parent=p end end
local old=parent:FindFirstChild('ObsidianUI'); if old then old:Destroy() end
local function c(n) return Color3.fromRGB(n,n,n) end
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
local gui=new('ScreenGui',parent,{Name='ObsidianUI',ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=100})
local connections={}; local function bind(signal,fn) local x=signal:Connect(fn); table.insert(connections,x); return x end
local window=frame(gui,UDim2.fromOffset(560,390),UDim2.fromScale(.5,.5),c(25)); window.AnchorPoint=Vector2.new(.5,.5); round(window,14); window.ClipsDescendants=true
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
 b.Activated:Connect(function() value=not value; draw(); callback(value) end)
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
local target=Vector2.new(0,0); local current=target; local dragInput,dragStart,dragOrigin
local smooth=true
local drag=frame(header,UDim2.new(1,-90,1,0),UDim2.new(),c(25)); drag.BackgroundTransparency=1; drag.Active=true
 drag.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragInput=i; dragStart=Vector2.new(i.Position.X,i.Position.Y); dragOrigin=target end end)
bind(UIS.InputChanged,function(i)
 if sliderInput and (i==sliderInput or (sliderInput.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then sliderUpdate(i.Position.X) end
 if dragInput and (i==dragInput or (dragInput.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then target=dragOrigin+Vector2.new(i.Position.X,i.Position.Y)-dragStart end
end)
bind(UIS.InputEnded,function(i) if i==dragInput then dragInput=nil end; if i==sliderInput then sliderInput=nil; sliderUpdate=nil end end)
bind(UIS.InputBegan,function(i,processed) if not processed and not UIS:GetFocusedTextBox() and (i.KeyCode==Enum.KeyCode.RightShift or i.KeyCode==Enum.KeyCode.Insert) then gui.Enabled=not gui.Enabled; dragInput=nil; sliderInput=nil end end)
bind(RS.RenderStepped,function(dt)
 local cam=workspace.CurrentCamera; if not cam then return end; local v=cam.ViewportSize
 scale.Scale=math.min(1,math.max(.1,math.min((v.X-24)/560,(v.Y-24)/390)))
 local x=math.max(0,(v.X-560*scale.Scale)/2-8); local y=math.max(0,(v.Y-390*scale.Scale)/2-8)
 target=Vector2.new(math.clamp(target.X,-x,x),math.clamp(target.Y,-y,y)); current=current:Lerp(target,smooth and 1-math.exp(-24*dt) or 1); window.Position=UDim2.new(.5,current.X,.5,current.Y)
end)
local function hide()
 gui.Enabled=false; dragInput=nil; sliderInput=nil; sliderUpdate=nil
end
minimize.Activated:Connect(hide)
gui.Destroying:Connect(function() for _,connection in ipairs(connections) do connection:Disconnect() end end)
local api={}
local function callback(o)
 return function(...)
  if type(o.Callback)=='function' then
   local ok,err=pcall(o.Callback,...)
   if not ok then warn('[Obsidian] '..tostring(err)) end
  end
 end
end
function api:CreateTab(name,description)
 local page=tab(name,description or '')
 local t={}
 function t:Button(o) action(page,o.Name or 'Button',callback(o)) end
 function t:Toggle(o) toggle(page,o.Name or 'Toggle',o.Default==true,callback(o)) end
 function t:Slider(o)
  local lo,hi=o.Min or 0,o.Max or 100
  assert(hi>lo,'Max must exceed Min')
  slider(page,o.Name or 'Slider',lo,hi,math.clamp(o.Default or lo,lo,hi),callback(o))
 end
 function t:Textbox(o) textbox(page,o.Name or 'Textbox',o.Placeholder or '',callback(o)) end
 return t
end
function api:Show() gui.Enabled=true end
function api:Hide() hide() end
function api:Destroy() gui:Destroy() end
function api:ResetPosition() target=Vector2.new(0,0) end
return api
end
return Library
