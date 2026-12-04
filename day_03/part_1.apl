input←↑⊃⎕nget'input.txt'1
M←1-⍨'.#'⍳input
+/{+/,({∧/,⍵[1,≢⍵;1,≢⍵]}⌺⍵ ⍵)M}¨1↓⍳≢M
