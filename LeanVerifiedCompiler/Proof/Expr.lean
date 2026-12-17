import LeanVerifiedCompiler.Proof.WasmSteps

namespace Correctness

example : ∀ (ρ : Source.Env),
  Wasm.Steps
    ⟨Compile.compileExpr (.binOp .add (.var 0) (.lit 1)), ρ, []⟩
    ⟨[], ρ, [ρ 0 + 1]⟩ := by
  intro ρ
  simp only [Compile.compileExpr]
  apply Wasm.Steps.step
  · apply Wasm.Step.localGet
  · apply Wasm.Steps.step
    · apply Wasm.Step.i32Const
    · apply Wasm.Steps.step
      · apply Wasm.Step.i32BinOp
      · apply Wasm.Steps.refl

/-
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
  | binOp op e1 e2 ih1 ih2 =>
    -- ih1 : Wasm.Steps { cont := Compile.compileExpr e1, locals := ρ, stack := [] }
    --      { cont := [], locals := ρ, stack := [Source.evalExpr e1 ρ] }
    simp only [Compile.compileExpr, Source.evalExpr]
    sorry
-/

/- 一般化した主張 -/
theorem compileExpr_correct :
  ∀ (e : Source.Expr) (cs : List Wasm.Instr)
    (ρ : Source.Env) (s : Wasm.Stack),
  Wasm.Steps
    ⟨Compile.compileExpr e ++ cs, ρ, s⟩
    ⟨cs, ρ, Source.evalExpr e ρ :: s⟩ := by
  intro e
  induction e with
  | lit v =>
    intro cs ρ s
    simp only [Compile.compileExpr, Source.evalExpr]
    apply Wasm.Steps.step
    · apply Wasm.Step.i32Const
    · apply Wasm.Steps.refl
  | var n =>
    intro cs ρ s
    simp only [Compile.compileExpr, Source.evalExpr]
    apply Wasm.Steps.step
    · apply Wasm.Step.localGet
    · apply Wasm.Steps.refl
  | binOp op e1 e2 ih1 ih2 =>
    intro cs ρ s
    simp only [Compile.compileExpr, Source.evalExpr, List.append_assoc]
    apply Wasm.Steps.trans
    apply ih1
    apply Wasm.Steps.trans
    apply ih2
    apply Wasm.Steps.step
    · apply Wasm.Step.i32BinOp
    · apply Wasm.Steps.refl

#print axioms compileExpr_correct



end Correctness
