theorem composed_neural_bioelectric_envelope
    (x y z a b c r : Nat)
    (hx : x ≤ a) (hy : y ≤ b) (hz : z ≤ c)
    (hr : r ≤ x * y + z) :
    r ≤ a * b + c := by
  exact Nat.le_trans hr (Nat.add_le_add (Nat.mul_le_mul hx hy) hz)
