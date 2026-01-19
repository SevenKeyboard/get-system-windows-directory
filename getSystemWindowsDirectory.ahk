#Requires AutoHotkey v2.0.0+
;==============================================================
; getSystemWindowsDirectory — Gets the system Windows directory path with API-first lookup and env-var fallback
;
; GitHub: https://github.com/SevenKeyboard/get-system-windows-directory
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_getSystemWindowsDirectory
{
    static _ := this._init()
    static _init()    {
        global
        GETSYSTEMWINDOWSDIRECTORY_VERSION := "1.0.0"
    }
}
getSystemWindowsDirectory()    {
    try  {
        if (!size := dllCall("kernel32.dll\GetSystemWindowsDirectoryW", "Ptr",0, "UInt",0, "UInt"))
            throw
        if (!len := dllCall("kernel32.dll\GetSystemWindowsDirectoryW", "Ptr",buf := buffer(size * 2, 0), "UInt",size, "UInt"))
            throw
        systemRoot := strGet(buf, len, "UTF-16")
    }  catch  {
        systemRoot := envGet("SystemRoot")
    }
    return systemRoot
}