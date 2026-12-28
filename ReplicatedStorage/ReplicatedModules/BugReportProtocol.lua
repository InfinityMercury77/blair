-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
t1.REMOTES_PARENT_NAME = "Remotes"
t1.REMOTES_FOLDER_NAME = "BugReport"
t1.REMOTES = { RequestBugCapture = "RequestBugCapture", SubmitBugReport = "SubmitBugReport" }
t1.GATEWAY_CHANNELS = {
    RequestBugCapture = "bugReportCapture",
    SubmitBugReport = "bugReportSubmit"
}
t1.ELIGIBLE_ATTRIBUTE = "BugReporter"
t1.GUI_NAME = "BugReportGui"
t1.TOGGLE_KEY = Enum.KeyCode.F3
t1.TOGGLE_KEY_LABEL = "F3"
t1.BUTTON_CAPTION = "Report a bug"
t1.PAYLOAD_VERSION = 1
t1.TITLE_MAX = 100
t1.DESCRIPTION_MAX = 2000
t1.STEPS_MAX = 1500

function t1.TruncateChars(text: string, n1: number) -- line: 73
    do
        local characterCount = utf8.len(text)

        if characterCount == nil or n1 >= characterCount then
            return text
        end
    end
    local byteOffset = utf8.offset(text, n1 + 1)

    if not byteOffset then
        return text
    end

    return (string.sub(text, 1, byteOffset - 1))
end

t1.Kind = { Code = "code", Content = "content", Unsure = "unsure" }
t1.KIND_BUTTONS = { KindCode = "code", KindContent = "content", KindUnsure = "unsure" }
t1.DEFAULT_KIND = "unsure"
t1.CLIENT_CAPS = {
    LOG_LINES = 200,
    LOG_LINE_MAX = 500,
    OPEN_GUIS = 40,
    GUI_NAME_MAX = 50,
    NAME_MAX = 60,
    LIST_MAX = 12,
    FPS_SAMPLE_SECONDS = 0.5,
    LOOK_RANGE = 250,
    LOOK_PARTS = 30,
    PATH_MAX = 200
}
t1.LOG_TYPES = {
    MessageOutput = "output",
    MessageInfo = "info",
    MessageWarning = "warning",
    MessageError = "error"
}
t1.Reason = {
    Throttled = "Throttled",
    HourlyLimit = "HourlyLimit",
    NotAllowed = "NotAllowed",
    Busy = "Busy",
    TitleMissing = "TitleMissing",
    DescriptionMissing = "DescriptionMissing",
    InvalidText = "InvalidText",
    TooLong = "TooLong",
    NoApiAccess = "NoApiAccess",
    StoreFailed = "StoreFailed",
    CaptureFailed = "CaptureFailed",
    Unknown = "Unknown"
}
t1.ReasonCopy = {
    Throttled = "Please wait a moment before trying again.",
    HourlyLimit = "You have sent a lot of reports this hour. Try again later.",
    NotAllowed = "Bug reports are for developers and testers.",
    Busy = "Still sending the last report.",
    TitleMissing = "Add a short title first.",
    DescriptionMissing = "Describe what happened first.",
    InvalidText = "The text could not be read. Please retype it.",
    TooLong = "One of the boxes is too long.",
    NoApiAccess = "Not saved: this Studio session has no API access.",
    StoreFailed = "Could not save the report. Please try again.",
    CaptureFailed = "Could not capture the game state. It will be retaken when you send.",
    Unknown = "Something went wrong. Please try again."
}
t1.StatusCopy = {
    Capturing = "Capturing the game state...",
    Ready = "Ready to send.",
    Sending = "Sending...",
    Sent = "Bug report sent - thanks!"
}

return t1
