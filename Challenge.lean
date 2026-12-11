theorem challenge
    (signal gain bioelectric signalBound gainBound bioelectricBound response : Nat)
    (signal_le : signal ≤ signalBound)
    (gain_le : gain ≤ gainBound)
    (bioelectric_le : bioelectric ≤ bioelectricBound)
    (response_le : response ≤ signal * gain + bioelectric) :
    response ≤ signalBound * gainBound + bioelectricBound := by
  exact Nat.le_trans response_le
    (Nat.add_le_add (Nat.mul_le_mul signal_le gain_le) bioelectric_le)
