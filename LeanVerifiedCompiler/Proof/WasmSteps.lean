import LeanVerifiedCompiler.Model

namespace Wasm

/- Steps の推移律 -/
theorem Steps.trans :
  ∀ (cfg1 cfg2 cfg3 : Config),
  Steps cfg1 cfg2 → Steps cfg2 cfg3 → Steps cfg1 cfg3 := by
  intro cfg1 cfg2 cfg3 h12 h23
  induction h12 with
  | refl =>
    apply h23
  | step _ _ _ hstep _ ih =>
    apply Steps.step
    · apply hstep
    · apply ih h23

/- labelの中の実行を持ち上げる -/
theorem Steps.lift :
  ∀ (ks cs : List Instr) (s0 : Stack) (cfg1 cfg2 : Config),
  Steps cfg1 cfg2 →
  Steps
    ⟨.label s0 ks cfg1.cont :: cs, cfg1.locals, cfg1.stack⟩
    ⟨.label s0 ks cfg2.cont :: cs, cfg2.locals, cfg2.stack⟩ := by
  intro ks cs s0 cfg1 cfg2 h
  induction h with
  | refl =>
    apply Steps.refl
  | step _ _ _ h12 _ ih =>
    apply Steps.step
    · apply Step.labelStep
      apply h12
    · apply ih

end Wasm
