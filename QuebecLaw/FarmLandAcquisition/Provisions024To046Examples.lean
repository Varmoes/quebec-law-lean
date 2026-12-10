import QuebecLaw.FarmLandAcquisition.Provisions024To046

namespace QuebecLaw.FarmLandAcquisition.Provisions024To046

example : registrationInformationComplete True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ registrarNotificationComplies True True False 15 := fun h => h.2.1 trivial

example : ¬ nullityOpposableUnderSection27 True True := fun h => h.2 trivial

example : landValueFineMinimumPercent false = 20 := rfl

example : commissionNoncomplianceFineBounds true = (10000, 100000) := rfl

example : repeatFineMultiplier 4 = 3 := rfl

example : regulationCommencementDay 20 (some 30) = 30 := rfl

end QuebecLaw.FarmLandAcquisition.Provisions024To046
