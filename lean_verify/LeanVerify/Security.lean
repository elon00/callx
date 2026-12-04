import LeanVerify.Invariants
namespace LeanVerify
theorem callx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : callxMint st amt val = none := by
  simp [callxMint, hLock]

theorem callx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * callxUnitCostWei) : callxMint st amt val = none := by
  unfold callxMint
  simp [Nat.not_le_of_lt hUnder]

theorem callx_zero_owner_rejected (st : ContractState) :
    callxAcceptOwner st 0 = none := by
  simp [callxAcceptOwner]
end LeanVerify
