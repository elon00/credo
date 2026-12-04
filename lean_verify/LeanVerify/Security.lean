import LeanVerify.Invariants
namespace LeanVerify
theorem credo_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : credoMint st amt val = none := by
  simp [credoMint, hLock]

theorem credo_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * credoUnitCostWei) : credoMint st amt val = none := by
  unfold credoMint
  simp [Nat.not_le_of_lt hUnder]

theorem credo_zero_owner_rejected (st : ContractState) :
    credoAcceptOwner st 0 = none := by
  simp [credoAcceptOwner]
end LeanVerify
