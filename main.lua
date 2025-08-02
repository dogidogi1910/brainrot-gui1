-- ✅ Secure Mode включён
getgenv().SecureMode = true

-- 🔄 Загрузка Rayfield UI библиотеки
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()

-- 🌌 Окно GUI
local Window = Rayfield:CreateWindow({
   Name = "🧠 Brainrot GUI | Secure",
   LoadingTitle = "Loading...",
   LoadingSubtitle = "UI Secured",
   ConfigurationSaving = {
       Enabled = false
   },
   Discord = {
       Enabled = false
   },
   KeySystem = false,
   ToggleUIKeybind = Enum.KeyCode.K
})

-- 🧩 Вкладка Misc
local MiscTab = Window:CreateTab("🧩 Misc", 4483362458)

-- 🚀 Fly Bypass
MiscTab:CreateButton({
   Name = "🚀 Fly Bypass",
   Callback = function()
       local UIS = game:GetService("UserInputService")
       local RunService = game:GetService("RunService")
       local Players = game:GetService("Players")
       local LocalPlayer = Players.LocalPlayer
       local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
       local hrp = char:WaitForChild("HumanoidRootPart")
       local bv = Instance.new("BodyVelocity", hrp)
       bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
       local dir = Vector3.zero

       UIS.InputBegan:Connect(function(input)
           if input.KeyCode == Enum.KeyCode.W then dir = Vector3.new(0, 0, -1) end
           if input.KeyCode == Enum.KeyCode.S then dir = Vector3.new(0, 0, 1) end
           if input.KeyCode == Enum.KeyCode.A then dir = Vector3.new(-1, 0, 0) end
           if input.KeyCode == Enum.KeyCode.D then dir = Vector3.new(1, 0, 0) end
       end)

       RunService.RenderStepped:Connect(function()
           bv.Velocity = (workspace.CurrentCamera.CFrame:VectorToWorldSpace(dir)) * 200
       end)
   end
})

-- 🧱 Проход через стены
MiscTab:CreateButton({
   Name = "🧱 Wall Phase",
   Callback = function()
       local RunService = game:GetService("RunService")
       local Players = game:GetService("Players")
       local LocalPlayer = Players.LocalPlayer
       Rayfield:Notify({ Title = "Wall Phase", Content = "NoClip Enabled", Duration = 4 })
       RunService.Stepped:Connect(function()
           for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
               if v:IsA("BasePart") then
                   v.CanCollide = false
               end
           end
       end)
   end
})

-- 🧠 Украсть Brainrot
MiscTab:CreateButton({
   Name = "🧠 Steal Brainrot",
   Callback = function()
       local Players = game:GetService("Players")
       local LocalPlayer = Players.LocalPlayer
       local brainrot = workspace:FindFirstChild("Brainrot")
       local char = LocalPlayer.Character
       if brainrot and char and char:FindFirstChild("HumanoidRootPart") then
           char.HumanoidRootPart.CFrame = brainrot.CFrame
       end
   end
})
