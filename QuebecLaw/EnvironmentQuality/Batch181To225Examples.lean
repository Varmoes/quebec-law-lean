import QuebecLaw.EnvironmentQuality.Batch181To225

open QuebecLaw.EnvironmentQuality.Batch181To225

example : ¬ rehabilitationDeclarationComplies 29 True True True True := by
  unfold rehabilitationDeclarationComplies
  decide

example : rehabilitationReportComplies 90 True True True True := by
  unfold rehabilitationReportComplies
  decide

example : withdrawalExemptFromSection22 74999 False False False False ∧
    ¬ withdrawalExemptFromSection22 75000 False False False False := by
  unfold withdrawalExemptFromSection22
  decide

example : ministerialWithdrawalDefaultTerm true true = none ∧
    ministerialWithdrawalDefaultTerm false true = some 30 := by decide

example : packagedHumanConsumptionException 20 True True ∧
    ¬ packagedHumanConsumptionException 21 True True := by
  unfold packagedHumanConsumptionException
  decide

example : partlyInBasinTransferMandatoryReview 19000000 True := by
  unfold partlyInBasinTransferMandatoryReview
  decide

example : ¬ withinBasinLargeUseConsultation 19000000 True True True True False := by
  unfold withinBasinLargeUseConsultation
  decide

example : basinDecisionForum false = .administrativeTribunal := rfl

example : conservationProgramReportYear 2032 ∧ ¬ conservationProgramReportYear 2031 := by
  unfold conservationProgramReportYear
  decide

example : cumulativeBasinAssessmentRequired 0 False True := by
  unfold cumulativeBasinAssessmentRequired
  decide
