import LeanVerifiedCompiler.Common

namespace Source


/-- 式の構文 -/

abbrev Name := Nat

inductive Expr where
  | lit : Common.Val → Expr
  | var : Name → Expr
  | add : Expr → Expr → Expr
  deriving Repr

#eval Expr.add (.var 0) (.lit 0)

/-- 式の意味論 -/

abbrev Env := Name → Common.Val

def evalExpr (e : Expr) (p : Env) : Common.Val :=
  match e with
  | .lit v => v
  | .var n => p n
  | .add e1 e2 => evalExpr e1 p + evalExpr e2 p

#eval evalExpr
  (.add (.var 0) (.lit 1))
  (fun x ↦ if x == 0 then 43 else 0)


end Source
