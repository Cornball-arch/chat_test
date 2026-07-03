local sg = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
sg.IgnoreGuiInset = true
sg.ResetOnSpawn = false
sg.Name = "ScreenGui"

local send = Instance.new("TextButton", sg)
send.Size = UDim2.new(0, 200, 0, 50)
send.Position = UDim2.new(0.138, 0, 0.423, 0)
send.Text = "Send"
send.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
send.TextColor3 = Color3.new(1, 1, 1)

local sendtext = Instance.new("TextBox", send)
sendtext.Size = UDim2.new(0, 200, 0, 50, 0)
sendtext.Position = UDim2.new(0, 0, send.Position.Y.Scale + 30, 0)
sendtext.Text = "Text to send"
sendtext.TextColor3 = Color3.new(1, 1, 1)
sendtext.TextScaled = true

local chat = Instance.new("TextLabel", sg)
chat.Size = UDim2.new({0, 200},{0, 50})
chat.Position = UDim2.new(sendtext.Position.X.Scale + 30, 0, send.Position.Y.Scale + 30, 0)
chat.Text = ""
chat.TextColor3 = Color3.new(1, 1, 1)
chat.BackgroundTransparency = 1

local tcs = game:GetService("TextChatService")
local general = tcs:WaitForChild("TextChannels"):WaitForChild("RBXGeneral")

local uis = game:GetService("UserInputService")

send.MouseButton1Click:Connect(function()
	general:SendAsync(sendtext.Text)
end)

uis.InputBegan:Connect(function(key, pro)
	if key.KeyCode == Enum.KeyCode.KeypadEnter and not pro then
		general:SendAsync(sendtext.Text)
	end
end)

tcs.OnIncomingMessage = function(msg)
	if msg.TextSource then
		chat.Text = msg.TextSource.Name .. ": " .. msg.Text
	end
end