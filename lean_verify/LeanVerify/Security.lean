import LeanVerify.Invariants
namespace LeanVerify
theorem polish_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : polishMint st amt val = none := by
  simp [polishMint, hLock]

theorem polish_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * polishUnitCostWei) : polishMint st amt val = none := by
  unfold polishMint
  simp [Nat.not_le_of_lt hUnder]

theorem polish_zero_owner_rejected (st : ContractState) :
    polishAcceptOwner st 0 = none := by
  simp [polishAcceptOwner]
end LeanVerify
