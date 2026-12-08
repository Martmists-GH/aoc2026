⍝ I couldn't be bothered to parse the input today
s o l←'rbpvndfg' 1626 16
l↑(o-1)↓⊃({((⊃⍵),⌽(1↓⍵)↑(1-⍨1↓⍵)↓⊃⍵)(1+2⊃⍵)}⍣57)s 1
