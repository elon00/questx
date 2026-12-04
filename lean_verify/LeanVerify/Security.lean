import LeanVerify.Invariants
namespace LeanVerify
theorem questx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : questxMint st amt val = none := by
  simp [questxMint, hLock]

theorem questx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * questxUnitCostWei) : questxMint st amt val = none := by
  unfold questxMint
  simp [Nat.not_le_of_lt hUnder]

theorem questx_zero_owner_rejected (st : ContractState) :
    questxAcceptOwner st 0 = none := by
  simp [questxAcceptOwner]
end LeanVerify
