import LeanVerify.Invariants
namespace LeanVerify
theorem bazaarx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bazaarxMint st amt val = none := by
  simp [bazaarxMint, hLock]

theorem bazaarx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bazaarxUnitCostWei) : bazaarxMint st amt val = none := by
  unfold bazaarxMint
  simp [Nat.not_le_of_lt hUnder]

theorem bazaarx_zero_owner_rejected (st : ContractState) :
    bazaarxAcceptOwner st 0 = none := by
  simp [bazaarxAcceptOwner]
end LeanVerify
