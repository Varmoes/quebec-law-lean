import QuebecLaw.HighwaySafety.VehicleDimensions

namespace QuebecLaw.HighwaySafety.VehicleDimensions

example : highestApplicableLimit 12500 [11000, 14000, 13000] = 14000 := rfl

example : frontAccessoryExcluded True 299 := ⟨trivial, by decide⟩

example : ¬ frontAccessoryExcluded True 300 :=
  fun compliant => Nat.lt_irrefl 300 compliant.2

example : singleVehicleLimit .busOrMotorHome 4000 = 14000 := rfl
example : singleVehicleLimit .busOrMotorHome 4001 = 11000 := rfl

example : ¬ setbackExempt .french False True := id
example : setbackExempt .english False True := trivial

example : farmCombinationCompliant 23000 14650 12500 true false :=
  ⟨by decide, by decide, by decide⟩

example : ¬ saddleBackCombinationCompliant 23000 [5000, 5000, 5000, 5000, 3000] :=
  fun compliant => (by decide : ¬ 5 ≤ 4) compliant.2.1

end QuebecLaw.HighwaySafety.VehicleDimensions
