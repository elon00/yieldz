import LeanVerify.Correctness
namespace LeanVerify
def yieldzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yieldzMint yieldzInit 2 (2 * yieldzUnitCostWei)).isSome = true := by decide
example : yieldzMint { yieldzInit with locked := 2 } 1 yieldzUnitCostWei = none := by decide
example : yieldzAcceptOwner yieldzInit 0 = none := by decide
end LeanVerify
