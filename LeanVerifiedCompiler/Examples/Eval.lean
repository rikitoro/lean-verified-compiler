import LeanVerifiedCompiler.Model

namespace Common
#eval (1 : Val)
#eval (0xFFFFFFFF : Val) + 1
#eval (-1 : Val)
end Common

namespace Compile
#eval compileExpr (.binOp .add (.var 0) (.lit 1))
end Compile

namespace Source
#eval evalExpr
  (.binOp .add (.var 0) (.lit 1))
  (fun x ↦ if x == 0 then 43 else 0)
end Source
