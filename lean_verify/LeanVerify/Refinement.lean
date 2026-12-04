import LeanVerify.Correctness
namespace LeanVerify
def factoraInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (factoraMint factoraInit 2 (2 * factoraUnitCostWei)).isSome = true := by decide
example : factoraMint { factoraInit with locked := 2 } 1 factoraUnitCostWei = none := by decide
example : factoraAcceptOwner factoraInit 0 = none := by decide
end LeanVerify
