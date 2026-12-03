;@Ahk2Exe-SetCopyright    Dobbelina
;@Ahk2Exe-SetDescription  svtplay-dl-helper
;@Ahk2Exe-SetFileVersion   1.1.0.0
;@Ahk2Exe-SetProductName   svtplay-dl-helper.exe
;@Ahk2Exe-SetProductVersion   1.1.0.0

#NoEnv
SetBatchLines, -1
SetWorkingDir %A_ScriptDir%
dir = %A_ScriptDir%\presets2
IniName = svtplay-dl.ini

if !FileExist(IniName)
{
IniWrite, Path to executable with double ""double"" quotes if space in filepath, %IniName%, Options, ProgramPath
IniWrite, Download Video And Subtitles Merged, %IniName%, Options, Preset1
IniWrite, Download Video And Subtitles Separate, %IniName%, Options, Preset2
IniWrite, Download Subtitles Only, %IniName%, Options, Preset3
IniWrite, p, %IniName%, Options, Shortcut download Ctrl+
IniWrite, c, %IniName%, Options, Firefox Shortcut Alt+
IniWrite, off, %IniName%, Options, Debug
FileCreateDir, %dir%
FileInstall presets2\preset1.txt, presets2\preset1.txt
FileInstall presets2\preset2.txt, presets2\preset2.txt
FileInstall presets2\preset3.txt, presets2\preset3.txt
MsgBox Ini file in same diretory
ExitApp
}
IniRead, ProgramPath, svtplay-dl.ini, Options, ProgramPath
IniRead, Preset1, svtplay-dl.ini, Options, Preset1
IniRead, Preset2, svtplay-dl.ini, Options, Preset2
IniRead, Preset3, svtplay-dl.ini, Options, Preset3
IniRead, Shortcut, svtplay-dl.ini, Options, Shortcut download Ctrl+
IniRead, Firefox, svtplay-dl.ini, Options, Firefox Shortcut Alt+


Progress,B2 fs18 c0 zh0  w350 h30 CW4e8af2 CTFFFFFF cbBlack,Download = Ctrl + %Shortcut% F4 To Exit ,, svtplay-dl-Notification
Fader()

Hotkey,^%Shortcut%,DoIt
Return

DoIt:
Progress,B2 fs16 c0 zh0  w500 h80 CW00CC00 CTFFFFFF,Press "1" %Preset1%`nPress "2" %Preset2%`nPress "3" %Preset3%
Loop {
If (getKeyState("1", "P")) or (getKeyState("Numpad1", "P"))
gosub, Label1
else if (getKeyState("2", "P")) or (getKeyState("Numpad2", "P"))
gosub, Label2
else if (getKeyState("3", "P")) or (getKeyState("Numpad3", "P"))
gosub, Label3
Sleep 50
}
return

label1:
Opt = %A_ScriptDir%\presets2\preset1.txt
DownloadWithPreset(Opt)
clipboard := ""
Exit

label2:
Opt = %A_ScriptDir%\presets2\preset2.txt
DownloadWithPreset(Opt)
clipboard := ""
Exit

label3:
Opt = %A_ScriptDir%\presets2\preset3.txt
DownloadWithPreset(Opt)
clipboard := ""
Exit

F4::
Progress,B2 fs18 c0 zh0  w290 h30 CW4e8af2 CTFFFFFF cbBlack,Closing Svtplay-dl Helper,, svtplay-dl-Notification
Fader()
ExitApp

DownloadWithPreset(Opt) {
  global ProgramPath, Firefox
  IniRead, Debug, svtplay-dl.ini, Options, Debug
  Progress, off
  if !RegExMatch(clipboard, "^https?:\/\/") {
	Clipboard := ""
    Loop, 3
    {
      Send, !%Firefox%
      ClipWait, 0.5
      if RegExMatch(clipboard, "^https?:\/\/")
        break
    }
    if !RegExMatch(clipboard, "^https?:\/\/") {
	Progress, B2 fs18 c0 zh0 w225 h30 CWCf9797 CTFFFFFF, No valid URL found,, svtplay-dl-Notification
	Fader()
      return
	}
    }
  url := clipboard
  if (Debug != "off") {
    Run, %comspec% /k %ProgramPath% --config "%Opt%"  "%url%"
  }
  else {
    Run, %ProgramPath% --config "%Opt%" "%url%"
  }
}

Fader(){
Iterations =
 Loop, 7
{
 Iterations +=36.42
    WinSet, Transparent, %Iterations%, svtplay-dl-Notification
    Sleep, 60
}
WinSet, TransColor, Off, svtplay-dl-Notification
Sleep, 1215
 Loop, 7
{
 Iterations -= 36.42
    WinSet, Transparent, %Iterations%, svtplay-dl-Notification
    Sleep, 30
}
Progress, off
WinSet, TransColor, Off, svtplay-dl-Notification
return
}
