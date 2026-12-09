import QuebecLaw.ProfessionalCode.StatutoryProtectionsFundingAndFinalRules

namespace QuebecLaw.ProfessionalCode.StatutoryProtectionsFundingAndFinalRules

example : ¬ officialProceedingBarApplies True True True := by
  simp [officialProceedingBarApplies]

example : annualContributionCents .french 1200 200 0 10 = some (Std.Internal.mkRat 100 1) := by
  decide

example : annualContributionCents .english 1200 200 0 10 = some (Std.Internal.mkRat 140 1) := by
  decide

example : ¬ remittanceTimely 20260430 20260502 20260501 20270331 := by
  simp [remittanceTimely]

example : remittanceTimely 20260502 20270331 20260501 20270331 := by
  simp [remittanceTimely]

example : ¬ pilotTermConforms 24 13 := by simp [pilotTermConforms]

end QuebecLaw.ProfessionalCode.StatutoryProtectionsFundingAndFinalRules
