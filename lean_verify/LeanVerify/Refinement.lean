import LeanVerify.Correctness
namespace LeanVerify
def traceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (traceMint traceInit 2 (2 * traceUnitCostWei)).isSome = true := by decide
example : traceMint { traceInit with locked := 2 } 1 traceUnitCostWei = none := by decide
example : traceAcceptOwner traceInit 0 = none := by decide
end LeanVerify
