#Requires AutoHotkey v2.0

#Include Constants.ahk
#Include GenericWindowFunctions.ahk



PowerscribeToggleDictation()
{
    Activate_Send_Return(PowerScribe, "{F4}", 30)
}

PowerscribePreviousField()
{
    Activate_Send_Return(PowerScribe, "+{Tab}")
}

PowerscribeNextField()
{
    Activate_Send_Return(PowerScribe, "{Tab}")
}

dictating:="dictating"
not_dictating:="not_dictating"
indeterminant:="indeterminant"
DetermineDictationState()
{
    if WinExist(PowerScribe)
    {
        dictating_color := 0xE99A82
        not_dictating_color := 0xF09C80

        nn := "WindowsForms10.Window.8.app.0.3106ca3_r8_ad1203"
        ctrlHwnd := ControlGetHwnd(nn,PowerSCribe)
        CoordMode("Pixel","Screen")
        CoordMode("Mouse","Screen")
        ControlGetPos(&x, &y, &width, &height, ctrlHwnd)
        WinGetClientPos(&winx, &winy, &winwid, &winheight, PowerScribe)
        x:=x+winx+55
        y:=y+winy+height/2
        color:=PixelGetColor(x,y)
        ; MouseMove(x,y)
        ; OutputDebug(color)
        CoordMode("Pixel","Client")
        CoordMode("Mouse","Client")

        if(color=dictating_color)
        {
            OutputDebug("Dictating.")
            return dictating
        }
        else if(color=not_dictating_color)
        {
            OutputDebug("Not dictating.")
            return not_dictating
        }
        else
        {
            OutputDebug("Dictation state indeterminant.")
            return indeterminant
        }
    }
}