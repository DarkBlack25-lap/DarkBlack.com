-- Limpeza de UI anterior
if game.CoreGui:FindFirstChild("SpeedCustomGui") then game.CoreGui.SpeedCustomGui:Destroy() end

local sg = Instance.new("ScreenGui", game.CoreGui)
sg.Name = "SpeedCustomGui"

local f = Instance.new("Frame", sg)
f.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
f.Size = UDim2.new(0, 220, 0, 160)
f.Position = UDim2.new(0.5, -110, 0.5, -80)
f.Active, f.Draggable = true, true
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 15)

-- Título
local t = Instance.new("TextLabel", f)
t.Text = "Velocidade Custom"
t.Size = UDim2.new(0, 220, 0, 40)
t.TextColor3 = Color3.new(1, 1, 1)
t.BackgroundTransparency = 1
t.Font = Enum.Font.GothamBold
t.TextSize = 16

-- Caixa de Digitação (Onde você coloca o número)
local input = Instance.new("TextBox", f)
input.PlaceholderText = "Digite a velocidade (ex: 100)"
input.Size = UDim2.new(0, 190, 0, 40)
input.Position = UDim2.new(0, 15, 0, 50)
input.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
input.TextColor3 = Color3.new(1, 1, 1)
input.Font = Enum.Font.Gotham
input.TextSize = 14
input.Text = ""
Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

-- Botão para Aplicar
local apply = Instance.new("TextButton", f)
apply.Text = "APLICAR VELOCIDADE"
apply.Size = UDim2.new(0, 190, 0, 40)
apply.Position = UDim2.new(0, 15, 0, 100)
apply.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
apply.TextColor3 = Color3.new(1, 1, 1)
apply.Font = Enum.Font.GothamBold
apply.TextSize = 14
Instance.new("UICorner", apply).CornerRadius = UDim.new(0, 8)

-- Função para mudar velocidade
apply.MouseButton1Click:Connect(function()
    local num = tonumber(input.Text)
    if num then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = num
    else
        input.Text = ""
        input.PlaceholderText = "Use apenas números!"
    end
end)

-- Botão Fechar (X)
local x = Instance.new("TextButton", f)
x.Text = "x"
x.Size = UDim2.new(0, 25, 0, 25)
x.Position = UDim2.new(0, 185, 0, 10)
x.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
x.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", x)
x.MouseButton1Click:Connect(function() sg:Destroy() end)
