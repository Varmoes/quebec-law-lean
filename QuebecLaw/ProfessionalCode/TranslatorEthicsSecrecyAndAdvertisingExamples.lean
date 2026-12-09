import QuebecLaw.ProfessionalCode.TranslatorEthicsSecrecyAndAdvertising

namespace QuebecLaw.ProfessionalCode.TranslatorEthicsSecrecyAndAdvertising

example : ¬ protectiveDisclosurePermitted True True True False True := by
  simp [protectiveDisclosurePermitted]

example : ¬ accessRequestResponseComplies True True 31 := by
  simp [accessRequestResponseComplies]

example : ¬ copyFeePermitted True True False 25 25 := by
  simp [copyFeePermitted]

example : ¬ legacyEntityConductDerogatory False True True False True True True := by
  simp [legacyEntityConductDerogatory]

example : legacyEntityConductDerogatory True False True False False False False := by
  simp [legacyEntityConductDerogatory]

example : ¬ organizationNameComplies True False True False := by
  simp [organizationNameComplies]

example : orderSymbolDisclaimerComplies True True False := by
  simp [orderSymbolDisclaimerComplies]

example : ¬ orderSymbolDisclaimerComplies True False False := by
  simp [orderSymbolDisclaimerComplies]

end QuebecLaw.ProfessionalCode.TranslatorEthicsSecrecyAndAdvertising
