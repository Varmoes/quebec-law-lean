import QuebecLaw.JamesBayNativeDevelopment.Provisions001To025

namespace QuebecLaw.JamesBayNativeDevelopment.Provisions001To025

example : JamesBayDevelopmentAuthorizedCapital = 15000000 := rfl

example : ¬ JamesBayDevelopmentVentureConsentSatisfied True False True := by
  simp [JamesBayDevelopmentVentureConsentSatisfied]

example : JamesBayDevelopmentVentureConsentSatisfied False False True := by
  simp [JamesBayDevelopmentVentureConsentSatisfied]

example : ¬ JamesBayDevelopmentShareTransferPermitted True True True 50 := by
  simp [JamesBayDevelopmentShareTransferPermitted]

example : JamesBayDevelopmentShareTransferPermitted True True True 49 := by
  simp [JamesBayDevelopmentShareTransferPermitted]

example : ¬ JamesBayDevelopmentPresidentTermAndIndependenceSatisfied True True True 5 := by
  simp [JamesBayDevelopmentPresidentTermAndIndependenceSatisfied]

end QuebecLaw.JamesBayNativeDevelopment.Provisions001To025
