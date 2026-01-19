#Requires AutoHotkey v1.1.0+
;==============================================================
; getSystemWindowsDirectory — Gets the system Windows directory path with API-first lookup and env-var fallback
;
; GitHub: https://github.com/SevenKeyboard/get-system-windows-directory
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_getSystemWindowsDirectory
{
    static _ := VersionManager_getSystemWindowsDirectory._init()
    _init()    {
        global
        GETSYSTEMWINDOWSDIRECTORY_VERSION := "1.0.0"
    }
}
getSystemWindowsDirectory()    {
    try  {
        size := dllCall("kernel32.dll\GetSystemWindowsDirectoryW", "Ptr",0, "UInt",0, "UInt")
        if (!size)
            throw
        varSetCapacity(buf, size * 2, 0)
        len := dllCall("kernel32.dll\GetSystemWindowsDirectoryW", "Ptr",&buf, "UInt",size, "UInt")
        if (!len)
            throw
        systemRoot := strGet(&buf, len, "UTF-16")
    }  catch  {
        envGet systemRoot, % "SystemRoot"
    }
    return systemRoot
}