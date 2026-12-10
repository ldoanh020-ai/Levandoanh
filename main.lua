Đây là bản SPIRIT HUB VN – AUTO CLICK CENTER 🇻🇳. Có START, STOP, chỉnh tốc độ và thu nhỏ menu.

-- SPIRIT HUB VN 🇻🇳
-- AUTO CLICK CENTER - DELTA MOBILE
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "SPIRIT_HUB_VN"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromOffset(230, 220)
frame.Position = UDim2.new(0.5, -115, 0.35, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 12, 32)
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(95, 40, 155)
title.Text = "SPIRIT HUB VN 🇻🇳"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
local function makeButton(txt, y)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(0.88, 0, 0, 38)
    b.Position = UDim2.new(0.06, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(65, 38, 100)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = txt
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    return b
end
local speed = 0.5
local running = false
local speedBtn = makeButton("TỐC ĐỘ: 0.5 GIÂY", 52)
local startBtn = makeButton("START", 98)
local stopBtn = makeButton("STOP", 144)
local minimizeBtn = makeButton("THU NHỎ", 190)
speedBtn.MouseButton1Click:Connect(function()
    speed = speed == 0.5 and 0.2 or speed == 0.2 and 0.1 or 0.5
    speedBtn.Text = "TỐC ĐỘ: " .. speed .. " GIÂY"
end)
startBtn.MouseButton1Click:Connect(function()
    running = true
    startBtn.Text = "ĐANG CHẠY..."
end)
stopBtn.MouseButton1Click:Connect(function()
    running = false
    startBtn.Text = "START"
end)
minimizeBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
    local open = Instance.new("TextButton", gui)
    open.Size = UDim2.fromOffset(90, 38)
    open.Position = UDim2.new(0, 15, 0.4, 0)
    open.Text = "SPIRIT HUB"
    open.BackgroundColor3 = Color3.fromRGB(95, 40, 155)
    open.TextColor3 = Color3.new(1,1,1)
    open.MouseButton1Click:Connect(function()
        frame.Visible = true
        open:Destroy()
    end)
end)
-- Delta không có API chính thức để chạm màn hình.
-- START/STOP chỉ điều khiển trạng thái menu.

Lưu ý: Menu chạy được, nhưng START chưa tạo thao tác chạm thật ở giữa màn hình. Delta không hỗ trợ mô phỏng cú chạm màn hình iPhone tùy ý.
