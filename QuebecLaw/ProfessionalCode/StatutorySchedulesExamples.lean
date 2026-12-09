import QuebecLaw.ProfessionalCode.StatutorySchedules
import QuebecLaw.ProfessionalCode.DefinitionsAndScope

namespace QuebecLaw.ProfessionalCode.StatutorySchedules

example : ordersConstitutedBySpecialAct.length = 25 := by decide

example : ordersConstitutedUnderCode.length = 21 := by decide

example : DefinitionsAndScope.isProfessionalOrder
    (listedInScheduleI "Ordre professionnel des psychologues du Québec") False := by
  exact Or.inl (by
    unfold listedInScheduleI
    decide)

example : ¬ oathOfDiscretionObserved True False := by simp [oathOfDiscretionObserved]

example : ¬ historicalSectionRepealed 192 True True := by
  simp [historicalSectionRepealed, historicalRepealExceptions]

example : historicalSectionRepealed 194 True True := by
  simp [historicalSectionRepealed, historicalRepealExceptions]

end QuebecLaw.ProfessionalCode.StatutorySchedules
