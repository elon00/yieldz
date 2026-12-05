import LeanVerify.Invariants
namespace LeanVerify
theorem yieldz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yieldzMint st amt val = none := by
  simp [yieldzMint, hLock]

theorem yieldz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yieldzUnitCostWei) : yieldzMint st amt val = none := by
  unfold yieldzMint
  simp [Nat.not_le_of_lt hUnder]

theorem yieldz_zero_owner_rejected (st : ContractState) :
    yieldzAcceptOwner st 0 = none := by
  simp [yieldzAcceptOwner]
end LeanVerify
