import LeanVerify.Invariants
namespace LeanVerify
theorem abdus_salam_ai_curve_price_nonzero (supply : Nat) :
    abdus_salam_aiCurvePrice supply > 0 := by
  unfold abdus_salam_aiCurvePrice abdus_salam_aiInitialPrice
  omega

theorem abdus_salam_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : abdus_salam_aiDisburse st caller amt = none := by
  simp [abdus_salam_aiDisburse, hAuth]

theorem abdus_salam_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : abdus_salam_aiDisburse st caller amt = none := by
  unfold abdus_salam_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
