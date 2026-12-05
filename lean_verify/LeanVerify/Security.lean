import LeanVerify.Invariants
namespace LeanVerify
theorem eratosthenes_ai_curve_price_nonzero (supply : Nat) :
    eratosthenes_aiCurvePrice supply > 0 := by
  unfold eratosthenes_aiCurvePrice eratosthenes_aiInitialPrice
  omega

theorem eratosthenes_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : eratosthenes_aiDisburse st caller amt = none := by
  simp [eratosthenes_aiDisburse, hAuth]

theorem eratosthenes_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : eratosthenes_aiDisburse st caller amt = none := by
  unfold eratosthenes_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
