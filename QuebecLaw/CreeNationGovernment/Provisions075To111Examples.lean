import QuebecLaw.CreeNationGovernment.Provisions075To111

open QuebecLaw.CreeNationGovernment.Provisions075To111

example : ¬ compensationUseAndDistributionComply True True False True := by
  unfold compensationUseAndDistributionComply
  decide

example : compensationAssetSeizureBarred True False := by
  unfold compensationAssetSeizureBarred
  decide

example : ¬ initialFinancialStatementsFilingComplies 20 7 True ∧
    initialFinancialStatementsFilingComplies 21 7 False := by
  unfold initialFinancialStatementsFilingComplies
  decide

example : ¬ eeyouPublicConsultationComplies 0 True := by
  unfold eeyouPublicConsultationComplies
  decide

example : liaisonRecommendationsComply 90 True ∧ ¬ liaisonRecommendationsComply 91 True := by
  unfold liaisonRecommendationsComply
  decide

example : ¬ statePlanSubmissionPermitted True True False False ∧
    statePlanSubmissionPermitted True True False True := by
  unfold statePlanSubmissionPermitted
  decide

example : ¬ finalStatePlanMeetingComplies 30 True False True := by
  unfold finalStatePlanMeetingComplies
  decide

example : firstFiscalYear = (19780628, 19790331) := rfl
