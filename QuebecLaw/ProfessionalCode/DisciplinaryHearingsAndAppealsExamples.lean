import QuebecLaw.ProfessionalCode.DisciplinaryHearingsAndAppeals

namespace QuebecLaw.ProfessionalCode.DisciplinaryHearingsAndAppeals

example : ¬ complaintAmendmentAllowed True True False := by simp [complaintAmendmentAllowed]

example : ¬ penaltyTimingComplies True True 61 := by simp [penaltyTimingComplies]

example : fineAmountAllowed true 125000 := by simp [fineAmountAllowed]

example : ¬ appealSuspendsExecution True True False False := by simp [appealSuspendsExecution]

end QuebecLaw.ProfessionalCode.DisciplinaryHearingsAndAppeals
