import LeanVerifiedCompiler.Source
import LeanVerifiedCompiler.Wasm

namespace Compile


/- 式のコンパイル -/

def compileExpr (e : Source.Expr) : List Wasm.Instr :=
  match e with
  | .lit v => [.i32Const v]
  | .var n => [.localGet n]
  | .add e1 e2 => compileExpr e1 ++ compileExpr e2 ++ [.i32Add]

#eval compileExpr (.add (.var 0) (.lit 1))

end Compile
