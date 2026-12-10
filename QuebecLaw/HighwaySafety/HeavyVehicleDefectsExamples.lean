import QuebecLaw.HighwaySafety.HeavyVehicleDefects

namespace QuebecLaw.HighwaySafety.HeavyVehicleDefects

example : busCargoDriverCompliance True True True False False := by
  intro _
  refine ⟨trivial, ?_⟩
  intro suspensionUnavailable
  exact False.elim (suspensionUnavailable trivial)

example : ¬ busCargoDriverCompliance True True False True True := by
  intro compliance
  exact (compliance trivial).1

example : ¬ operatorBusCargoBar True False := by
  intro barred
  exact barred.1 trivial

example : operatorBusCargoBar False False :=
  ⟨id, id⟩

example : driverOperationProhibited False False True False False :=
  Or.inr (Or.inr (Or.inl trivial))

example : defectOperationBar True False 0 :=
  Or.inl trivial

example : ¬ defectOperationBar False True 48 := by
  intro barred
  rcases barred with impossible | overdue
  · exact impossible
  · exact (Nat.lt_irrefl 48) overdue.2

example : defectOperationBar False True 49 :=
  Or.inr ⟨trivial, by decide⟩

example : ¬ loggingIntegrityConductProhibited False True True := by
  intro prohibited
  exact prohibited.1

end QuebecLaw.HighwaySafety.HeavyVehicleDefects
