import LeanVerify.Invariants
namespace LeanVerify
theorem francis_bacon_ai_curve_price_nonzero (supply : Nat) :
    francis_bacon_aiCurvePrice supply > 0 := by
  unfold francis_bacon_aiCurvePrice francis_bacon_aiInitialPrice
  omega

theorem francis_bacon_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : francis_bacon_aiDisburse st caller amt = none := by
  simp [francis_bacon_aiDisburse, hAuth]

theorem francis_bacon_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : francis_bacon_aiDisburse st caller amt = none := by
  unfold francis_bacon_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
