import LeanVerify.Invariants
namespace LeanVerify
theorem gossips_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gossips_gateMint st amt val = none := by
  simp [gossips_gateMint, hLock]

theorem gossips_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gossips_gateUnitCostWei) : gossips_gateMint st amt val = none := by
  unfold gossips_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem gossips_gate_zero_owner_rejected (st : ContractState) :
    gossips_gateAcceptOwner st 0 = none := by
  simp [gossips_gateAcceptOwner]
end LeanVerify
