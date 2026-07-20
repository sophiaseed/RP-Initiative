------------------------------------------------------------
-- RP Initiative
-- Logger
------------------------------------------------------------

local ADDON_NAME, RPI = ...

RPI.Logger = {}

------------------------------------------------------------
-- Internal Logging
------------------------------------------------------------

function RPI.Logger:Print(message)

    print(
        "|cff33ff99RP Initiative|r: "
        .. tostring(message)
    )

end