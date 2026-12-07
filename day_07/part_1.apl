input←('-'⎕R'¯')⊃⎕nget'input.txt'1
⍎¨('is at (.+)'⎕R'←{\1}'){⍵/⍨∨/¨(⊂'at')⍷¨⍵}input
⍎¨('is (.+) from (.+)'⎕R'←{(\2 0)+\1}'){⍵/⍨∨/¨(⊂'fr')⍷¨⍵}input
⍎¨('is between (.+) and (.+)'⎕R'←{2÷⍨(\2 0)+\1 0}'){⍵/⍨∨/¨(⊂'an')⍷¨⍵}input
SHOVEL 0
