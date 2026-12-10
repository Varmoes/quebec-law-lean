import QuebecLaw.PublicEducation.StudentTransportationRegulation021To039

namespace QuebecLaw.PublicEducation.StudentTransportationRegulation021To039

example : singleVehicleAwardsWithinLimit True True 5 2 10 :=
  ⟨trivial, trivial, fun h => False.elim ((by decide : ¬ 6 ≤ 5) h), by decide⟩

example : ¬ singleVehicleAwardsWithinLimit True True 6 2 10 :=
  fun h => (by decide : ¬ 2 ≤ 1) (h.2.2.1 (by decide))

example : carrierGroupExceptionAvailable True True True True True 50 2000 :=
  ⟨trivial, trivial, trivial, trivial, trivial, by decide, by decide⟩

example : negotiatedAwardPermitted True True True False 95 100 :=
  ⟨trivial, trivial, Or.inl trivial, by decide⟩

example : ¬ negotiatedAwardPermitted True True True False 96 100 :=
  fun h => (by decide : ¬ 100 * 96 ≤ 95 * 100) h.2.2.2

example : vehicleAgeRuleSatisfied True True True True 13 :=
  ⟨trivial, trivial, Or.inr ⟨rfl, trivial, trivial⟩⟩

example : ¬ transportContractTermAndAdjustmentCompliant True True False 9 :=
  fun h => (by decide : ¬ 9 ≤ 8) h.2.1

end QuebecLaw.PublicEducation.StudentTransportationRegulation021To039
