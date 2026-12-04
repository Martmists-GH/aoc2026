⍝ Needs a MAXWS higher than the Ride/Dyalog default
input←⊃⎕nget'input.txt'1
⎕IO←0
{1+⊃⍸{(≢∊⍵)=≢∪∊⍵}¨⍵∘{∪¨1⌷[1](⍺{⍺⍵}⌸(≢⍺)⍴⍳⍵)[⍸(∪⍺)≠'?';]}¨1↓⍳1+≢⍵}∊input
