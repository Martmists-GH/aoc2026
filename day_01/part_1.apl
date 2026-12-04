input←⍎¨⊃⎕nget'input.txt'1
{×/3⍴(∪⍵)[⍒+/(∪⍵)∘.=⍵]}input
