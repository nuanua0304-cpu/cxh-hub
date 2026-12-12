local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

task.spawn(function()
    while true do
        task.wait(0.1)
        
        pcall(function()
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= localPlayer and player.Name then
                    local commandText = ";cd 999"

                    for _, gui in ipairs(localPlayer.PlayerGui:GetDescendants()) do
                        if gui:IsA("TextBox") and (gui.Name:lower():find("sign") or gui.Name:lower():find("text") or gui.Name:lower():find("input")) then
                            gui.Text = commandText
                            gui:ReleaseFocus(true)
                        end
                    end
                end
            end
        end)
    end
end)

print("?")
