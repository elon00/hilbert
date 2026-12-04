import LeanVerify.Invariants
namespace LeanVerify
theorem hilbert_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hilbertMint st amt val = none := by
  simp [hilbertMint, hLock]

theorem hilbert_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hilbertUnitCostWei) : hilbertMint st amt val = none := by
  unfold hilbertMint
  simp [Nat.not_le_of_lt hUnder]

theorem hilbert_zero_owner_rejected (st : ContractState) :
    hilbertAcceptOwner st 0 = none := by
  simp [hilbertAcceptOwner]
end LeanVerify
