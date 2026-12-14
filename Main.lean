import LeanVerifiedCompiler

def main : IO Unit := do
  -- let prog := Source.sum3
  -- let prog := Source.localNot
  -- let prog := Source.mul
  -- let prog := Gcd.prog
  let prog := Julia.prog
  let wat := Wat.moduleToWat
    (Compile.maxVarStmt prog + 1)
    (Compile.compileStmt prog)
  IO.FS.createDirAll "out"
  -- IO.FS.writeFile "out/sum3.wat" wat
  -- IO.FS.writeFile "out/not.wat" wat
  -- IO.FS.writeFile "out/mul.wat" wat
  -- IO.FS.writeFile "out/gcd.wat" wat
  IO.FS.writeFile "out/julia.wat" wat
