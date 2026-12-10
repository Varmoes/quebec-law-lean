import QuebecLaw.ExtractiveTransparency.Provisions001To055

namespace QuebecLaw.ExtractiveTransparency.Provisions001To055

example : ¬ entitySizeTestForFiscalYear False 20000000 40000000 250 := by
  simp [entitySizeTestForFiscalYear]
example : entitySizeTestForFiscalYear True 20000000 39999999 250 := by
  simp [entitySizeTestForFiscalYear]
example : ¬ entitySizeTestForFiscalYear True 20000000 39999999 249 := by
  simp [entitySizeTestForFiscalYear]
example : entityWithinStatutoryScope True True True True False False := by
  simp [entityWithinStatutoryScope]
example : paymentClassStatementRequired True True True 100000 := by
  simp [paymentClassStatementRequired]
example : inKindReportedValue True (some 0) 50 0 := by simp [inKindReportedValue]
example : ¬ subsidiaryDeemedFiled True True True True True 150 := by simp [subsidiaryDeemedFiled]
example : ¬ administrativePenaltyNotificationBarred True True True True False := by
  simp [administrativePenaltyNotificationBarred]
example : ordinaryClaimInterestAccrues True 31 False := by simp [ordinaryClaimInterestAccrues]
example : ¬ solidaryDirectorOrOfficerLiable True True True True := by
  simp [solidaryDirectorOrOfficerLiable]
example : ¬ transitionalPayeeReportingExempt True True 20170601 := by
  simp [transitionalPayeeReportingExempt]

end QuebecLaw.ExtractiveTransparency.Provisions001To055
