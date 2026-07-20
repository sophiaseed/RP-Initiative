------------------------------------------------------------
-- RP Initiative
-- Main Window
------------------------------------------------------------

local ADDON_NAME, RPI = ...

RPI.UI = RPI.UI or {}

RPI.UI.MainWindow = {}


------------------------------------------------------------
-- Setup
------------------------------------------------------------

local function SetupFrame()

    local frame = RPI_MainWindow

    if not frame then
        return
    end


    frame:SetBackdrop(
    {
        bgFile = "Interface/DialogFrame/UI-DialogBox-Background",
        edgeFile = "Interface/DialogFrame/UI-DialogBox-Border",
        tile = true,
        tileSize = 32,
        edgeSize = 32,
        insets =
        {
            left = 8,
            right = 8,
            top = 8,
            bottom = 8,
        },
    })


    frame:SetFrameStrata("DIALOG")


    --------------------------------------------------------
    -- Title
    --------------------------------------------------------

    local title = frame:CreateFontString(
        nil,
        "OVERLAY",
        "GameFontHighlightLarge"
    )

    title:SetPoint(
        "TOP",
        frame,
        "TOP",
        0,
        -20
    )

    title:SetText(
        "RP Initiative"
    )


    --------------------------------------------------------
    -- Content
    --------------------------------------------------------

    local content = frame:CreateFontString(
        nil,
        "OVERLAY",
        "GameFontNormal"
    )

    content:SetPoint(
        "CENTER",
        frame,
        "CENTER"
    )

    content:SetText(
        "No Active Scene\n\nCreate a scene to begin tracking roleplay."
    )


    --------------------------------------------------------
    -- Close Button
    --------------------------------------------------------

    local close =
        CreateFrame(
            "Button",
            nil,
            frame,
            "UIPanelCloseButton"
        )

    close:SetPoint(
        "TOPRIGHT",
        frame,
        "TOPRIGHT",
        -5,
        -5
    )


    --------------------------------------------------------
    -- Dragging
    --------------------------------------------------------

    frame:RegisterForDrag(
        "LeftButton"
    )

    frame:SetScript(
        "OnDragStart",
        function(self)
            self:StartMoving()
        end
    )

    frame:SetScript(
        "OnDragStop",
        function(self)
            self:StopMovingOrSizing()
        end
    )

end


------------------------------------------------------------
-- Show
------------------------------------------------------------

function RPI.UI.MainWindow:Show()

    SetupFrame()

    if RPI_MainWindow then
        RPI_MainWindow:Show()
    end

end


------------------------------------------------------------
-- Hide
------------------------------------------------------------

function RPI.UI.MainWindow:Hide()

    if RPI_MainWindow then
        RPI_MainWindow:Hide()
    end

end