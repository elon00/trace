import LeanVerify.Invariants
namespace LeanVerify
theorem trace_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : traceMint st amt val = none := by
  simp [traceMint, hLock]

theorem trace_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * traceUnitCostWei) : traceMint st amt val = none := by
  unfold traceMint
  simp [Nat.not_le_of_lt hUnder]

theorem trace_zero_owner_rejected (st : ContractState) :
    traceAcceptOwner st 0 = none := by
  simp [traceAcceptOwner]
end LeanVerify
