import LeanVerifiedCompiler.Common

namespace Wasm


/- Wasm の命令 -/

abbrev LocalIdx := Nat

inductive Instr where
  | i32Const : Common.Val → Instr
  | localGet : LocalIdx → Instr
  | localSet : LocalIdx → Instr
  | i32Add   : Instr
  deriving Repr


/- 実行状態 -/
abbrev Locals := LocalIdx → Common.Val
abbrev Stack := List Common.Val

structure Config where
  cont    : List Instr
  locals  : Locals
  stack   : Stack

/- ローカル変数の更新 -/
def update (ρ : Locals) (i : LocalIdx) (v : Common.Val) : Locals :=
  fun j ↦ if j = i then v else ρ j

/- 1 ステップの実行 -/
inductive Step : Config → Config → Prop where
  | i32Const :
    ∀ (v : Common.Val) (cs : List Instr) (ρ : Locals) (s : Stack),
    Step ⟨.i32Const v :: cs, ρ, s⟩ ⟨cs, ρ, v :: s⟩
  | localGet :
    ∀ (i : LocalIdx) (cs : List Instr) (ρ : Locals) (s : Stack),
    Step ⟨.localGet i :: cs, ρ, s⟩ ⟨cs, ρ, ρ i :: s⟩
  | localSet :
    ∀ (i : LocalIdx) (v : Common.Val) (cs : List Instr) (ρ : Locals) (s : Stack),
    Step ⟨.localSet i :: cs, ρ, v :: s⟩ ⟨cs, update ρ i v, s⟩
  | i32Add :
    ∀ (v1 v2 : Common.Val) (cs : List Instr) (ρ : Locals) (s : Stack),
    Step ⟨.i32Add :: cs, ρ, v1 :: v2 :: s⟩ ⟨cs, ρ, (v1 + v2) :: s⟩

/- 複数ステップの実行 -/
inductive Steps : Config → Config → Prop where
  | refl :
    ∀ (cfg : Config), Steps cfg cfg
  | step :
    ∀ (cfg1 cfg2 cfg3 : Config),
    Step cfg1 cfg2 → Steps cfg2 cfg3 → Steps cfg1 cfg3



end Wasm
