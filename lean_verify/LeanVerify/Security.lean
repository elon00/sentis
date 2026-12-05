import LeanVerify.Invariants
namespace LeanVerify
theorem sentis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sentisMint st amt val = none := by
  simp [sentisMint, hLock]

theorem sentis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sentisUnitCostWei) : sentisMint st amt val = none := by
  unfold sentisMint
  simp [Nat.not_le_of_lt hUnder]

theorem sentis_zero_owner_rejected (st : ContractState) :
    sentisAcceptOwner st 0 = none := by
  simp [sentisAcceptOwner]
end LeanVerify
