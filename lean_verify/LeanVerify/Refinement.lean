import LeanVerify.Correctness
namespace LeanVerify
def verisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (verisMint verisInit 2 (2 * verisUnitCostWei)).isSome = true := by decide
example : verisMint { verisInit with locked := 2 } 1 verisUnitCostWei = none := by decide
example : verisAcceptOwner verisInit 0 = none := by decide
end LeanVerify
