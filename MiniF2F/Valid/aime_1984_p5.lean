import Mathlib

set_option maxHeartbeats 0

open BigOperators Real Nat Topology Rat

-- The original AIME 1983/1984 problem implicitly assumes a, b > 0 (logs of
-- a and b appear). Without positivity hypotheses the statement is FALSE in
-- Lean/Mathlib: Real.log satisfies log (-x) = log x (Real.log_neg_eq_log),
-- so logb is sign-blind and a = -64, b = 8 satisfies both hypotheses while
-- a * b = -512 ≠ 512. Counterexample machine-checked:
-- https://github.com/lean-harness (proofs/counterexamples/aime_1984_p5_counterexample.lean)
-- Related: unsorry#7250; sibling fix PR #35 (aime_1988_p3).
theorem aime_1984_p5 (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
  (h₀ : Real.logb 8 a + Real.logb 4 (b ^ 2) = 5)
  (h₁ : Real.logb 8 b + Real.logb 4 (a ^ 2) = 7) : a * b = 512 := by sorry
