import LeanVerify.Correctness
namespace LeanVerify
def archivInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (archivMint archivInit 2 (2 * archivUnitCostWei)).isSome = true := by decide
example : archivMint { archivInit with locked := 2 } 1 archivUnitCostWei = none := by decide
example : archivAcceptOwner archivInit 0 = none := by decide
end LeanVerify
