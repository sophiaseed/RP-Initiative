------------------------------------------------------------
-- RP Initiative
-- Main Entry Point
------------------------------------------------------------

local ADDON_NAME, RPI = ...

------------------------------------------------------------
-- Namespace Setup
------------------------------------------------------------

RPI.Name = "RP Initiative"
RPI.Version = "0.1.0-alpha.2"

------------------------------------------------------------
-- Saved Variables
------------------------------------------------------------

RPInitiativeDB =
    RPInitiativeDB or {}

------------------------------------------------------------
-- Event Frame
------------------------------------------------------------

local frame = CreateFrame("Frame")

frame:RegisterEvent("ADDON_LOADED")

frame:SetScript(
    "OnEvent",
    function(_, event, addonName)

        if addonName ~= ADDON_NAME then
            return
        end

        RPI:Initialize()

        RPI.Logger:Print(
            string.format(
                "%s v%s loaded.",
                RPI.Name,
                RPI.Version
            )
        )

    end
)