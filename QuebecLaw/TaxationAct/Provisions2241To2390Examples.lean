import QuebecLaw.TaxationAct.Provisions2241To2390

namespace QuebecLaw.TaxationAct.Provisions2241To2390

example : foreignShareExchangeBasisContinuation True True 700 700 700 := by
  unfold foreignShareExchangeBasisContinuation
  decide

example : ¬ foreignShareExchangeBasisContinuation True True 700 900 700 := by
  unfold foreignShareExchangeBasisContinuation
  decide

example : capitalReorganizationDeemedProceeds True 900 900 := by
  unfold capitalReorganizationDeemedProceeds
  decide

example : ¬ capitalReorganizationDeemedProceeds False 900 900 := by
  unfold capitalReorganizationDeemedProceeds
  decide

example : windUpParentShareDispositionProceedsFormula True 500 250 400 400 := by
  unfold windUpParentShareDispositionProceedsFormula
  decide

example : foreignAffiliateEquityThresholds True True True True 1 10 := by
  unfold foreignAffiliateEquityThresholds
  decide

example : ¬ foreignAffiliateEquityThresholds True True True True 0 10 := by
  unfold foreignAffiliateEquityThresholds
  decide

example : ¬ foreignAffiliateEquityThresholds True True True True 1 9 := by
  unfold foreignAffiliateEquityThresholds
  decide

example : foreignAffiliateAccountingYearCap True True 53 := by
  unfold foreignAffiliateAccountingYearCap
  decide

example : ¬ foreignAffiliateAccountingYearCap True True 54 := by
  unfold foreignAffiliateAccountingYearCap
  decide

end QuebecLaw.TaxationAct.Provisions2241To2390
