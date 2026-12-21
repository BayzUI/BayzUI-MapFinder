-- Shared window renderer. Each addon binds its icon color at load time, including unnamed controls.
local packageName,namespace=...
local LIB_VERSION = 7
local _bzExisting=rawget(_G,"BayzUI_Skin")
if type(_bzExisting)=="table" and (_bzExisting.version or 0)>=LIB_VERSION and _bzExisting.ForAddon then
    if type(namespace)=="table" then namespace.Skin=_bzExisting.ForAddon(packageName) end
    return
end
local _bzFn,_bzErr=loadstring([====[
local LIB_VERSION,packageName,namespace=...
local shared=rawget(_G,"BayzUI_Skin")
if type(shared)=="table" and (shared.version or 0)>=LIB_VERSION and shared.ForAddon then
    if type(namespace)=="table" then namespace.Skin=shared.ForAddon(packageName) end
    return
end
local engine={version=LIB_VERSION}
BayzUI_Skin=engine
local swatch={
    Tooltip="A3E061",Data="D4A64A",BestGearFinder="FFD35F",BestGear="FFD35F",UnitFrames="5EC669",
    UtilityBar="C9A4EF",BuffDispel="56DCB3",Quest="FED13E",FontChanger="FCC465",
    ChatTranslator="7ADAD4",Translator="7ADAD4",Bags="D39453",ProfessionRecipes="EBA86A",Professions="EBA86A",
    MapFinder="4BC8E8",DungeonRouteGuide="EA837E",DungeonGuide="EA837E",GroupFinder="82DDB4",
    FrameMover="86B3FF",FlightMap="85B9FF",SmartFishing="60CEA3",Fishing="60CEA3",
    DruidForms="F59A4A",ErrorCatcher="E77C70",DevCheck="6BD9FA",DataDumper="F5AD57",
}
local clients={}
local treatments={
    base={bg={.071,.094,.122},panel={.114,.157,.192},edge=1,shade=.45,glow=.11},
    compact={bg={.056,.073,.091},panel={.081,.098,.116},edge=.48,shade=0,glow=.1},
    contrast={bg={.004,.009,.015},panel={.033,.043,.055},edge=1,shade=.74,glow=.36}
}
local ink={.020,.031,.043}
local steel={.204,.298,.357}
local gold={.945,.741,.341}
local selectedFill={.204,.171,.098}
local white={1,1,1}
local tones={
    launch={{1,.796,.322},{.973,.647,.110},{.851,.478,.024}},
    green={{.337,.784,.588},{.110,.212,.165},{.075,.149,.114}},
    red={{.878,.388,.361},{.227,.110,.118},{.157,.075,.078}},
    blue={{.294,.784,.910},{.114,.188,.235},{.082,.133,.169}},
    gold={{.898,.690,.290},{.212,.165,.094},{.141,.110,.063}},
    steel={{.220,.318,.380},{.125,.173,.212},{.086,.125,.157}},
}
local function style()
    local pref=BayzUI_DisplayPreferences
    return treatments[type(pref)=="table" and pref.skin] or treatments.base
end
-- A texture is owned by its UI control. No list holds frames or callbacks alive.
local paint=setmetatable({},{__mode="k"})
local function redraw(tex,spec,theme)
    local col=spec.rgb or theme[spec.role]
    local a=theme[spec.strength] or spec.alpha
    if spec.blend then
        local base=theme.panel
        tex:SetColorTexture(base[1]+col[1]*a,base[2]+col[2]*a,base[3]+col[3]*a,1)
    elseif spec.pattern then tex:SetVertexColor(col[1],col[2],col[3],a)
    else tex:SetColorTexture(col[1],col[2],col[3],a) end
end
local function watch(tex,rgb,opacity,pattern,blend)
    local rec=paint[tex] or {}
    rec.rgb=type(rgb)=="table" and rgb or nil
    rec.role=not rec.rgb and rgb or nil
    rec.strength=type(opacity)=="string" and opacity or nil
    rec.alpha=type(opacity)=="number" and opacity or 1
    rec.pattern=pattern
    rec.blend=blend
    if pattern and rec.last~=pattern then tex:SetTexture(pattern)
    elseif not pattern and rec.last then tex:SetVertexColor(1,1,1,1) end
    rec.last=pattern
    paint[tex]=rec
    redraw(tex,rec,style())
    return tex
end
function engine.Refresh()
    local theme=style()
    if theme==engine.applied then return end
    engine.applied=theme
    for tex,spec in pairs(paint) do redraw(tex,spec,theme) end
end
function engine.SelectStyle(name)
    if not treatments[name] then return false end
    if type(BayzUI_DisplayPreferences)~="table" then BayzUI_DisplayPreferences={} end
    local p=BayzUI_DisplayPreferences
    if p.skin~=name then
        p.previous=p.skin or "base"
        p.skin=name
        p.generation=(tonumber(p.generation) or 0)+1
    end
    engine.Refresh()
    return true
end
local function stretch(tex,anchor,inset)
    local n=inset or 0
    tex:SetPoint("TOPLEFT",anchor,"TOPLEFT",n,-n)
    tex:SetPoint("BOTTOMRIGHT",anchor,"BOTTOMRIGHT",-n,n)
    return tex
end
local function layer(host,order)
    return host:CreateTexture(nil,order>=0 and "BORDER" or "BACKGROUND",nil,order)
end
local function rule(host,side,width,color,opacity,offset,first,last,order)
    local t=watch(layer(host,order or 2),color,opacity)
    local h=side=="TOP" or side=="BOTTOM"
    local shift=offset or 0
    if h then
        t:SetPoint(side.."LEFT",host,side.."LEFT",first or 0,shift)
        t:SetPoint(side.."RIGHT",host,side.."RIGHT",-(last or 0),shift)
        t:SetHeight(width)
    else
        t:SetPoint("TOP"..side,host,"TOP"..side,shift,-(first or 0))
        t:SetPoint("BOTTOM"..side,host,"BOTTOM"..side,shift,last or 0)
        t:SetWidth(width)
    end
    return t
end
local function flat(frame)
    if frame.SetBackdropColor then frame:SetBackdropColor(0,0,0,0) end
    if frame.SetBackdropBorderColor and frame.GetBackdrop then
        local backdrop=frame:GetBackdrop()
        if backdrop and backdrop.edgeFile then frame:SetBackdropBorderColor(0,0,0,0) end
    end
end
local function buttonLabel(b)
    return b and (b.label or b.text or b.Text or (b.GetFontString and b:GetFontString())) or nil
end
local function launchText(b)
    if b.__bzTone~="launch" then return end
    local label=buttonLabel(b)
    if label and label.SetTextColor then label:SetTextColor(1,1,1) end
end
local function restore(b)
    if b.__bzSkinFace then b.__bzSkinFace:SetAlpha(1) end
    launchText(b)
end
local function down(b) if (not b.IsEnabled or b:IsEnabled()) and b.__bzSkinFace then b.__bzSkinFace:SetAlpha(.46) end end
local function show(t,on) if on then t:Show() else t:Hide() end end
local shadow={0,0,0}
local function tile(t)
    if t.SetHorizTile then t:SetHorizTile(true);t:SetVertTile(true) end
    return t
end
local function bounds(t,f,l,u,r,d)
    t:SetPoint("TOPLEFT",f,"TOPLEFT",l,-u)
    t:SetPoint("BOTTOMRIGHT",f,"BOTTOMRIGHT",-r,d)
    return t
end
local function weight(label)
    if not label then return end
    local look=rawget(_G,"BayzUILook")
    if type(look)=="table" and type(look.Text)=="function" and pcall(look.Text,label,"outline") then return end
    if not label.SetShadowColor then return end
    label:SetShadowColor(.02,.03,.04,1);label:SetShadowOffset(1,-1)
    if label.GetFont and label.SetFont then
        local path,size,flags=label:GetFont()
        if path and size and not (flags or ""):find("OUTLINE",1,true) then
            pcall(label.SetFont,label,path,size,(flags and flags~="" and flags.."," or "").."OUTLINE")
        end
    end
end
local function visible(list,on)
    if list then for _,t in ipairs(list) do show(t,on) end end
end
-- A template may repaint its backdrop on every mouse leave. Only mute its
-- backdrop regions; keep the original scripts, icons and hit rectangle.
local function backdrop(f,a)
    if not f.GetBackdrop or not f:GetBackdrop() then return end
    for _,key in ipairs({"Center","TopEdge","BottomEdge","LeftEdge","RightEdge","TopLeftCorner","BottomLeftCorner","TopRightCorner","BottomRightCorner"}) do
        local tex=f[key]
        if tex and tex.SetAlpha then tex:SetAlpha(a) end
    end
end
function engine.ForAddon(name)
    if clients[name] then return clients[name] end
    local hex=swatch[name:gsub("^BayzUI%-","")] or "91C6DC"
    local brand={tonumber(hex:sub(1,2),16)/255,tonumber(hex:sub(3,4),16)/255,tonumber(hex:sub(5),16)/255}
    local base="Interface\\AddOns\\"..name.."\\Libs\\BayzUISkin\\Media\\"
    local ui={engine=engine,version=engine.version,accent=hex}
    clients[name]=ui
    -- Clean flat rectangular slab (1px border, no diagonal cut corners).
    local function cut(f,depth,d,n,rgb,both,host)
        host=host or f
        local t=watch(layer(host,depth),rgb,1)
        bounds(t,f,d,d,d,d)
        return {t}
    end
    local function ribbon(host,target,margin,height)
        local t=watch(layer(host,3),{.145,.196,.239},.95)
        if height then
            t:SetPoint("LEFT",target,"LEFT",-margin,0)
            t:SetPoint("RIGHT",target,"RIGHT",margin,0)
            t:SetHeight(height)
        else stretch(t,target) end
        return t
    end
    function ui.WindowAlpha(f,a)
        local regions=f.__bzSkinWindow
        if not regions then return false end
        for _,tex in ipairs(regions) do tex:SetAlpha(a) end
        return true
    end
    function ui.Window(f)
        if f.__bzSkinWindow then return end
        local alpha=.965
        if f.GetBackdropColor then local _,_,_,a=f:GetBackdropColor();if a and a>0 then alpha=a end end
        flat(f)
        backdrop(f,0)
        local fill=cut(f,-8,0,0,"bg",true)
        f.__bzSkinWindow=fill
        local look=rawget(_G,"BayzUILook")
        if look and look.WindowRim then look.WindowRim(f,brand) end
        if look and look.ManageWindow then look.ManageWindow(f) end
        ui.WindowAlpha(f,alpha)
        f.__bzBrand=hex
        rule(f,"BOTTOM",3,shadow,"shade",-3,0,0,-8)
        local edgeCol={steel[1]*.22+brand[1]*.78,steel[2]*.22+brand[2]*.78,steel[3]*.22+brand[3]*.78}
        for _,edge in ipairs({"TOP","LEFT","RIGHT","BOTTOM"}) do
            rule(f,edge,1,edgeCol,.92,0,0,0,5)
        end
    end
    function ui.PortraitWindow(f)
        ui.Window(f)
        for _,field in ipairs({"NineSlice","Bg","TitleBg"}) do if f[field] then f[field]:Hide() end end
    end
    function ui.Rule(line) if line then watch(line,brand,"edge",base.."fade") end end
    function ui.Header(f,line,band)
        if not f.__bzSkinHeader then
            f.__bzSkinHeader=true
            if band then band:Hide() else flat(f);backdrop(f,0) end
            local boundary=band or f
            bounds(watch(layer(f,-4),{.090,.129,.165},.98),boundary,1,1,1,1)
            local bar=watch(layer(f,2),brand,1)
            bar:SetPoint("TOPLEFT",boundary,"TOPLEFT",1,-1)
            bar:SetPoint("BOTTOMLEFT",boundary,"BOTTOMLEFT",1,1)
            bar:SetWidth(3)
            local title=f.title or f.Title
            if title then weight(title) end
        end
        if line then
            watch(line,brand,"edge",base.."fade")
            line:SetHeight(2)
        end
    end
    function ui.Section(label)
        if label.__bzSkinRibbon then return end
        local parent=label:GetParent()
        if name=="BayzUI-Bags" and parent.GetName and parent:GetName()=="BayzUIBagsOptions" then
            local _,_,_,x=label:GetPoint(1)
            local t=watch(layer(parent,3),{.145,.196,.239},.95)
            t:SetSize(x and x>220 and 388 or 396,24)
            label.__bzSkinRibbon=t
            label:SetJustifyH("LEFT")
            label:SetWidth(352)
            local a,owner,point,offset,y=label:GetPoint(1)
            label:ClearAllPoints()
            label:SetPoint(a,owner,point,offset+12,y)
            t:SetPoint("LEFT",label,"LEFT",-19,0)
        else
            label.__bzSkinRibbon=ribbon(parent,label,10,23)
        end
        weight(label)
        if label.SetTextColor then label:SetTextColor(.93,.96,.97) end
    end
    function ui.Card(f)
        if f.__bzSkinCard then return end
        flat(f);backdrop(f,0)
        cut(f,-8,0,0,steel)
        f.__bzSkinCard=cut(f,-7,1,0,"panel")[1]
    end
    -- Bag sections share their scroll child with the item buttons. Draw on
    -- that child, below all buttons. The header supplies the position only.
    if name=="BayzUI-Bags" then
        local moss={.130,.180,.150}
        local light={.204,.298,.357}
        local lime={.340,.520,.360}
        local function group(header)
            local host=header:GetParent()
            local anchor=layer(host,-8)
            anchor:SetPoint("TOPLEFT",header,"TOPLEFT",-3,0)
            anchor:SetPoint("TOPRIGHT",header,"TOPRIGHT",3,0)
            local all=cut(anchor,-8,0,0,light,false,host)
            local face=cut(anchor,-7,1,0,"panel",false,host)
            for _,t in ipairs(face) do all[#all+1]=t end
            local line=layer(host,-6)
            line:SetPoint("TOPLEFT",anchor,"TOPLEFT",1,-1)
            line:SetPoint("TOPRIGHT",anchor,"TOPRIGHT",-1,-1)
            line:SetHeight(1)
            all[#all+1]=line
            return {anchor=anchor,face=face,line=line,all=all}
        end
        function ui.BagSection(header,height)
            local card=header.__bzSectionCard
            if not height then
                if card and card.on then visible(card.all,false);card.on=false end
                return
            end
            if not card then card=group(header);header.__bzSectionCard=card end
            if card.height~=height then card.anchor:SetHeight(height);card.height=height end
            if header.__bzSkinRibbon then header.__bzSkinRibbon:Hide() end
            local gear=header.category=="equipment"
            if card.gear~=gear then
                local color=gear and moss or "panel"
                for _,t in ipairs(card.face) do watch(t,color,1) end
                watch(card.line,gear and lime or light,1)
                card.gear=gear
            end
            if not card.on then visible(card.all,true);card.on=true end
        end
        function ui.Currency(b)
            if b.__bzCurrency then return end
            b.__bzCurrency=true
            bounds(watch(layer(b,-8),steel,.85),b,-4,-1,-4,-1)
            bounds(watch(layer(b,-7),{.055,.078,.098},.95),b,-3,0,-3,0)
        end
    end
    function ui.Input(f)
        if f.__bzSkinInput then return end
        flat(f);backdrop(f,0)
        f.__bzSkinInput=stretch(watch(layer(f,-8),steel,1),f)
        stretch(watch(layer(f,-7),{.047,.067,.086},1),f,1)
    end
    function ui.Check(f)
        for _,method in ipairs({"GetNormalTexture","GetPushedTexture"}) do
            local t=f[method] and f[method](f)
            if t then watch(t,white,1,base.."box") end
        end
        if not f.__bzCheck and f.GetChecked and f.SetChecked and not (f.IsProtected and f:IsProtected()) then
            local inset=f.GetWidth and f:GetWidth()<=24 and 4 or 6
            local accentBox=stretch(watch(layer(f,4),{brand[1]*.80,brand[2]*.80,brand[3]*.80},1),f,inset)
            local tick=f.GetCheckedTexture and f:GetCheckedTexture()
            if tick and tick.SetVertexColor then
                if tick.SetDrawLayer and accentBox.SetDrawLayer then
                    accentBox:SetDrawLayer("ARTWORK",3)
                    tick:SetDrawLayer("OVERLAY",5)
                end
                tick:SetVertexColor(.07,.10,.12,1)
            end
            f.__bzCheck=accentBox
            local function sync(button)
                local on=button:GetChecked()
                if issecretvalue and issecretvalue(on) then return end
                show(button.__bzCheck,on)
            end
            if hooksecurefunc then pcall(hooksecurefunc,f,"SetChecked",sync) end
            f:HookScript("OnClick",sync)
            f:HookScript("OnShow",sync)
            sync(f)
        end
    end
    local bags=name=="BayzUI-Bags"
    local brandTone={brand,{.095+brand[1]*.18,.135+brand[2]*.18,.170+brand[3]*.18},{.065+brand[1]*.12,.095+brand[2]*.12,.120+brand[3]*.12}}
    local function buttonTint(b)
        local parent=bags and b:GetParent()
        local mode=b.__bzTone
        if parent then
            if b==parent.clearNew then mode="green"
            elseif b==parent.stopScan or b==parent.cancel then mode="red"
            elseif b==parent.scan or b==parent.bagScan then mode="blue"
            elseif b==parent.next or b==parent.buyBank then mode="gold" end
        end
        local c=(mode=="blue" and brandTone) or tones[mode] or tones.steel
        local face=b.__bzButton
        if c~=b.__bzColor then
            watch(face[1],mode=="launch" and brand or c[1],1)
            watch(face[3],mode=="launch" and tones.launch[2] or c[2],1)
            b.__bzColor=c
        end
        local label=buttonLabel(b)
        if label and label~=b.__bzText then weight(label);b.__bzText=label end
        if mode=="red" and label and label.SetTextColor then label:SetTextColor(1,.96,.95) end
    end
    function ui.Button(b,tone)
        if not b.__bzSkinFace then
            backdrop(b,0)
            local face={}
            b.__bzButton=face
            face[1]=stretch(watch(layer(b,0),steel,1),b,0)
            face[3]=stretch(watch(layer(b,1),tones.steel[2],1),b,1)
            if b.GetHighlightTexture and not b:GetHighlightTexture() then
                stretch(watch(b:CreateTexture(nil,"HIGHLIGHT"),brand,.14),b,1)
            end
            b.__bzSkinRim,b.__bzSkinFace=face[1],face[3]
            if b.HookScript then
                b:HookScript("OnMouseDown",down)
                b:HookScript("OnMouseUp",restore)
                b:HookScript("OnLeave",restore)
                if bags then b:HookScript("OnShow",buttonTint) end
            end
        end
        if tone=="launch" and not b.__bzLaunch then
            b.__bzLaunch=true
            if b.HookScript then b:HookScript("OnEnter",launchText) end
        end
        b.__bzTone=tone or "steel"
        launchText(b)
        buttonTint(b)
    end
    function ui.FlatRow(b)
        b.__bzSkinRow=true
        if b.__bzButton then
            if b.__bzButton[1] then b.__bzButton[1]:Hide() end
            if b.__bzButton[3] then b.__bzButton[3]:Hide() end
        end
        visible(b.__bzTab,false)
        if b.__bzSkinRibbon then b.__bzSkinRibbon:Hide() end
        backdrop(b,1)
    end
    function ui.Row(row,on)
        if not row.__bzSkinSeparator then row.__bzSkinSeparator=rule(row,"BOTTOM",1,shadow,"shade") end
        if on and not row.__bzSkinMark then row.__bzSkinMark=rule(row,"LEFT",3,brand,1) end
        if row.__bzSkinMark then show(row.__bzSkinMark,on) end
    end
    function ui.Select(b,on)
        if b.__bzTone=="launch" then return end
        if b.__bzSkinRow then return end
        if not b.__bzSkinFace then ui.Button(b) end
        buttonTint(b)
        if bags and b.category and b.summary then
            -- Bag category headers are clickable controls with live counts.
            if b.__bzButton then
                if b.__bzButton[1] then b.__bzButton[1]:Hide() end
                if b.__bzButton[3] then b.__bzButton[3]:Hide() end
            end
            if not b.__bzSkinRibbon then b.__bzSkinRibbon=ribbon(b,b,0) end
            if not b.__bzSkinStripe then b.__bzSkinStripe=rule(b,"BOTTOM",2,brand,1,0,2,2,5) end
            show(b.__bzSkinStripe,on)
            return
        end
        if bags and not on and not b.__bzTab then
            local p=b:GetParent()
            -- UI.Selected also runs on mouse leave for ordinary action buttons.
            if p and not b.category and not p.tabs and not p.__bzSkinCard then return end
            if p and p.tabs then
                local tab=false
                for _,widget in pairs(p.tabs) do if widget==b then tab=true;break end end
                if not tab then return end
            end
        end
        local activeFill={.10+brand[1]*.15,.14+brand[2]*.15,.18+brand[3]*.15}
        if not b.__bzTab then
            local rimTex=stretch(watch(layer(b,0),steel,1),b,0)
            local bodyTex=stretch(watch(layer(b,1),"panel",1),b,1)
            local selTex=stretch(watch(layer(b,1),activeFill,1),b,1)
            local stripeTex=rule(b,"BOTTOM",2,brand,1,0,1,1,4)
            b.__bzTab={rimTex,bodyTex,selTex,stripeTex}
            b.__bzSkinStripe=stripeTex
            b.__bzSkinFace=bodyTex
            b.__bzSkinSelected=selTex
        end
        on=on and true or false
        if b.__bzTabOn==on then return end
        if b.__bzTabOn==nil and b.__bzButton then
            if b.__bzButton[1] then b.__bzButton[1]:Hide() end
            if b.__bzButton[3] then b.__bzButton[3]:Hide() end
        end
        b.__bzTabOn=on
        watch(b.__bzTab[1],on and brand or steel,1)
        show(b.__bzSkinStripe,on)
        show(b.__bzSkinSelected,on)
        show(b.__bzSkinFace,not on)
    end
    function ui.Scroll(track,thumb)
        -- UIKit leaves eight pixels outside the rows. Stay inside that gap.
        track:SetWidth(8);thumb:SetWidth(6)
        watch(track,{.071,.094,.122},.85)
        watch(thumb,brand,.75)
    end
    return ui
end
namespace.Skin=engine.ForAddon(packageName)
if SlashCmdList then
    SLASH_BAYZUIAPPEARANCE1="/bzskin"
    SlashCmdList.BAYZUIAPPEARANCE=function(input)
        local name=(input or ""):lower():match("^%s*(.-)%s*$")
        if name=="undo" then name=BayzUI_DisplayPreferences and BayzUI_DisplayPreferences.previous or "base" end
        if not engine.SelectStyle(name) and BayzUI_Tooltip and BayzUI_Tooltip.Options then BayzUI_Tooltip.Options() end
    end
end
]====],"@BayzUISkin/Skin.lua")
if not _bzFn then error(_bzErr) end
return _bzFn(LIB_VERSION,...)
