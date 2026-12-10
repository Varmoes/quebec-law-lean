import QuebecLaw.FinancialSector.Schedules

namespace QuebecLaw.FinancialSector.Schedules

example : scheduleOneCitation .creditAssessmentAgents = "A-8.2" := rfl
example : automobileInsuranceTitleListed 7 := rfl

example : ¬ retirementSavingsPlanWholeSectionListed 117 := by
  unfold retirementSavingsPlanWholeSectionListed
  decide

example : retirementSavingsPlanSection117ItemListed 6 True := Or.inl ⟨rfl, trivial⟩
example : ¬ retirementSavingsPlanSection117ItemListed 6 False := by
  simp [retirementSavingsPlanSection117ItemListed]

example : scheduleTwoItem .chambreAssurance = 2 := rfl
example : scheduleThreeItem .chambreAssurance = none := rfl

example : repealScheduleApplies (.annualActParagraph 359 2) True True := by
  simp [repealScheduleApplies, repealScheduleLists]

example : ¬ repealScheduleApplies (.annualActSection 359) True True := by
  simp [repealScheduleApplies, repealScheduleLists]

end QuebecLaw.FinancialSector.Schedules
