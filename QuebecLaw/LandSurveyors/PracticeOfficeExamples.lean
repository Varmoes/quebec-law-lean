import QuebecLaw.LandSurveyors.PracticeOffice

namespace QuebecLaw.LandSurveyors.PracticeOfficeExamples

open QuebecLaw.LandSurveyors.PracticeOffice

example : currentFrenchPracticeScope True True False True :=
  ⟨True.intro, True.intro, Or.inr True.intro⟩

example : ¬ currentFrenchPracticeScope False True False True :=
  fun scope => scope.1

example : ¬ historicalPlaceholderPracticeScope True True True False True :=
  fun scope => scope.2.2.2.1

example : officeOpeningNoticeDuty True True True 15 :=
  ⟨True.intro, fun _ => ⟨True.intro, by decide⟩⟩

example : ¬ officeOpeningNoticeDuty True True True 16 :=
  fun duty => (by decide : ¬ 16 ≤ 15) (duty.2 True.intro).2

example : extendedSurveyorAbsenceContinuityDuty True True False 15 :=
  ⟨True.intro, fun absence => (by decide : ¬ 15 < 15) absence.2⟩

example : ¬ extendedSurveyorAbsenceContinuityDuty True True False 16 :=
  fun duty => duty.2 ⟨True.intro, by decide⟩

end QuebecLaw.LandSurveyors.PracticeOfficeExamples
