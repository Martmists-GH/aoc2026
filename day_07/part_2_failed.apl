input←('-'⎕R'¯')⊃⎕nget'input.txt'1
e←{
    l←(('(^|.+ )',⍵,'( .+|$)')⎕S('\1',⍵,'\2'))input⋄∨/(⊂⍵){(,⍺)≡⍵/⍨' '≠⍵}¨↓⎕NL 3:⍎⍵,' 0'
    1≡≢l:⍺∇⊃⍵~⍨(((⍵⎕R'(.+)')⊃l)⎕S'\1')input ⍝ Apparently proper reverse definitions are needed after around 3 nestings instead of finding the same expression, I give up
    '!'∇⊃(((⍺⎕R'(.+)')('(\+|\-)'⎕R'\\\1')⊃⍺{⍵/⍨∨/¨(⊂,⍺)⍷¨⍵}l)⎕S'\1')⊃⍺{⍵/⍨~∨/¨(⊂,⍺)⍷¨⍵}l
}
⍎¨('is at (.+)'⎕R'←{\1}'){⍵/⍨∨/¨(⊂'at')⍷¨⍵}input
⍎¨('(.+) is (.+) from (.+)'⎕R'\1←{(''\1''e''\3'')+\2}'){⍵/⍨∨/¨(⊂'fr')⍷¨⍵}input
⍎¨('(.+) is between (.+) and (.+)'⎕R'\1←{2÷⍨(''\1''e''\3'')+''\1''e''\2''}'){⍵/⍨∨/¨(⊂'an')⍷¨⍵}input
'!'e'X'
