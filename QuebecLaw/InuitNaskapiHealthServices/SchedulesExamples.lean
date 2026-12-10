import QuebecLaw.InuitNaskapiHealthServices.Schedules

namespace QuebecLaw.InuitNaskapiHealthServices

example : identityVerificationOathReferences = ["520.3.6", "520.3.7"] := rfl

example : ¬ identityVerificationOathStandard True True True True False := by
  simp [identityVerificationOathStandard]

example : ¬ identityVerificationOathBarsPayment True True := by
  simp [identityVerificationOathBarsPayment]

example : oathBarsDisclosure True True False := by simp [oathBarsDisclosure]

example : ¬ firstConsolidationRepealsSection True True 622 := by
  simp [firstConsolidationRepealsSection]

example : updateRepealsWholeSection .march1993 True 108 := by
  simp [updateRepealsWholeSection, wholeSectionsInUpdate]

example : ¬ updateRepealsWholeSection .march1993 True 109 := by
  simp [updateRepealsWholeSection, wholeSectionsInUpdate]

example : updateRepealsWholeSection .september1993 True 109 := by
  simp [updateRepealsWholeSection, wholeSectionsInUpdate]

example : ¬ updateRepealsWholeSection .september1993 False 109 := by
  simp [updateRepealsWholeSection]

end QuebecLaw.InuitNaskapiHealthServices
