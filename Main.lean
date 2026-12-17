import LeanVerifiedCompiler

def main (args : List String) : IO UInt32 := do
  let [name] := args | return 1

  let programs := [
    ("sum3",  Source.sum3),
    ("not",   Source.localNot),
    ("mul",   Source.mul),
    ("gcd",   Gcd.prog),
    ("julia", Julia.prog)
  ]

  let some prog := programs.lookup name | return 1

  let wat := Wat.moduleToWat
    (Compile.maxVarStmt prog + 1)
    (Compile.compileStmt prog)

  IO.FS.createDirAll "out"
  IO.FS.writeFile s!"out/{name}.wat" wat
  return 0
