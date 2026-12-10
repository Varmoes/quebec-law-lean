import QuebecLaw.WildlifeConservation.PreservesHabitatsAndFoundation

open QuebecLaw.WildlifeConservation.PreservesHabitatsAndFoundation

example : preserveCommercialActivityProhibited True True True False := by
  unfold preserveCommercialActivityProhibited
  decide

example : ¬ habitatChapterApplies True False True False := by
  unfold habitatChapterApplies
  decide

example : habitatChartCommencement 20 32 = 35 ∧ habitatChartCommencement 20 36 = 36 := by
  decide

example : ¬ habitatAlterationProhibited True True False False False True False := by
  unfold habitatAlterationProhibited
  decide

example : ¬ habitatAdverseDecisionProcedureComplies 9 True True := by
  unfold habitatAdverseDecisionProcedureComplies
  decide

example : habitatAdverseDecisionProcedureComplies 10 True True := by
  unfold habitatAdverseDecisionProcedureComplies
  decide

example : ¬ habitatOrderGrounds False True True True := by
  unfold habitatOrderGrounds
  decide

example : ¬ foundationBoardQuorum 12 6 ∧ foundationBoardQuorum 12 7 := by
  unfold foundationBoardQuorum
  decide

example : ¬ foundationBorrowingExceedsLimit 500000 ∧
    foundationBorrowingExceedsLimit 500001 := by
  unfold foundationBorrowingExceedsLimit
  decide

example : ¬ foundationSignatureRequirementMet False False False True False False True := by
  unfold foundationSignatureRequirementMet
  decide
