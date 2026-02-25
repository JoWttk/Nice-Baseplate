local toolbar = plugin:CreateToolbar("Nice Baseplate")
local button = toolbar:CreateButton(
	"Nice Baseplate",
	"Change Baseplate",
	"rbxassetid://139475658"
)

local UI = script.Parent:WaitForChild("Main")

local Color = script.Parent:WaitForChild("Color")
local Texture = script.Parent:WaitForChild("Textures")

local info = DockWidgetPluginGuiInfo.new(
	Enum.InitialDockState.Float,
	true,
	false,
	480,
	320,
	150,
	150
)

local widget = plugin:CreateDockWidgetPluginGuiAsync(
	"Nice Baseplate",
	info
)

widget.Title = "Nice Baseplate"

UI.Size = UDim2.new(.95,0,.95,0)
UI.AnchorPoint = Vector2.new(.5,.5)
UI.Position = UDim2.new(.5,0,.5,0)
UI.Parent = widget

button.Click:Connect(function()
	widget.Enabled = not widget.Enabled
end)

function onTexture(v)
	local baseplate = workspace:FindFirstChild("Baseplate")
	if not baseplate then
		warn("No baseplate found in: workspace")
		return
	end

	local ButtonName = v.Name
	local ButtonColor = Color[ButtonName]
	local ButtonTexture : Texture = Texture[ButtonName]:Clone()

	if ButtonColor then
		baseplate.Color = ButtonColor.Value
	end

	for a,b in baseplate:GetDescendants() do
		if b:IsA("Texture") then
			b:Destroy()
		end
	end

	if ButtonTexture then
		ButtonTexture.Name = "Texture"
		ButtonTexture.Parent = baseplate
	end

	widget.Enabled = false
end

function onMaterial(v)
	local baseplate = workspace:FindFirstChild("Baseplate")
	if not baseplate then
		warn("No baseplate found in: workspace")
		return
	end
	
	for a,b in baseplate:GetDescendants() do
		if b:IsA("Texture") then
			b:Destroy()
		end
	end
	
	baseplate.Material = Enum.Material[v.Name]
end

for _, v in pairs(UI:GetDescendants()) do
	if v:IsA("ImageButton") then
		v.MouseButton1Click:Connect(function()
			if v:GetAttribute("Type") and v:GetAttribute("Type") == "Texture" then
				onTexture(v)
			else
				onMaterial(v)
			end
		end)
	end
end