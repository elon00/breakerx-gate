import LeanVerify.Invariants
namespace LeanVerify
theorem breakerx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : breakerx_gateMint st amt val = none := by
  simp [breakerx_gateMint, hLock]

theorem breakerx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * breakerx_gateUnitCostWei) : breakerx_gateMint st amt val = none := by
  unfold breakerx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem breakerx_gate_zero_owner_rejected (st : ContractState) :
    breakerx_gateAcceptOwner st 0 = none := by
  simp [breakerx_gateAcceptOwner]
end LeanVerify
