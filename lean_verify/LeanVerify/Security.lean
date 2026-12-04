import LeanVerify.Invariants
namespace LeanVerify
theorem archiv_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : archivMint st amt val = none := by
  simp [archivMint, hLock]

theorem archiv_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * archivUnitCostWei) : archivMint st amt val = none := by
  unfold archivMint
  simp [Nat.not_le_of_lt hUnder]

theorem archiv_zero_owner_rejected (st : ContractState) :
    archivAcceptOwner st 0 = none := by
  simp [archivAcceptOwner]
end LeanVerify
