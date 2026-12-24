import Target

private lemma neelStep_pos_eq (n : ℕ) (hn : 0 < n) :
    neelStep n = (n % 10) ^ 2 + neelStep (n / 10) := by
  unfold neelStep
  rw [Nat.digits_def' (by decide : 1 < 10) hn]
  rfl

private lemma eq_zero_of_neelStep_eq_zero : ∀ n : ℕ, neelStep n = 0 → n = 0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro h0
    by_cases hn : n = 0
    · exact hn
    · have hpos : 0 < n := Nat.pos_of_ne_zero hn
      rw [neelStep_pos_eq n hpos] at h0
      have hd : (n % 10) ^ 2 = 0 := by omega
      have hr : neelStep (n / 10) = 0 := by omega
      have hm : n % 10 = 0 := by
        by_contra hne
        have h1 : 1 ≤ n % 10 := Nat.pos_of_ne_zero hne
        have hsq : 1 ≤ (n % 10) ^ 2 := by
          calc 1 = 1 * 1 := rfl
            _ ≤ (n % 10) * (n % 10) := Nat.mul_le_mul h1 h1
            _ = (n % 10) ^ 2 := (Nat.pow_two _).symm
        omega
      have hdiv : n / 10 = 0 := ih (n / 10) (Nat.div_lt_self hpos (by decide)) hr
      omega

private lemma not_prime_of_neelStep_eq_one (n : ℕ) (h1 : neelStep n = 1) (hp : n.Prime) : False := by
  have hpos : 0 < n := hp.pos
  rw [neelStep_pos_eq n hpos] at h1
  have hmod : n % 10 = 0 ∨ n % 10 = 1 ∨ 2 ≤ n % 10 := by omega
  rcases hmod with h0 | h1m | h2
  · have hdvd : 2 ∣ n := ⟨5 * (n / 10), by omega⟩
    rcases hp.eq_one_or_self_of_dvd 2 hdvd with h21 | h2n
    · omega
    · omega
  · have hr : neelStep (n / 10) = 0 := by
      rw [h1m] at h1
      omega
    have hdiv : n / 10 = 0 := eq_zero_of_neelStep_eq_zero (n / 10) hr
    have hn1 : n = 1 := by omega
    exact hp.ne_one hn1
  · have hsq : 4 ≤ (n % 10) ^ 2 := by
      calc 4 = 2 * 2 := rfl
        _ ≤ (n % 10) * (n % 10) := Nat.mul_le_mul h2 h2
        _ = (n % 10) ^ 2 := (Nat.pow_two _).symm
    omega

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp k hk
  rcases hp with ⟨hp_prime, _, _, _, _, hsp_prime, _⟩
  match k with
  | 0 =>
    exact False.elim (hp_prime.ne_one hk)
  | 1 =>
    exact False.elim (hsp_prime.ne_one hk)
  | 2 =>
    exact False.elim (not_prime_of_neelStep_eq_one (neelStep p) hk hsp_prime)
  | k + 3 =>
    exact Nat.le_add_left 3 k
