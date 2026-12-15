#Requires AutoHotkey v2.0

#Include ../components/Constants.ahk
#Include ../components/GenericWindowFunctions.ahk

Test2(){
    OutputDebug("Starting test.")
    
    ; ClassNN:	WindowsForms10.Window.8.app.0.3106ca3_r8_ad1203
    ; Text:	Speech
    ; WindowsForms10.Window.8.app.0.3106ca3_r8_ad1203
    ; Text:	Speech
    ; Screen:	x: 5026	y: -247	w: 314	h: 28
    ; Client:	x: 546	y: 55	w: 314	h: 28
 
    if WinExist(PowerScribe)
    {
        not_dictating := 0xE99A82
        dictating := 0xF09C80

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

        if(color=dictating)
        {
            OutputDebug("Not dictating.")
        }
        else if(color=not_dictating)
        {
            OutputDebug("Dictating.")
        }
        else
        {
            OutputDebug("Dictation state indeterminant.")
        }
    }

    OutputDebug("Test complete! 2")
}

Ctrl & t::
{
    Test2()
}