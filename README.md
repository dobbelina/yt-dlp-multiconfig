# yt-dlp-multiconfig ![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
Browser utility for yt-dlp with multiple config files

yt-dlp-multiconfig is a utility to facilitate downloads in in all browsers with the popular  
yt-dlp program https://github.com/yt-dlp/yt-dlp

_**Features**_
- _Should work in all browsers_
- _3 different yt-dlp config options_
- _Debug mode keeps command-line window open_

**Instructions**  
Put yt-dlp-multiconfig.exe in a folder of your choice.  
First time you run it it will create a settings file called yt-dlp-multiconfig.ini in the same directory.  
Open that file with a text editor and edit the path to [yt-dlp.exe](https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe) <sup>Permalink</sup>   
A folder is also created called **presets**, where the **[3 config files](https://github.com/dobbelina/yt-dlp-multiconfig/tree/main/presets)** are located.  
The `-P` switch in the config files sets the download location for the videos/subtitles etc  
Please delete any pre-existing config files or they will interfere with this program.  

It is highly recommended to add yt-dlp.exe to the path variable [How to add path](https://www.architectryan.com/2018/03/17/add-to-the-path-on-windows-10/)  
It is also recommended to download [ffmpeg.exe](https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip) <sup>Permalink</sup> and put in the same folder as yt-dlp.exe,  
as well as the JavaScript runtime [deno.exe](https://github.com/denoland/deno/releases/latest/download/deno-x86_64-pc-windows-msvc.zip) <sup>Permalink</sup>   
(To get the latest solver scripts for deno you can add `--remote-components ejs:npm` to the config files)

If you want to change the shortcut key **Ctrl + p** to start the download process, you can do that  
in yt-dlp-multiconfig.ini, (Ctrl + any other key)  
To exit the program press **F4**  
**Esc** cancels an initiated download.

If you have several links on a page, right click and select "Copy link", then that link will be
downloaded instead of the current page link, when executing the download process.

**yt-dlp-multiconfig.ini Settings:**  
The `Preset1-3` options can be named anything you want, reflecting what you put in the config files.  
If you change to `Debug=on` yt-dlp will stay open for debugging purposes.  
For more thorough info add `--verbose` or `-vU` to the [config](https://github.com/dobbelina/yt-dlp-multiconfig/blob/main/presets/preset1.txt) file/s

Example below where yt-dlp.exe has no path because it's added to the path variable:
```
[Options]
ProgramPath=yt-dlp.exe
Preset1=mp4 video + subs separate
Preset2=mp4 video + subs embedded
Preset3=Subs only
Shortcut download Ctrl+=p
Debug=off
```

Download here: [yt-dlp-multiconfig.zip](https://github.com/dobbelina/yt-dlp-multiconfig/releases/latest/download/yt-dlp-multiconfig.zip)

![GitHub release (latest by date)](https://img.shields.io/github/downloads/dobbelina/yt-dlp-multiconfig/latest/total)
[![Visitors](https://api.visitorbadge.io/api/visitors?path=https%3A%2F%2Fgithub.com%2Fdobbelina%2Fyt-dlp-multiconfig&countColor=%23dce775&style=flat)](https://visitorbadge.io/status?path=https%3A%2F%2Fgithub.com%2Fdobbelina%2Fyt-dlp-multiconfig)  
(Windows only)  


## Screenshot

<p align="center"><img src="yt-dlp-multiconfig.png" width="600" /></p>





