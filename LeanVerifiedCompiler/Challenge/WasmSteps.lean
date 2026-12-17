import LeanVerifiedCompiler.Challenge

namespace Wasm

/- Steps の推移律 -/
theorem Steps.trans :
  ∀ (cfg1 cfg2 cfg3 : Config),
  Steps cfg1 cfg2 → Steps cfg2 cfg3 → Steps cfg1 cfg3 := by
  sorry

/- label の中の実行を持ち上げる -/
theorem Steps.lift :
  ∀ (ks cs : List Instr) (s0 : Stack) (cfg1 cfg2 : Config),
  Steps cfg1 cfg2 →
  Steps
    ⟨.label s0 ks cfg1.cont :: cs, cfg1.locals, cfg1.stack⟩
    ⟨.label s0 ks cfg2.cont :: cs, cfg2.locals, cfg2.stack⟩ := by
  sorry

end Wasm
