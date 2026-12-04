import LeanVerify.Invariants
namespace LeanVerify
theorem devgate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : devgateMint st amt val = none := by
  simp [devgateMint, hLock]

theorem devgate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * devgateUnitCostWei) : devgateMint st amt val = none := by
  unfold devgateMint
  simp [Nat.not_le_of_lt hUnder]

theorem devgate_zero_owner_rejected (st : ContractState) :
    devgateAcceptOwner st 0 = none := by
  simp [devgateAcceptOwner]
end LeanVerify
