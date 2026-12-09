import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open MeasureTheory

/-- The modular of the scaled real function `f / scale` on `(0, 1)`. -/
noncomputable def variableExponentModular (p f : ℝ → ℝ) (scale : ℝ) : ENNReal :=
  ∫⁻ t in Set.Ioo (0 : ℝ) 1, ENNReal.ofReal (|f t / scale| ^ p t)

/-- The Luxemburg norm on the variable-exponent Lebesgue space. -/
noncomputable def variableExponentLuxemburgNorm (p f : ℝ → ℝ) : ℝ :=
  sInf {scale : ℝ | 0 < scale ∧ variableExponentModular p f scale ≤ 1}

/-- Membership of a measurable representative in `L^{p(·)}(0, 1)`. -/
def variableExponentInLp (p f : ℝ → ℝ) : Prop :=
  Measurable f ∧ ∃ scale : ℝ, 0 < scale ∧ variableExponentModular p f scale ≤ 1

/-- Marinescu–Niculescu, arXiv:2407.03278v1, §3, Problem 3. -/
def wishpool_target_prop : Prop :=
  ∀ p : ℝ → ℝ, Measurable p → (∀ t ∈ Set.Ioo (0 : ℝ) 1, 1 ≤ p t ∧ p t ≤ 2) →
    ∀ f g h : ℝ → ℝ, variableExponentInLp p f → variableExponentInLp p g →
      variableExponentInLp p h →
        variableExponentLuxemburgNorm p (f + g) + variableExponentLuxemburgNorm p (g + h) +
          variableExponentLuxemburgNorm p (h + f) ≤
        variableExponentLuxemburgNorm p f + variableExponentLuxemburgNorm p g +
          variableExponentLuxemburgNorm p h + variableExponentLuxemburgNorm p (f + g + h)
