Option Explicit

Dim url, file, shell, fso, temp
url = "https://www.autohotkey.com/download/ahk-v2.exe"

Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
temp = shell.ExpandEnvironmentStrings("%TEMP%") & "\ahk-v2.exe"

If Not fso.FileExists(temp) Then
    Dim http
    Set http = CreateObject("MSXML2.XMLHTTP")
    http.Open "GET", url, False
    http.Send

    If http.Status = 200 Then
        Dim stream
        Set stream = CreateObject("ADODB.Stream")
        stream.Type = 1
        stream.Open
        stream.Write http.responseBody
        stream.SaveToFile temp, 2
        stream.Close
    Else
        MsgBox "Failed to download AutoHotkey v2.", 16
        WScript.Quit
    End If
End If

shell.Run """" & temp & """", 1, False
