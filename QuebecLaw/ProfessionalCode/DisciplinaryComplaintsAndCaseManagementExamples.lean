import QuebecLaw.ProfessionalCode.DisciplinaryComplaintsAndCaseManagement

namespace QuebecLaw.ProfessionalCode.DisciplinaryComplaintsAndCaseManagement

example : ¬ disciplinaryImmunityAvailable True True True False := by
  simp [disciplinaryImmunityAvailable]

example : ¬ disciplinaryJoinderAvailable True True False := by
  simp [disciplinaryJoinderAvailable]

example : provisionalReliefHearingTimingComplies True True 2 10 := by
  simp [provisionalReliefHearingTimingComplies]

example : ¬ provisionalReliefHearingTimingComplies True True 1 10 := by
  simp [provisionalReliefHearingTimingComplies]

example : provisionalOrderContinues True True True True False False := by
  simp [provisionalOrderContinues]

example : ¬ disciplinaryDocumentSentViaCounsel True True True := by
  simp [disciplinaryDocumentSentViaCounsel]

example : ¬ ordinaryHearingTimingComplies True False True True 121 3 := by
  simp [ordinaryHearingTimingComplies]

example : ¬ disciplinaryRecusalAvailable True True := by
  simp [disciplinaryRecusalAvailable]

end QuebecLaw.ProfessionalCode.DisciplinaryComplaintsAndCaseManagement
