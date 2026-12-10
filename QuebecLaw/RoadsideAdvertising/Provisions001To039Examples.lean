import QuebecLaw.RoadsideAdvertising.Provisions001To039

namespace QuebecLaw.RoadsideAdvertising.Provisions001To039

example : heightLimitSatisfied 3000 550 := by
  simp [heightLimitSatisfied]

example : ¬ heightLimitSatisfied 2999 550 := by
  simp [heightLimitSatisfied]

example : ¬ commercialPermitRequired True True False False 300 := by
  simp [commercialPermitRequired]

example : ¬ parkedVehicleAdvertisingMustBeConcealed True True 100 := by
  simp [parkedVehicleAdvertisingMustBeConcealed]

end QuebecLaw.RoadsideAdvertising.Provisions001To039
