loadstring([[
    function LPH_NO_VIRTUALIZE(f) return f end
    function LPH_JIT_MAX(f) return f end
    function LPH_JIT(f) return f end
    function LPH_ENCFUNC(f) return f end
]])();

eli_inext = function(t, i)
    i = i + 1;
    local v = t[i];
    if v ~= nil then return i, v end;
end;
eli_ipairs = function(t) return eli_inext, t, 0 end;
eli_pairs = function(t) return next, t, nil end;
if not cloneref then cloneref = function(ref) return ref end end

do
    if hookfunction and newcclosure and getcallingscript then
        pcall(function()
            local Old1 = nil; Old1 = hookfunction(setmetatable, newcclosure(function(Table, MetaTable)
                if type(MetaTable) == "table" and rawget(MetaTable, "__mode") == "kv" then
                    local Caller = getcallingscript();
                    if Caller and Caller.Name == "MiscellaneousController" then
                        return Old1(Table, { });
                    end;
                end;

                return Old1(Table, MetaTable);
            end));
        end);

        pcall(function()
            local Ol2 = nil; Ol2 = hookfunction(rawlen, newcclosure(function(Table)
                if type(Table) == "table" then
                    local Caller = getcallingscript();
                    if Caller and Caller.Name == "MiscellaneousController" then
                        return 3;
                    end;
                end;

                return Ol2(Table);
            end));
        end);
    end;
end;
print("-");
task.wait(1);

pcall(function()
    if not (hookfunction and newcclosure and getrenv) then return end;
    local oldtable; oldtable = hookfunction(getrenv().setmetatable, newcclosure(function(Table, Metatable)
        if Metatable and typeof(Metatable) == "table" and rawget(Metatable, "__mode") == "kv" then
            local trace = debug.traceback();
            if trace:find("MiscellaneousController") then
                return oldtable({1, 2, 3}, {});
            end;
        end;
        return oldtable(Table, Metatable);
    end));
end);

coroutine.wrap(function()
    pcall(function()
        local acWords = {"anticheat", "ac", "detection", "ban", "kick", "security", "moderation"};
        local function disableScript(obj)
            obj.Disabled = true;
        end;
        local function checkScript(obj)
            if obj:IsA("LocalScript") or obj:IsA("ModuleScript") then
                local n = string.lower(obj.Name);
                for _, ac in eli_ipairs(acWords) do
                    if string.find(n, ac, 1, true) then
                        pcall(disableScript, obj);
                        break;
                    end;
                end;
            end;
        end;
        local function blockScript(obj)
            pcall(checkScript, obj);
        end;

        pcall(function()
            game.DescendantAdded:Connect(blockScript);
        end);

        pcall(function()
            local descendants = game:GetDescendants();
            for index = 1, #descendants do
                blockScript(descendants[index]);
                if index % 4000 == 0 then
                    task.wait();
                end;
            end;
        end);
    end);

    pcall(function()
        local networkClient = game:GetService("NetworkClient");
        if networkClient then
            networkClient.ChildAdded:Connect(function(child)
                pcall(function()
                    local ok, n = pcall(function() return child.Name:lower() end);
                    if ok and n then
                        if n:find("anticheat") or n:find("detection") then
                            pcall(function() child:Destroy() end);
                        end;
                    end;
                end);
            end);
        end;
    end);
end)();

pcall(function()
    local fake = Instance.new("RemoteEvent");
    fake.Name = "ClientAlert";
    fake.Parent = LocalPlayer;
end);

task.spawn(function()
    pcall(LPH_NO_VIRTUALIZE(function()
        if type(getgc) ~= "function" then return end;
        local rf = game:GetService("ReplicatedFirst");
        local ls3 = rf:WaitForChild("LocalScript3", 10);

        local gc = getgc(false);
        for index = 1, #gc do
            local f = gc[index];
            if type(f) == "function" and (type(islclosure) ~= "function" or islclosure(f)) then
                local ok, e = pcall(getfenv, f);
                if ok and type(e) == "table" then
                    local ok2, scr = pcall(function() return rawget(e, "script") end);
                    if ok2 and scr and typeof(scr) == "Instance" then
                        local ok3, scrStr = pcall(tostring, scr);

                        if ok3 and (scr == ls3 or (type(scrStr) == "string" and scrStr:find("LoadingScreen"))) then
                            local ok4, cs = pcall(debug.getconstants, f);
                            if ok4 and type(cs) == "table" then
                                for _, k in eli_ipairs(cs) do
                                    if type(k) == "string" and (k:find("TakeTheL") or k:find("ban") or k:find("kick")) then
                                        pcall(function()
                                            hookfunction(f, function() end);
                                        end);
                                        break;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
            if index % 1500 == 0 then
                task.wait();
            end;
        end;
    end));
end);

