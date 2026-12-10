import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions301To360

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions301To360

open QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050 (Context)

private def historical : Context := ⟨19880501, True, fun _ => True⟩
private def later : Context := ⟨19890701, True, fun _ => True⟩

example : boardBudgetNotice historical True 15 := by
  simp [boardBudgetNotice, Context.sectionApplies, historical]

example : ¬ boardBudgetNotice historical True 14 := by
  simp [boardBudgetNotice, Context.sectionApplies, historical]

example : ¬ balancedBoardBudget historical 100 75 20 := by
  simp [balancedBoardBudget, Context.sectionApplies, historical]

example : standardizedAssessmentFormula historical 100 (3 / 2) 150 :=
  ⟨⟨by decide, trivial, trivial⟩, by decide⟩

example : ¬ electorApprovalSchoolTaxTrigger historical 60 1000 1 400 := by
  simp [electorApprovalSchoolTaxTrigger, Context.sectionApplies, historical]

example : electorApprovalSchoolTaxTrigger historical 61 1000 1 400 := by
  simp [electorApprovalSchoolTaxTrigger, Context.sectionApplies, historical]

example : electorApprovalSchoolTaxTrigger historical 60 1000 1 399 := by
  simp [electorApprovalSchoolTaxTrigger, Context.sectionApplies, historical]

example : ¬ electorApprovalSchoolTaxTrigger later 61 1000 1 399 := by
  simp [electorApprovalSchoolTaxTrigger, Context.sectionApplies, later]

example : collectionRollNotice historical True True True 15 10 := by
  simp [collectionRollNotice, Context.sectionApplies, historical]

example : ¬ collectionRollNotice historical True True True 15 11 := by
  simp [collectionRollNotice, Context.sectionApplies, historical]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions301To360
