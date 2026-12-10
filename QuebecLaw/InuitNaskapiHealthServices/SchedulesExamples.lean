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

end QuebecLaw.InuitNaskapiHealthServices
