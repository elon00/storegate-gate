import LeanVerify.Invariants
namespace LeanVerify
theorem storegate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : storegate_gateMint st amt val = none := by
  simp [storegate_gateMint, hLock]

theorem storegate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * storegate_gateUnitCostWei) : storegate_gateMint st amt val = none := by
  unfold storegate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem storegate_gate_zero_owner_rejected (st : ContractState) :
    storegate_gateAcceptOwner st 0 = none := by
  simp [storegate_gateAcceptOwner]
end LeanVerify
