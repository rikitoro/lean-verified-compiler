import LeanVerifiedCompiler.Model

namespace Correctness

theorem compileExpr_correct :
  ∀ (e : Source.Expr) (cs : List Wasm.Instr)
    (ρ : Source.Env) (s : Wasm.Stack),
  Wasm.Steps
    ⟨Compile.compileExpr e ++ cs, ρ, s⟩
    ⟨cs, ρ, Source.evalExpr e ρ :: s⟩ := by
  sorry

end Correctness
