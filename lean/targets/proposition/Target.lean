import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 3 ≤ d →
    let inner (x y : Fin d → ℂ) : ℂ :=
      Finset.univ.sum (fun k : Fin d => star (x k) * y k)
    let isOrthonormal (basis : Fin d → Fin d → ℂ) : Prop :=
      ∀ i j : Fin d, inner (basis i) (basis j) = (if i = j then 1 else 0)
    let expectation (rho : Fin d → Fin d → ℂ) (x : Fin d → ℂ) : ℂ :=
      Finset.univ.sum (fun i : Fin d =>
        Finset.univ.sum (fun j : Fin d => star (x i) * rho i j * x j))
    let isDensity (rho : Fin d → Fin d → ℂ) : Prop :=
      (∀ i j : Fin d, rho i j = star (rho j i)) ∧
      Finset.univ.sum (fun i : Fin d => rho i i) = 1 ∧
      (∀ x : Fin d → ℂ, 0 ≤ (expectation rho x).re)
    let entropyTerm (x : ℝ) : ℝ := -(x * Real.log x) / Real.log 2
    let binaryEntropy (x : ℝ) : ℝ := entropyTerm x + entropyTerm (1 - x)
    let entropy (record : Fin d → Fin d → ℝ) : ℝ :=
      Finset.univ.sum (fun a : Fin d =>
        Finset.univ.sum (fun b : Fin d => entropyTerm (record a b)))
    let overlap : ℝ := 1 / (d : ℝ)
    let benchmark : ℝ := binaryEntropy ((1 + overlap) / 2) - binaryEntropy overlap / 2
    ∀ (u v : Fin d → Fin d → ℂ),
      isOrthonormal u → isOrthonormal v →
      (∀ a b : Fin d, Complex.normSq (inner (u a) (v b)) = overlap) →
      let orderScore (rho : Fin d → Fin d → ℂ) : ℝ :=
        let forward (a _b : Fin d) : ℝ := (expectation rho (u a)).re / (d : ℝ)
        let reverse (_a b : Fin d) : ℝ := (expectation rho (v b)).re / (d : ℝ)
        entropy (fun a b => (forward a b + reverse a b) / 2) -
          (entropy forward + entropy reverse) / 2
      IsGreatest {s : ℝ | ∃ rho : Fin d → Fin d → ℂ, isDensity rho ∧ orderScore rho = s}
        benchmark
