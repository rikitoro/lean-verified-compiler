import LeanVerifiedCompiler.Compile

namespace Correctness

theorem compileExpr_correct_naive :
  ∀ (e : Source.Expr) (ρ : Source.Env),
  Wasm.Steps
    ⟨Compile.compileExpr e, ρ, []⟩
    ⟨[], ρ, [Source.evalExpr e ρ]⟩ := by
  intro e ρ
  induction e with
  | lit v =>
    simp only [Compile.compileExpr, Source.evalExpr]
    apply Wasm.Steps.step
    · apply Wasm.Step.i32Const
    · apply Wasm.Steps.refl
  | var n =>
    simp only [Compile.compileExpr, Source.evalExpr]
    apply Wasm.Steps.step
    · apply Wasm.Step.localGet
    · apply Wasm.Steps.refl
  | add e1 e2 ih1 ih2 =>
    simp only [Compile.compileExpr, Source.evalExpr]
    sorry

example : ∀ (ρ : Source.Env),
  Wasm.Steps
    ⟨Compile.compileExpr (.add (.var 0) (.lit 1)), ρ, []⟩
    ⟨[], ρ, [ρ 0 + 1]⟩ := by
  intro ρ
  simp only [Compile.compileExpr]
  apply Wasm.Steps.step
  · apply Wasm.Step.localGet
  · apply Wasm.Steps.step
    · apply Wasm.Step.i32Const
    · apply Wasm.Steps.step
      · apply Wasm.Step.i32Add
      · apply Wasm.Steps.refl




end Correctness
