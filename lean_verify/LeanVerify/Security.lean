import LeanVerify.Invariants
namespace LeanVerify
theorem partitionx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : partitionxMint st amt val = none := by
  simp [partitionxMint, hLock]

theorem partitionx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * partitionxUnitCostWei) : partitionxMint st amt val = none := by
  unfold partitionxMint
  simp [Nat.not_le_of_lt hUnder]

theorem partitionx_zero_owner_rejected (st : ContractState) :
    partitionxAcceptOwner st 0 = none := by
  simp [partitionxAcceptOwner]
end LeanVerify
