-- Painel Lua de demonstração para Roblox Studio
-- Coloque em StarterPlayerScripts como LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PainelPremium"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local red = Color3.fromRGB(255, 20, 35)
local dark = Color3.fromRGB(15, 15, 18)
local black = Color3.fromRGB(8, 8, 10)

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 950, 0, 530)
main.Position = UDim2.new(0.5, -475, 0.5, -265)
main.BackgroundColor3 = black
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = red
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = dark
title.Text = "BLOX FRUITS | SCRIPT PREMIUM"
title.TextColor3 = red
title.Font = Enum.Font.GothamBlack
title.TextSize = 23
title.Parent = main

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.new(0, 0, 0, 55)
sidebar.Size = UDim2.new(0, 150, 1, -55)
sidebar.BackgroundColor3 = dark
sidebar.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.new(0, 155, 0, 60)
content.Size = UDim2.new(0, 570, 1, -70)
content.BackgroundTransparency = 1
content.Parent = main

local assistant = Instance.new("Frame")
assistant.Position = UDim2.new(0, 730, 0, 60)
assistant.Size = UDim2.new(0, 210, 1, -70)
assistant.BackgroundColor3 = dark
assistant.Parent = main

local ac = Instance.new("UICorner")
ac.CornerRadius = UDim.new(0, 8)
ac.Parent = assistant

local astroke = Instance.new("UIStroke")
astroke.Color = red
astroke.Thickness = 1
astroke.Parent = assistant

local chatTitle = Instance.new("TextLabel")
chatTitle.Size = UDim2.new(1, 0, 0, 45)
chatTitle.BackgroundTransparency = 1
chatTitle.Text = "IA Assistant"
chatTitle.TextColor3 = red
chatTitle.Font = Enum.Font.GothamBold
chatTitle.TextSize = 18
chatTitle.Parent = assistant

local chat = Instance.new("TextLabel")
chat.Position = UDim2.new(0, 8, 0, 50)
chat.Size = UDim2.new(1, -16, 0, 220)
chat.BackgroundColor3 = black
chat.TextColor3 = Color3.new(1, 1, 1)
chat.Text = "Painel de demonstração pronto!\n\nDigite comandos para alterar os switches."
chat.TextWrapped = true
chat.Font = Enum.Font.Gotham
chat.TextSize = 13
chat.Parent = assistant

local input = Instance.new("TextBox")
input.Position = UDim2.new(0, 8, 1, -45)
input.Size = UDim2.new(1, -16, 0, 35)
input.BackgroundColor3 = black
input.PlaceholderText = "Digite aqui..."
input.Text = ""
input.TextColor3 = Color3.new(1,1,1)
input.Font = Enum.Font.Gotham
input.TextSize = 13
input.Parent = assistant

local buttons = {}

local function createToggle(parent, name, x, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 260, 0, 35)
    btn.Position = UDim2.new(0, x, 0, y)
    btn.BackgroundColor3 = dark
    btn.Text = name .. "   [OFF]"
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.Parent = parent

    local border = Instance.new("UIStroke")
    border.Color = red
    border.Thickness = 1
    border.Parent = btn

    local enabled = false

    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.Text = name .. (enabled and "   [ON]" or "   [OFF]")
        btn.BackgroundColor3 = enabled and Color3.fromRGB(65, 10, 15) or dark
    end)

    buttons[string.lower(name)] = function(value)
        enabled = value
        btn.Text = name .. (enabled and "   [ON]" or "   [OFF]")
        btn.BackgroundColor3 = enabled and Color3.fromRGB(65, 10, 15) or dark
    end

    return btn
end

local pages = {}

local function createPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundColor3 = black
    page.Visible = false
    page.Parent = content

    pages[name] = page
    return page
end

