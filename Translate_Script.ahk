!q::
Clipboard := ""
Send, ^c
ClipWait, 0.1
text := Clipboard

map := { "a":"ש","s":"ד", "b":"נ", "c":"ב", "d":"ג"
       , "e":"ק", "f":"כ", "g":"ע", "h":"י"
       , "i":"ן", "j":"ח", "k":"ל", "l":"ך"
       , "m":"צ", "n":"מ", ",":"ת", "o":"ם", "p":"פ"
       , "q":"/", "w":"'", "r":"ר", "t":"א"
       , "u":"ו", "v":"ה", "x":"ס", ";":"ף", "y":"ט", ".":"ץ", "z":"ז" }
output := ""
StringLower, text, text
; ---- loop over each character ----
Loop, Parse, text
{
    char := A_LoopField

    if map.HasKey(char)
        output .= map[char]
    else
        output .= char
}
Send, {Backspace}
Send, %output%
return
