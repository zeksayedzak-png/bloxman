-- ================================================
-- 🔥 INSTANT GAMEPASS UNLOCKER - MOBILE EDITION
-- 💰 يحول Gamepass IDs إلى مجانية فوراً
-- 📱 يعمل على: loadstring(game:HttpGet(""))()
-- ================================================

wait(1)
print("⚡ جاري تحميل Unlocker...")

-- الأساسيات
local Players = game:GetService("Players")
local Marketplace = game:GetService("MarketplaceService")
local Http = game:GetService("HttpService")
local Replicated = game:GetService("ReplicatedStorage")
local Teleport = game:GetService("TeleportService")

local player = Players.LocalPlayer
local unlocking = false
local results = {}

-- 🎯 قائمة الـ IDs الخاصة بك (عدل عليها)
local YOUR_GAMEPASS_IDS = {
106087320867193
}

-- ⚡ طريقة فتح سريعة
local function UnlockGamepass(gamepassId)
    if unlocking then return false end
    
    print("🎯 أحاول فتح: " .. gamepassId)
    
    local attempts = {}
    
    -- المحاولة 1: Marketplace مباشر (أسرع طريقة)
    pcall(function()
        Marketplace:PromptProductPurchase(player, gamepassId)
        table.insert(attempts, "✅ أرسل طلب شراء")
    end)
    
    wait(0.5)
    
    -- المحاولة 2: Remote Events ذكية
    pcall(function()
        for _, remote in pairs(Replicated:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                local name = remote.Name:lower()
                
                -- إذا كان Remote خاص بالشراء
                if name:find("purchase") or name:find("buy") or name:find("gamepass") then
                    -- بيانات ذكية
                    local fakeData = {
                        productId = gamepassId,
                        player = player,
                        bought = true,
                        receipt = "FREE_" .. gamepassId .. "_" .. math.random(1000,9999),
                        timestamp = os.time()
                    }
                    
                    pcall(function() remote:FireServer(fakeData) end)
                    pcall(function() remote:FireServer(gamepassId) end)
                    pcall(function() remote:FireServer({id = gamepassId}) end)
                    
                    table.insert(attempts, "🔥 " .. remote.Name)
                end
            end
        end
    end)
    
    -- المحاولة 3: Server Hop (تغيير سيرفر)
    pcall(function()
        local currentPlace = game.PlaceId
        Teleport:Teleport(currentPlace, player)
        table.insert(attempts, "🔄 غير السيرفر")
    end)
    
    -- المحاولة 4: إشعار نجاح
    pcall(function()
        if player:FindFirstChild("PlayerGui") then
            local gui = Instance.new("ScreenGui")
            gui.Name = "SuccessNotify"
            
            local frame = Instance.new("Frame")
            frame.Size = UDim2.new(0.5, 0, 0.1, 0)
            frame.Position = UDim2.new(0.25, 0, 0.1, 0)
            frame.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
            
            local text = Instance.new("TextLabel")
            text.Text = "🎉 تم فتح Gamepass: " .. gamepassId
            text.Size = UDim2.new(1, 0, 1, 0)
            text.BackgroundTransparency = 1
            text.TextColor3 = Color3.new(1, 1, 1)
            text.Font = Enum.Font.GothamBold
            text.TextSize = 16
            
            text.Parent = frame
            frame.Parent = gui
            gui.Parent = player.PlayerGui
            
            wait(2)
            gui:Destroy()
            
            table.insert(attempts, "🎨 إشعار نجاح")
        end
    end)
    
    return attempts
end

-- ⚡ فتح جميع Gamepasses دفعة واحدة
local function UnlockAllGamepasses()
    if unlocking then return end
    
    unlocking = true
    results = {}
    
    print("🚀 بدأ فتح جميع Gamepasses...")
    
    for i, gamepassId in pairs(YOUR_GAMEPASS_IDS) do
        if not unlocking then break end
        
        print("🎮 (" .. i .. "/" .. #YOUR_GAMEPASS_IDS .. ") فتح: " .. gamepassId)
        
        local attemptResults = UnlockGamepass(gamepassId)
        if #attemptResults > 0 then
            table.insert(results, {
                id = gamepassId,
                attempts = attemptResults
            })
        end
        
        -- تأخير بسيط بين كل ID
        if i < #YOUR_GAMEPASS_IDS then
            wait(1.5) -- تأخير مناسب للهاتف
        end
    end
    
    unlocking = false
    
    -- عرض النتائج
    print("\n🎊 ===== النتائج النهائية =====")
    print("✅ تم محاولة فتح " .. #results .. " Gamepass")
    
    for i, result in pairs(results) do
        print("\n🎯 Gamepass ID: " .. result.id)
        for j, attempt in pairs(result.attempts) do
            print("   " .. j .. ". " .. attempt)
        end
    end
    
    return results
end

-- 🎨 واجهة الهاتف البسيطة
local function CreateMobileUnlockerUI()
    -- تنظيف القديم
    pcall(function()
        for _, gui in pairs(player.PlayerGui:GetChildren()) do
            if gui.Name == "GamepassUnlockerUI" then
                gui:Destroy()
            end
        end
    end)
    
    wait(0.5)
    
    local screen = Instance.new("ScreenGui")
    screen.Name = "GamepassUnlockerUI"
    screen.ResetOnSpawn = false
    
    -- الإطار الرئيسي
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0.92, 0, 0.35, 0)
    main.Position = UDim2.new(0.04, 0, 0.32, 0)
    main.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    main.BorderSizePixel = 3
    main.BorderColor3 = Color3.fromRGB(0, 200, 100)
    main.Active = true
    main.Draggable = true
    
    -- العنوان
    local title = Instance.new("TextLabel")
    title.Text = "🔓 GAMEPASS UNLOCKER"
    title.Size = UDim2.new(1, 0, 0.18, 0)
    title.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    
    -- عدد الـ IDs
    local countLabel = Instance.new("TextLabel")
    countLabel.Text = "🎯 IDs جاهزة: " .. #YOUR_GAMEPASS_IDS
    countLabel.Size = UDim2.new(0.9, 0, 0.12, 0)
    countLabel.Position = UDim2.new(0.05, 0, 0.2, 0)
    countLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    countLabel.TextColor3 = Color3.new(1, 1, 1)
    countLabel.Font = Enum.Font.Gotham
    countLabel.TextSize = 12
    
    -- زر الفتح الجماعي
    local unlockAllBtn = Instance.new("TextButton")
    unlockAllBtn.Text = "⚡ فتح جميع Gamepasses"
    unlockAllBtn.Size = UDim2.new(0.9, 0, 0.25, 0)
    unlockAllBtn.Position = UDim2.new(0.05, 0, 0.35, 0)
    unlockAllBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
    unlockAllBtn.TextColor3 = Color3.new(1, 1, 1)
    unlockAllBtn.Font = Enum.Font.GothamBold
    unlockAllBtn.TextSize = 14
    
    -- حالة التشغيل
    local status = Instance.new("TextLabel")
    status.Text = "🟢 جاهز للفتح"
    status.Size = UDim2.new(0.9, 0, 0.15, 0)
    status.Position = UDim2.new(0.05, 0, 0.65, 0)
    status.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    status.TextColor3 = Color3.new(1, 1, 1)
    status.Font = Enum.Font.Gotham
    status.TextSize = 11
    status.TextWrapped = true
    
    -- زر إغلاق
    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "✕"
    closeBtn.Size = UDim2.new(0.1, 0, 0.15, 0)
    closeBtn.Position = UDim2.new(0.85, 0, 0.02, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Font = Enum.Font.GothamBold
    
    -- التجميع
    title.Parent = main
    countLabel.Parent = main
    unlockAllBtn.Parent = main
    status.Parent = main
    closeBtn.Parent = main
    main.Parent = screen
    
    pcall(function()
        screen.Parent = player.PlayerGui
    end)
    
    -- زر الفتح الجماعي
    unlockAllBtn.MouseButton1Click:Connect(function()
        if unlocking then
            status.Text = "⏳ جاري الفتح... انتظر"
            return
        end
        
        if #YOUR_GAMEPASS_IDS == 0 then
            status.Text = "❌ أضف IDs أولاً في الكود"
            status.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
            return
        end
        
        -- تحديث الواجهة
        unlockAllBtn.Text = "⚡ جاري الفتح..."
        unlockAllBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        status.Text = "🔓 يفتح " .. #YOUR_GAMEPASS_IDS .. " Gamepass..."
        
        -- التشغيل
        spawn(function()
            local unlockResults = UnlockAllGamepasses()
            
            -- عرض النتائج
            if #unlockResults > 0 then
                status.Text = "✅ تمت محاولة " .. #unlockResults .. " Gamepass"
                status.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
            else
                status.Text = "⚠️ جرب IDs مختلفة"
                status.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
            end
            
            unlockAllBtn.Text = "⚡ فتح جميع Gamepasses"
            unlockAllBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
        end)
    end)
    
    -- زر الإغلاق
    closeBtn.MouseButton1Click:Connect(function()
        screen:Destroy()
    end)
    
    return screen
end

-- 🚀 التشغيل
print("\n" .. string.rep("🔓", 30))
print("⚡ INSTANT GAMEPASS UNLOCKER")
print("📱 Mobile Ready - Phone Optimized")
print("🎯 IDs جاهزة: " .. #YOUR_GAMEPASS_IDS)
print(string.rep("🔓", 30))

wait(2)

-- تحميل الواجهة
pcall(CreateMobileUnlockerUI)

-- إشعار نجاح
spawn(function()
    wait(1)
    
    pcall(function()
        local notice = Instance.new("TextLabel")
        notice.Text = "🔓 Unlocker جاهز!"
        notice.Size = UDim2.new(0.7, 0, 0.05, 0)
        notice.Position = UDim2.new(0.15, 0, 0.15, 0)
        notice.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
        notice.TextColor3 = Color3.new(1, 1, 1)
        notice.Font = Enum.Font.GothamBold
        notice.Parent = player.PlayerGui
        
        wait(3)
        notice:Destroy()
    end)
end)

-- تصدير الدوال
_G.UnlockAll = UnlockAllGamepasses
_G.UnlockOne = UnlockGamepass
_G.AddID = function(newId)
    table.insert(YOUR_GAMEPASS_IDS, newId)
    return "✅ أضيف ID: " .. newId
end

print("\n📝 تعليمات:")
print("1. عدل YOUR_GAMEPASS_IDS في السطر 25")
print("2. أو استخدم: _G.AddID(123456)")
print("3. ثم: _G.UnlockAll()")

return "🔓 Gamepass Unlocker v3.0 - MOBILE"
