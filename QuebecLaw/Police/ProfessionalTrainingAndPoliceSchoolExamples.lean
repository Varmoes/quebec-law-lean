import QuebecLaw.Police.ProfessionalTrainingAndPoliceSchool

namespace QuebecLaw.Police

example : policeTrainingAspectSatisfied .advanced False False True False False := by
  simp [policeTrainingAspectSatisfied]

example : ¬ policeTrainingPlanAnnualFiling 92 91 True True True True := by
  simp [policeTrainingPlanAnnualFiling]

example : policeSchoolPropertySubjectToExecution True True := by
  simp [policeSchoolPropertySubjectToExecution]

example : ¬ policeSchoolBasicTrainingExclusive True True := by
  simp [policeSchoolBasicTrainingExclusive]

example : ¬ policeSchoolCourseMandateAllowed True True True True False := by
  simp [policeSchoolCourseMandateAllowed]

example : ¬ policeSchoolGuidelineInForce (some 20) 30 False := by
  simp [policeSchoolGuidelineInForce]

example : policeSchoolGuidelineTablingDeadline 10 (some 40) = 55 := rfl

example : ¬ policeSchoolPostsecondaryProgramAllowed True True False True := by
  simp [policeSchoolPostsecondaryProgramAllowed]

example : policeSchoolBoardComposition 15 True True True := by
  simp [policeSchoolBoardComposition]

end QuebecLaw.Police
