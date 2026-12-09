import QuebecLaw.MunicipalCourts.Proceedings

namespace QuebecLaw.MunicipalCourts.Proceedings

example : ¬ clerkEmploymentProtections 5 True := by simp [clerkEmploymentProtections]

example : clerkEmploymentProtections 6 True := by simp [clerkEmploymentProtections]

example : ¬ finalDecisionAppeal 1500000 True True False := by simp [finalDecisionAppeal]

example : finalDecisionAppeal 1500001 True True False := by simp [finalDecisionAppeal]

example : ¬ debtAppealBar 100 100 True := by simp [debtAppealBar]

example : ¬ intentionNotice 0 True True := by simp [intentionNotice]

end QuebecLaw.MunicipalCourts.Proceedings
