import QuebecLaw.FinancialSector.TribunalRecruitmentAndRenewalProcedure

namespace QuebecLaw.FinancialSector.TribunalRecruitmentAndRenewalProcedure

example : motionPasses false true true = true := by decide
example : motionPasses false true false = false := by decide

private def report : SelectionReport :=
  ⟨30, true, true, true, true, true, true, false, true⟩

example : selectionReportSufficient17 report = true := by decide
example : selectionReportSufficient17 { report with daysSinceAssociateSecretaryGeneralRequest := 31 } =
    false := by decide
example : selectionReportSufficient17 { report with sentToPresident := false } =
    false := by decide
example : selectionTargetMet18 3 2 false = false := by decide
example : selectionTargetMet18 3 2 true = true := by decide
example : qualificationValidityYears21 = 3 := rfl
example : removalRequired21 false false false true = true := by decide
example : renewalCommitteeSufficient26 true true true true false true = false := by decide
example : confidentialUnder30 .renewalRecommendation = true := by decide
example : expressConsultationException30 .english true true = true := by decide
example : expressConsultationException30 .french true true = false := by decide
example : originalCommencementDate31 = 20221215 := rfl

end QuebecLaw.FinancialSector.TribunalRecruitmentAndRenewalProcedure