local antidetect = true;
local detecteds = {
    ["localscript3"] = true,
    ["miscellaneouscontroller"] = true
};
local callerVerdicts = setmetatable({}, { __mode = "k" });
local original;
pcall(function()
    if not (hookmetamethod and newcclosure and getcallingscript) then return end;
    original = hookmetamethod(game, "__index", newcclosure(LPH_NO_VIRTUALIZE(function(self, key)
        if antidetect and (key == "Name" or key == "Text") then
            local caller = getcallingscript();
            if caller then
                local blocked = callerVerdicts[caller];
                if blocked == nil then
                    local ok, result = pcall(function()
                        return detecteds[string.lower(original(caller, "Name"))] == true;
                    end);
                    blocked = ok and result or false;
                    callerVerdicts[caller] = blocked;
                end;
                if blocked then
                    return "";
                end;
            end;
        end;
        return original(self, key);
    end)));
end);
getgenv().set_antidetect = function(v)
    antidetect = v and true or false;
end;



--[[
	WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]
task.wait(0.5)
if getgenv().RivalsCosmeticsCleanup then
    pcall(getgenv().RivalsCosmeticsCleanup)
end

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local rs = game:GetService("ReplicatedStorage")
local http = game:GetService("HttpService")
local plr = game:GetService("Players").LocalPlayer

local function waitFor(getter)
    local deadline = os.clock() + 90
    while os.clock() < deadline do
        local ok, value = pcall(getter)
        if ok and value then
            return value
        end
        task.wait(0.5)
    end
end

local scripts = plr:WaitForChild("PlayerScripts")
local lib = waitFor(function() return require(rs.Modules.CosmeticLibrary) end)
local replicated = waitFor(function() return require(rs.Modules.ReplicatedClass) end)
local vmClass = waitFor(function() return require(scripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem.ClientViewModel) end)
local pdc = waitFor(function() return require(scripts.Controllers.PlayerDataController) end)
local viewModels = waitFor(function() return scripts.Assets.ViewModels end)
local classes = waitFor(function() return scripts.Modules.ViewModels end)
local equipRemote = waitFor(function() return rs.Remotes.Data.EquipCosmetic end)

if not (lib and replicated and vmClass and pdc and viewModels and classes and equipRemote) then
    warn("Rivals Cosmetics: game modules not ready")
    return
end

local folder = "Cryptic Hub"
local file = folder .. "/Rivals Cosmetics.json"
local slots = { Skin = true, Wrap = true, Charm = true, Finisher = true }
local added = {}
local saved = {}
local alive = true
local swaps = {}
local swapping = {}
local moduleCache = {}
local modelCache = {}
local oldGet = replicated.Get
local oldVmGet = rawget(vmClass, "Get")

local function get(key)
    local ok, v = pcall(pdc.CurrentData.Get, pdc.CurrentData, key)
    return ok and v or nil
end

waitFor(function() return get("CosmeticInventory") and get("WeaponInventory") end)

local function flush()
    pcall(function()
        if not isfolder(folder) then
            makefolder(folder)
        end
        writefile(file, http:JSONEncode(saved))
    end)
end

local function find(weapon)
    local list = get("WeaponInventory")
    if not list then return end
    for _, w in pairs(list) do
        if w.Name == weapon then
            return w
        end
    end
end

local inv = get("CosmeticInventory")
for name in pairs(lib.Cosmetics) do
    if inv and inv[name] == nil then
        inv[name] = true
        added[name] = true
    end
end

pcall(function()
    if isfile(file) then
        saved = http:JSONDecode(readfile(file))
    end
end)

for weapon, picks in pairs(saved) do
    local w = find(weapon)
    if w then
        for slot, entry in pairs(picks) do
            if slots[slot] and lib.Cosmetics[entry.Name] then
                w[slot] = entry
            end
        end
    end
end

local function foreignFighter(object)
    if type(object) ~= "table" then return false end
    local item = rawget(object, "ClientItem") or object
    local fighter = type(item) == "table" and rawget(item, "ClientFighter")
    if type(fighter) ~= "table" then return false end
    local owner = rawget(fighter, "Player")
    return owner ~= nil and owner ~= plr
end

local function foreignArgs(...)
    for i = 1, math.min(select("#", ...), 3) do
        if foreignFighter((select(i, ...))) then
            return true
        end
    end
    return false
end

local function baseOf(name)
    local cosmetic = lib.Cosmetics[name]
    if cosmetic and cosmetic.Type == "Skin" and cosmetic.ItemName then
        return cosmetic.ItemName
    end
    return name
end

local function moduleOf(name)
    local cached = moduleCache[name]
    if cached == nil then
        local found = classes:FindFirstChild(name, true)
        cached = found and found:IsA("ModuleScript") and found or false
        moduleCache[name] = cached
    end
    return cached or nil
end

local function hasModel(name)
    local cached = modelCache[name]
    if cached == nil then
        cached = viewModels:FindFirstChild(name, true) ~= nil
        modelCache[name] = cached
    end
    return cached
end

local function skinClassFor(weapon, skin)
    local defaultModule = moduleOf(weapon)
    local skinModule = skin and moduleOf(skin.Name)
    if not (defaultModule and skinModule and hasModel(skin.Name)) then return end
    if skinModule.Parent ~= defaultModule.Parent and skinModule.Parent ~= defaultModule then return end
    local loaded, skinClass = pcall(require, skinModule)
    if loaded and type(skinClass) == "table" and type(skinClass.new) == "function" then
        return skinClass
    end
end

local function wantedSkin(weapon)
    local picks = saved[weapon]
    local skin = picks and picks.Skin
    if not skin then return false end
    if skinClassFor(weapon, skin) or (not moduleOf(skin.Name) and hasModel(skin.Name)) then
        return skin.Name
    end
    return false
end

local function installSwap(weapon)
    if swaps[weapon] then return end
    local defaultModule = moduleOf(weapon)
    if not defaultModule then return end
    local ok, class = pcall(require, defaultModule)
    if not ok or type(class) ~= "table" or type(class.new) ~= "function" then return end
    local origNew = class.new
    swaps[weapon] = { class = class, origNew = origNew, own = rawget(class, "new") ~= nil }
    class.new = function(...)
        local thread = coroutine.running()
        local mine = alive and not swapping[thread] and not foreignArgs(...)
        local picks = mine and saved[weapon]
        local skin = picks and picks.Skin
        local skinClass = skin and skinClassFor(weapon, skin)
        if skinClass then
            swapping[thread] = { weapon = weapon, skin = skin.Name }
            local built, object = pcall(skinClass.new, ...)
            swapping[thread] = nil
            if built then
                if type(object) == "table" then
                    rawset(object, "_rivalsSkin", skin.Name)
                end
                return object
            end
        end
        local object = origNew(...)
        if mine and type(object) == "table" then
            rawset(object, "_rivalsSkin", not skinClass and wantedSkin(weapon))
        end
        return object
    end
end

local function rebuildHeld(weapon)
    if not alive then return end
    local wanted = wantedSkin(weapon)
    for _, obj in ipairs(getgc(true)) do
        if type(obj) == "table" and type(rawget(obj, "Data")) == "table" and rawget(obj, "Model") and not rawget(obj, "_destroyed") then
            local item = rawget(obj, "ClientItem")
            if type(item) == "table" and rawget(item, "ViewModel") == obj and baseOf(obj.Data.Name) == weapon and not foreignFighter(obj)
                and (rawget(obj, "_rivalsSkin") or false) ~= wanted then
                local swap = swaps[weapon]
                local class = swap and swap.class or getmetatable(obj)
                local serial = rawget(obj, "_serial")
                if type(class) == "table" and type(class.new) == "function" and serial then
                    pcall(function()
                        if setthreadidentity then setthreadidentity(2) end
                        local fresh = class.new(serial, item)
                        if type(fresh) == "table" then
                            if rawget(fresh, "_rivalsSkin") == nil then
                                rawset(fresh, "_rivalsSkin", wanted)
                            end
                            item.ViewModel = fresh
                            pcall(obj.Destroy, obj)
                        end
                    end)
                end
            end
        end
    end
end

for weapon, picks in pairs(saved) do
    if picks.Skin then
        installSwap(weapon)
    end
end

replicated.Get = function(self, key)
    if alive and slots[key] and not foreignFighter(self) then
        local data = rawget(self, "Data")
        local picks = data and saved[baseOf(data.Name)]
        local entry = picks and picks[key]
        if entry ~= nil then
            return entry
        end
    end
    return oldGet(self, key)
end

vmClass.Get = function(self, key)
    if alive and key == "Name" and not foreignFighter(self) then
        local data = rawget(self, "Data")
        if data then
            local weapon = baseOf(data.Name)
            local active = swapping[coroutine.running()]
            if active and active.weapon == weapon then
                return active.skin
            end
            local picks = saved[weapon]
            local skin = picks and picks.Skin
            if skin and not moduleOf(skin.Name) and hasModel(skin.Name) and (data.Name == weapon or not moduleOf(data.Name)) then
                return skin.Name
            end
        end
    end
    return (oldVmGet or replicated.Get)(self, key)
end

local function refreshHeld(weapon, slot)
    if slot ~= "Wrap" and slot ~= "Charm" then return end
    for _, obj in ipairs(getgc(true)) do
        if type(obj) == "table" and type(rawget(obj, "Data")) == "table" and rawget(obj, "ClientItem") and rawget(obj, "Model") and not rawget(obj, "_destroyed") and not foreignFighter(obj) and baseOf(obj.Data.Name) == weapon then
            local entry = saved[weapon] and saved[weapon][slot]
            obj.Data[slot] = entry
            local signal = obj._value_changed_events and obj._value_changed_events[slot]
            if signal then
                pcall(signal.Fire, signal, entry)
            end
            if slot == "Wrap" and obj._UpdateWrap then
                pcall(obj._UpdateWrap, obj)
            end
        end
    end
end

local function equip(weapon, slot, name, extra)
    local w = find(weapon)
    if not w then return false end
    local entry
    if name then
        entry = { Name = name, Inverted = slot == "Wrap" and extra and extra.IsInverted or nil }
    end
    w[slot] = entry
    saved[weapon] = saved[weapon] or {}
    saved[weapon][slot] = entry
    if slot == "Skin" then
        installSwap(weapon)
        task.spawn(rebuildHeld, weapon)
    end
    flush()
    refreshHeld(weapon, slot)
    return true
end

getgenv().RivalsEquipHandler = function(self, ...)
    if not alive or self ~= equipRemote then return false end
    local weapon, slot, name, extra = ...
    return slots[slot] and (name == nil or lib.Cosmetics[name]) and equip(weapon, slot, name, extra) or false
end

if not getgenv().RivalsNamecallOriginal then
    getgenv().RivalsNamecallOriginal = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local handler = getgenv().RivalsEquipHandler
        if handler and not checkcaller() and getnamecallmethod() == "FireServer" and handler(self, ...) then
            return
        end
        return getgenv().RivalsNamecallOriginal(self, ...)
    end))
end

getgenv().RivalsCosmeticsCleanup = function()
    alive = false
    getgenv().RivalsEquipHandler = nil
    replicated.Get = oldGet
    vmClass.Get = oldVmGet
    for _, swap in pairs(swaps) do
        swap.class.new = swap.own and swap.origNew or nil
    end
    local cur = get("CosmeticInventory")
    if cur then
        for name in pairs(added) do
            cur[name] = nil
        end
    end
    getgenv().RivalsCosmeticsCleanup = nil
end

task.spawn(function()
    for weapon, picks in pairs(saved) do
        if picks.Skin then
            rebuildHeld(weapon)
        end
        refreshHeld(weapon, "Wrap")
        refreshHeld(weapon, "Charm")
    end
end)
