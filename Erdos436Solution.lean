/-
Copyright 2026 Alexander J. D. Russell.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

module

public import Erdos436Core
public import ElliottSolution
public import AffineElliott.Divergence
public import AffineElliott.SmallGap
public import AffineElliott.Cutoff
public import AffineGRH.New.Main

/-!
# Erdős Problem 436, Part (ii) (Solution)

Unconditional proof of `Erdos436.erdos_436_positive_natural_density` and
`Erdos436.erdos_436.parts.ii`, supplying the analytic inputs of
`Erdos436.Core.Input` from `Vulkin-prog/affine-elliott-lean` at commit
`0ab1014590b54c25ad1ccee5bb29ad43281ac785` (including `AffineGRH.New.Main`).
-/

open Filter
open scoped Classical Topology

namespace Erdos436

private theorem analyticInput : Core.Input where
  ordinary := @AffineElliott.Registration.ordinary
  gap := AffineElliott.gap_fraction New.grh
  amplify := @AffineElliott.amplify_distance
  cost := @AffineElliott.unit_power_cost
  twistPow := @AffineElliott.twist_nat_mul
  phase := @AffineElliott.phase_norm
  mono := @AffineElliott.distance_mono
  cont := @AffineElliott.continuous_twist_distance

@[expose] public section

theorem erdos_436_positive_natural_density (k : ℕ) (hk : 3 ≤ k) (hodd : Odd k)
    (f : ℕ → ℂ) (hf1 : f 1 = 1) (hmul : ∀ m n, 0 < m → 0 < n → f (m * n) = f m * f n)
    (hpow : ∀ n, 0 < n → f n ^ k = 1) :
    ∃ δ : ℝ, 0 < δ ∧
      Tendsto (fun N : ℕ =>
        (((Finset.Icc 1 N).filter (fun n => f n = 1 ∧ f (n + 1) = 1 ∧ f (n + 2) = 1)).card : ℝ) /
          (N : ℝ)) atTop (𝓝 δ) :=
  Core.erdos_436_positive_natural_density analyticInput k hk hodd f hf1 hmul hpow

theorem erdos_436.parts.ii : ∀ k ≥ 3, Odd k → runLimsup k 3 < ⊤ :=
  Core.erdos_436.parts.ii analyticInput

end
end Erdos436
