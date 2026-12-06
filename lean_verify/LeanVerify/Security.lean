import LeanVerify.Invariants
namespace LeanVerify
theorem sir_godfrey_hounsfield_ai_curve_price_nonzero (supply : Nat) :
    sir_godfrey_hounsfield_aiCurvePrice supply > 0 := by
  unfold sir_godfrey_hounsfield_aiCurvePrice sir_godfrey_hounsfield_aiInitialPrice
  omega

theorem sir_godfrey_hounsfield_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : sir_godfrey_hounsfield_aiDisburse st caller amt = none := by
  simp [sir_godfrey_hounsfield_aiDisburse, hAuth]

theorem sir_godfrey_hounsfield_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : sir_godfrey_hounsfield_aiDisburse st caller amt = none := by
  unfold sir_godfrey_hounsfield_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
