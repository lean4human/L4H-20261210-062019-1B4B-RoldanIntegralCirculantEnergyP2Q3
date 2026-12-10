import Mathlib

def RoldanCirculantEnergyP2Q3Target.adjacency (n : ℕ) (D : Finset ℕ) :
    Matrix (Fin n) (Fin n) ℝ :=
  fun a b => if Nat.gcd ((a - b : Fin n) : ℕ) n ∈ D then 1 else 0

noncomputable def RoldanCirculantEnergyP2Q3Target.energy (n : ℕ) (D : Finset ℕ) : ℝ :=
  (((RoldanCirculantEnergyP2Q3Target.adjacency n D).charpoly.roots).map fun x => |x|).sum

def RoldanCirculantEnergyP2Q3Target.Dstar (p q : ℕ) : Finset ℕ :=
  {1, p ^ 2, p * q, q ^ 2, p ^ 2 * q ^ 2, p * q ^ 3}

def wishpool_target_prop : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Odd p → Odd q →
    RoldanCirculantEnergyP2Q3Target.Dstar p q ⊆ (p ^ 2 * q ^ 3).properDivisors ∧
    ∀ D : Finset ℕ, D.Nonempty → D ⊆ (p ^ 2 * q ^ 3).properDivisors →
      D ≠ RoldanCirculantEnergyP2Q3Target.Dstar p q →
      RoldanCirculantEnergyP2Q3Target.energy (p ^ 2 * q ^ 3) D <
        RoldanCirculantEnergyP2Q3Target.energy (p ^ 2 * q ^ 3) (RoldanCirculantEnergyP2Q3Target.Dstar p q)
