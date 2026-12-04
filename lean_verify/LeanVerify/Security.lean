import LeanVerify.Invariants
namespace LeanVerify
theorem nemesis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nemesisMint st amt val = none := by
  simp [nemesisMint, hLock]

theorem nemesis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nemesisUnitCostWei) : nemesisMint st amt val = none := by
  unfold nemesisMint
  simp [Nat.not_le_of_lt hUnder]

theorem nemesis_zero_owner_rejected (st : ContractState) :
    nemesisAcceptOwner st 0 = none := by
  simp [nemesisAcceptOwner]
end LeanVerify
