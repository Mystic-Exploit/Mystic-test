local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/refs/heads/main/dist/main.lua"))()


local Window = WindUI:CreateWindow({
    Title = "Mystic Hub",
    Icon = "rbxassetid://134011789887096",
    Author = "Mystic-Ontop",
    Folder = "Mystic-Exploit​",
    Size = UDim2.fromOffset(580, 460),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),
    Transparent = true,
    Theme = "Dark",
    Resizable = true,
    SideBarWidth = 200,
    BackgroundImageTransparency = 0.42,
    HideSearchBar = true,
    ScrollBarEnabled = false,
    User = {
        Enabled = true,
        Anonymous = true,
        Callback = function()
            print("clicked")
        end,
    },
    KeySystem = {
        Key = { "OWNER​MYSTIC", "OWNER​" },
        Note = "Example Key System.",
        Thumbnail = {
            Image = "rbxassetid://134011789887096",
            Title = "Thumbnail",
        },
        URL = "https://blox-script.com/get-key",
        SaveKey = false,
    },
})
})


local Tab_Main = Window:CreateTab("Main")

Tab_Main:Button({
    Title = "Test Button",
    Callback = function()
        print("Button clicked!")
        WindUI:Notify({Title = "Test", Description = "Button clicked!", Duration = 2})
    end
})

Tab_Main:Toggle({
    Title = "Test Toggle",
    Default = false,
    Callback = function(state)
        print("Toggle state:", state)
        if state then
            WindUI:Notify({Title = "Toggle", Description = "Enabled", Duration = 1.5})
        else
            WindUI:Notify({Title = "Toggle", Description = "Disabled", Duration = 1.5})
        end
    end
})

Tab_Main:Slider({
    Title = "Test Slider",
    Min = 0,
    Max = 100,
    Default = 50,
    Callback = function(value)
        print("Slider value:", value)
    end
})
