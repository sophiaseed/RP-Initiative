------------------------------------------------------------
-- RP Initiative
-- Bootstrap
------------------------------------------------------------

local ADDON_NAME, RPI = ...


------------------------------------------------------------
-- Initialize
------------------------------------------------------------

function RPI:Initialize()

    self.Logger:Print(
        "Framework initialized."
    )


    if RPI_MainWindow then

        self.Logger:Print(
            "Main window loaded."
        )

    end


    --------------------------------------------------------
    -- Slash Command Registration
    --------------------------------------------------------

    SLASH_RPINITIATIVE1 = "/rpi"

    SlashCmdList["RPINITIATIVE"] = function()

        if RPI.UI
           and RPI.UI.MainWindow then

            RPI.UI.MainWindow:Show()

        else

            RPI.Logger:Print(
                "UI not initialized."
            )

        end

    end


    self.Logger:Print(
        "/rpi command registered."
    )

end