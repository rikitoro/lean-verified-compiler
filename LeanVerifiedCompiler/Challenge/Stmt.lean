import LeanVerifiedCompiler.Model

namespace Correctness

/- 文のコンパイルの正当性 -/
theorem compileStmt_correct :
  ∀ (stmt : Source.Stmt) (cs : List Wasm.Instr)
    (ρ ρ' : Source.Env) (s : Wasm.Stack),
  Source.Exec stmt ρ ρ' →
  Wasm.Steps
    ⟨Compile.compileStmt stmt ++ cs, ρ, s⟩
    ⟨cs, ρ', s⟩ := by
  sorry

end Correctness
