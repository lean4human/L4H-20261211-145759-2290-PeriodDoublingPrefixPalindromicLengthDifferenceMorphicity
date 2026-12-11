import Mathlib

def wishpool_target_prop : Prop :=
  let iterateLetterImages := fun {A : Type} (letterImages : A → List A)
      (seed : A) (steps : ℕ) =>
    Nat.rec (motive := fun _ => List A)
      [seed] (fun _ word => word.flatMap letterImages) steps
  let periodDoublingLetter : ℕ → Bool := fun n =>
    (iterateLetterImages (fun b : Bool => [false, !b]) false (n + 1))[n]?.getD false
  ∃ palindromicLength : ℕ → ℕ,
    (∀ n : ℕ,
      let prefixWord := List.ofFn (fun i : Fin n => periodDoublingLetter i.val)
      let admitsFactorization : ℕ → Prop := fun count =>
        ∃ factors : List (List Bool),
          factors.flatten = prefixWord ∧ factors.length = count ∧
          ∀ factor ∈ factors, factor ≠ [] ∧ List.Palindrome factor
      admitsFactorization (palindromicLength n) ∧
        ∀ count : ℕ, admitsFactorization count → palindromicLength n ≤ count) ∧
    ∃ alphabetSize : ℕ, ∃ seed : Fin alphabetSize,
      ∃ letterImages : Fin alphabetSize → List (Fin alphabetSize),
      ∃ coding : Fin alphabetSize → ℤ,
        (∃ tail : List (Fin alphabetSize), letterImages seed = seed :: tail) ∧
        (∀ letter : Fin alphabetSize, coding letter = -1 ∨ coding letter = 0 ∨ coding letter = 1) ∧
        ∀ n : ℕ, ∃ steps : ℕ,
          ((iterateLetterImages letterImages seed steps).map coding)[n]? =
            some ((palindromicLength (n + 1) : ℤ) - (palindromicLength n : ℤ))
