/-
Copyright 2026 The Formal Conjectures Authors and Alexander J. D. Russell.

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

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.SpecialFunctions.Pow.Complex
public import Mathlib.Data.ENat.Lattice
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Topology.Order.LiminfLimsup
public import Mathlib.Topology.Sequences

/-!
# Erdős Problem 436, Part (ii) (Challenge)

Statement-only surface for `Erdos436.erdos_436.parts.ii` (matching
`FormalConjectures/ErdosProblems/436.lean`, SHA-256
`6fd58530b10a6802046459b635979c8b602ed20770703b1f1f86774b23e8bc97`) and its
strengthening `Erdos436.erdos_436_positive_natural_density`.

All definitions depend strictly on Mathlib. Proofs are supplied in
`Erdos436Solution.lean`.
-/

open Finset Filter
open scoped Classical Topology

namespace Erdos436
@[expose] public section

/-- `IsPowerResidue k p a` means that $a$ is a $k$th power residue modulo $p$, that is,
$p \nmid a$ and $a \equiv x^k \pmod{p}$ for some $x$. -/
def IsPowerResidue (k p a : ℕ) : Prop :=
  (a : ZMod p) ≠ 0 ∧ ∃ x : ZMod p, x ^ k = a

/-- `r k m p` is the least $r \geq 1$ such that $r, r + 1, \ldots, r + m - 1$ are all $k$th
power residues modulo $p$, or `⊤` if there is no such $r$. -/
noncomputable def r (k m p : ℕ) : ℕ∞ :=
  ⨅ (n : ℕ) (_ : 1 ≤ n ∧ ∀ i < m, IsPowerResidue k p (n + i)), (n : ℕ∞)

/-- $\Lambda(k, m) = \limsup_{p \to \infty} r(k, m, p)$, where $p$ runs over the primes. -/
noncomputable def runLimsup (k m : ℕ) : ℕ∞ :=
  limsup (r k m) (atTop ⊓ 𝓟 {p | p.Prime})

@[inherit_doc] local notation "Λ" => runLimsup

/--
For every odd integer $k \geq 3$ and every completely multiplicative function
$f : \mathbb{N} \to \mathbb{C}$ taking values in the $k$th roots of unity on positive integers
(with $f(1) = 1$, $f(mn) = f(m)f(n)$ for $m, n > 0$, and $f(n)^k = 1$ for $n > 0$), the set of
positive integers $n$ satisfying $f(n) = f(n + 1) = f(n + 2) = 1$ has strictly positive natural
density.
-/
theorem erdos_436_positive_natural_density (k : ℕ) (hk : 3 ≤ k) (hodd : Odd k)
    (f : ℕ → ℂ) (hf1 : f 1 = 1) (hmul : ∀ m n, 0 < m → 0 < n → f (m * n) = f m * f n)
    (hpow : ∀ n, 0 < n → f n ^ k = 1) :
    ∃ δ : ℝ, 0 < δ ∧
      Tendsto (fun N : ℕ =>
        (((Finset.Icc 1 N).filter (fun n => f n = 1 ∧ f (n + 1) = 1 ∧ f (n + 2) = 1)).card : ℝ) /
          (N : ℝ)) atTop (𝓝 δ) := by
  sorry

/--
Is $\Lambda(k, 3)$ finite for all odd $k$?

Lehmer, Lehmer, Mills and Selfridge [LLMS62] proved $\Lambda(3, 3) = 23532$. Previously open for
odd $k \geq 5$; proved unconditionally in `Erdos436Solution`.
-/
theorem erdos_436.parts.ii : ∀ k ≥ 3, Odd k → Λ k 3 < ⊤ := by
  sorry

end
end Erdos436
