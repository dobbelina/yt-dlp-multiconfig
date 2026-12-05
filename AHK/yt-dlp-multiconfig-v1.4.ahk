;@Ahk2Exe-SetCopyright    Dobbelina
;@Ahk2Exe-SetDescription  yt-dlp-multiconfig
;@Ahk2Exe-SetFileVersion   1.4.0.0
;@Ahk2Exe-SetProductName   yt-dlp-multiconfig.exe
;@Ahk2Exe-SetProductVersion   1.4.0.0

#Requires AutoHotkey v2.0
#SingleInstance Force
#include <UIA>

SetWorkingDir A_ScriptDir
dir := A_ScriptDir "\presets"
IniName := "yt-dlp-multiconfig.ini"

; Define supported browsers
GroupAdd("Browsers", "ahk_exe chrome.exe")
GroupAdd("Browsers", "ahk_exe msedge.exe")
GroupAdd("Browsers", "ahk_exe firefox.exe")
GroupAdd("Browsers", "ahk_exe vivaldi.exe")
GroupAdd("Browsers", "ahk_exe brave.exe")
GroupAdd("Browsers", "ahk_exe opera.exe")

if !FileExist(IniName) {
    IniWrite("C:\Path\To\yt-dlp.exe", IniName, "Options", "ProgramPath")
    IniWrite("mp4 video + subs separate", IniName, "Options", "Preset1")
    IniWrite("mp4 video + subs embedded", IniName, "Options", "Preset2")
    IniWrite("Subs only", IniName, "Options", "Preset3")
    IniWrite("p", IniName, "Options", "Shortcut download Ctrl+")
    IniWrite("off", IniName, "Options", "Debug")
    if !DirExist(dir)
    DirCreate(dir)
    if !FileExist("presets\preset1.txt")
    FileInstall("presets\preset1.txt", "presets\preset1.txt")
    if !FileExist("presets\preset2.txt")
    FileInstall("presets\preset2.txt", "presets\preset2.txt")
    if !FileExist("presets\preset3.txt")
    FileInstall("presets\preset3.txt", "presets\preset3.txt")
    MsgBox("Ini file created in same directory")
    ExitApp()
}

ProgramPath := Trim(IniRead(IniName, "Options", "ProgramPath"), ' "')
Preset1     := IniRead(IniName, "Options", "Preset1")
Preset2     := IniRead(IniName, "Options", "Preset2")
Preset3     := IniRead(IniName, "Options", "Preset3")
Shortcut    := IniRead(IniName, "Options", "Shortcut download Ctrl+")

ShowBanner("Download = Ctrl + " Shortcut " | F4 To Exit", "4e8af2", 380, 35, 16)
Hotkey("^" Shortcut, DoIt)

DoIt(*) {
    menuText := 'Press "1" ' Preset1 "`n" 'Press "2" ' Preset2 "`n" 'Press "3" ' Preset3
    ; Pass "Left" so all three options line up cleanly on the left
    menuGui := CreateBannerGui(menuText, "00CC00", 480, 85, 15, "Left")
    menuGui.Show("NoActivate")

    optFile := ""
    loop {
        if GetKeyState("1", "P") || GetKeyState("Numpad1", "P") {
            optFile := A_ScriptDir "\presets\preset1.txt"
            break
        } else if GetKeyState("2", "P") || GetKeyState("Numpad2", "P") {
            optFile := A_ScriptDir "\presets\preset2.txt"
            break
        } else if GetKeyState("3", "P") || GetKeyState("Numpad3", "P") {
            optFile := A_ScriptDir "\presets\preset3.txt"
            break
        } else if GetKeyState("Escape", "P") {
            menuGui.Destroy()
            return
        }
        Sleep(50)
    }

    menuGui.Destroy()
    DownloadWithPreset(optFile)
    A_Clipboard := ""
}


F4:: {
    ShowBanner("Closing Yt-dlp-multiconfig", "4e8af2", 310, 35, 16)
    ExitApp()
}

DownloadWithPreset(Opt) {
    global ProgramPath, IniName
    Debug := IniRead(IniName, "Options", "Debug", "off")
    url := ""

    ; 1. Check if clipboard already holds a valid URL
    if RegExMatch(A_Clipboard, "^https?:\/\/") {
        url := A_Clipboard
    }
    ; 2. Otherwise, grab the active tab URL directly from any open/active browser
    else if WinExist("ahk_group Browsers") {
        targetWin := WinActive("ahk_group Browsers") ? "A" : "ahk_group Browsers"
        try url := GetURL(targetWin, 1)
        if !RegExMatch(url, "^https?:\/\/")
            try url := GetURL(targetWin, 0) ; Fallback to address bar
    }


    if !RegExMatch(url, "^https?:\/\/") {
        ShowBanner("No valid URL found", "Cf9797", 240, 35, 16)
        return
    }

    if (Debug != "off")
        Run(A_ComSpec ' /k ""' ProgramPath '" --config-locations "' Opt '" "' url '""')
    else
        Run('"' ProgramPath '" --config-locations "' Opt '" "' url '"')
}

GetURL(winTitle := "A", fromDocument := 1) {
    static savedHwnd := 0, saved := 0, edgeTitle := "- Microsoft" Chr(0x200b) " Edge"
    if !(hWnd := WinExist(winTitle))
        throw TargetError("Window not found")

    if !saved || (hWnd != savedHwnd) {
        savedHwnd := hWnd, saved := {}, saved.Window := UIA.ElementFromHandle(hWnd)
        title := WinGetTitle(hWnd)
        saved.Type := InStr(title, edgeTitle) ? 2 : title ~= "- Vivaldi$" ? 3 : (InStr(WinGetClass(hWnd), "Mozilla") ? 1 : 0)
    }

    if fromDocument = 1 {
        if saved.Type = 1 { ; Mozilla / Firefox
            return saved.Window.FindElement({Type:"Document", IsOffscreen:0}).Value
        } else if saved.Type = 3 { ; Vivaldi
            return saved.Window.FindElement({Type:"Document", i:2}).Value
        } else { ; Chrome, Edge, Brave, Opera
            return UIA.ElementFromChromium(hWnd).FindFirst(UIA.TrueCondition, 1).Value
        }
    } else {
        if !saved.HasOwnProp("AddressBar")
            saved.AddressBar := saved.Window.FindElement({Type:"Edit"},, saved.Type = 0 ? -1 : 1)
        return saved.AddressBar.Value
    }
}

CreateBannerGui(text, bgColor, w, h, fontSize := 16, align := "Center") {
    g := Gui("-Caption +AlwaysOnTop +ToolWindow +Border")
    g.BackColor := bgColor
    ; Add horizontal padding when left-aligned so text doesn't touch the border
    g.MarginX := (align = "Left") ? 25 : 0
    g.MarginY := 12
    g.SetFont("s" fontSize " cFFFFFF bold", "Segoe UI")
    g.Add("Text", "w" w " " align, text)
    return g
}


ShowBanner(text, bgColor, w, h, fontSize := 16) {
    g := CreateBannerGui(text, bgColor, w, h, fontSize)
    g.Show("NoActivate")
    WinSetTransparent(0, g.Hwnd)

    alpha := 0
    loop 7 {
        alpha := Min(255, Round(alpha + 36.42))
        WinSetTransparent(alpha, g.Hwnd)
        Sleep(60)
    }
    WinSetTransparent("Off", g.Hwnd)
    Sleep(1215)

    loop 7 {
        alpha := Max(0, Round(alpha - 36.42))
        WinSetTransparent(alpha, g.Hwnd)
        Sleep(30)
    }
    g.Destroy()
}