local function createTab(name)
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(1, -10, 0, 38)
    tab.Position = UDim2.new(0, 5, 0, #buttons * 0)
    tab.BackgroundColor3 = dark
    tab.Text = name
    tab.TextColor3 = Color3.new(1,1,1)
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 14
    tab.Parent = sidebar

    return tab
end

local tabNames = {
    "Inicio",
    "Auto Farm",
    "Armas e Espadas",
    "Frutas e Racas",
    "Teleporte",
    "Misc",
    "Visual",
    "Configuracoes",
    "IA Assistant"
}

local tabs = {}

for i, name in ipairs(tabNames) do
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(1, -10, 0, 36)
    tab.Position = UDim2.new(0, 5, 0, 5 + (i-1)*40)
    tab.BackgroundColor3 = dark
    tab.Text = name
    tab.TextColor3 = Color3.new(1,1,1)
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 12
    tab.Parent = sidebar

    tabs[name] = tab
end

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
end

local home = createPage("Inicio")

local welcome = Instance.new("TextLabel")
welcome.Size = UDim2.new(1, -20, 0, 150)
welcome.Position = UDim2.new(0, 10, 0, 20)
welcome.BackgroundColor3 = dark
welcome.Text = "Painel Premium\n\nInterface de testes para projetos Lua."
welcome.TextColor3 = red
welcome.Font = Enum.Font.GothamBlack
welcome.TextSize = 22
welcome.Parent = home

local farm = createPage("Auto Farm")
createToggle(farm, "Auto Farm Level", 10, 10)
createToggle(farm, "Auto Farm Maestria", 10, 55)
createToggle(farm, "Auto Farm Boss", 10, 100)
createToggle(farm, "Auto Farm Elite", 10, 145)
createToggle(farm, "Auto Farm Cake Prince", 10, 190)

local weapons = createPage("Armas e Espadas")
createToggle(weapons, "Pegar Tushita", 10, 10)
createToggle(weapons, "Pegar Yama", 10, 55)
createToggle(weapons, "Pegar CDK", 10, 100)
createToggle(weapons, "Pegar Soul Guitar", 10, 145)
createToggle(weapons, "Pegar Shark Anchor", 10, 190)

local fruits = createPage("Frutas e Racas")
createToggle(fruits, "Auto Usar Fruit", 10, 10)
createToggle(fruits, "Trocar Raca", 10, 55)
createToggle(fruits, "Awakening Automatico", 10, 100)
createToggle(fruits, "Auto Race V4", 10, 145)
createToggle(fruits, "Haki Automatico", 10, 190)

local teleport = createPage("Teleporte")
createToggle(teleport, "Teleporte Mundo 1", 10, 10)
createToggle(teleport, "Teleporte Mundo 2", 10, 55)
createToggle(teleport, "Teleporte Mundo 3", 10, 100)

local misc = createPage("Misc")
createToggle(misc, "Auto Bounty", 10, 10)
createToggle(misc, "Auto Honor", 10, 55)
createToggle(misc, "Auto Raid", 10, 100)
createToggle(misc, "Auto Trial", 10, 145)

local visual = createPage("Visual")
createToggle(visual, "ESP Players", 10, 10)
createToggle(visual, "ESP Mobs", 10, 55)
createToggle(visual, "ESP Bosses", 10, 100)
createToggle(visual, "Mostrar Distance", 10, 145)

local settings = createPage("Configuracoes")
createToggle(settings, "Modo Performance", 10, 10)
createToggle(settings, "Anti AFK", 10, 55)

local ai = createPage("IA Assistant")

local aiText = Instance.new("TextLabel")
aiText.Size = UDim2.new(1, -20, 0, 80)
aiText.Position = UDim2.new(0, 10, 0, 10)
aiText.BackgroundColor3 = dark
aiText.Text = "Digite um comando abaixo para controlar os switches."
aiText.TextColor3 = red
aiText.TextWrapped = true
aiText.Font = Enum.Font.Gotham
aiText.TextSize = 14
aiText.Parent = ai

local function openTab(name)
    showPage(name)
end

for name, tab in pairs(tabs) do
    tab.MouseButton1Click:Connect(function()
        if pages[name] then
            openTab(name)
        elseif name == "IA Assistant" then
            openTab("IA Assistant")
        end
    end)
end

showPage("Inicio")

input.FocusLost:Connect(function(enter)
    if not enter then return end

    local command = string.lower(input.Text)
    local found = false

    for name, toggle in pairs(buttons) do
        if string.find(command, name, 1, true) then
            toggle(true)
            found = true
        end
    end

    chat.Text = found
        and "Comando reconhecido! Switch alterado no painel."
        or "Comando nao reconhecido. Digite o nome de um switch existente."

    input.Text = ""
end)
