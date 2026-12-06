import LeanVerify.Invariants
namespace LeanVerify
theorem holy_spirit_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : holy_spirit_aiMint st amt val = none := by
  simp [holy_spirit_aiMint, hLock]

theorem holy_spirit_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * holy_spirit_aiUnitCostWei) : holy_spirit_aiMint st amt val = none := by
  unfold holy_spirit_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem holy_spirit_ai_zero_owner_rejected (st : ContractState) :
    holy_spirit_aiAcceptOwner st 0 = none := by
  simp [holy_spirit_aiAcceptOwner]
end LeanVerify
