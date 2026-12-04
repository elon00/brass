import LeanVerify.Invariants
namespace LeanVerify
theorem brass_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : brassMint st amt val = none := by
  simp [brassMint, hLock]

theorem brass_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * brassUnitCostWei) : brassMint st amt val = none := by
  unfold brassMint
  simp [Nat.not_le_of_lt hUnder]

theorem brass_zero_owner_rejected (st : ContractState) :
    brassAcceptOwner st 0 = none := by
  simp [brassAcceptOwner]
end LeanVerify
