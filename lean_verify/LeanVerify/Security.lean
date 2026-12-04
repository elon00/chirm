import LeanVerify.Invariants
namespace LeanVerify
theorem chirm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chirmMint st amt val = none := by
  simp [chirmMint, hLock]

theorem chirm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chirmUnitCostWei) : chirmMint st amt val = none := by
  unfold chirmMint
  simp [Nat.not_le_of_lt hUnder]

theorem chirm_zero_owner_rejected (st : ContractState) :
    chirmAcceptOwner st 0 = none := by
  simp [chirmAcceptOwner]
end LeanVerify
