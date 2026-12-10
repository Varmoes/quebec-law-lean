import QuebecLaw.TrustCompanies.ClientProtectionAndTrustAdministration

namespace QuebecLaw.TrustCompanies.ClientProtectionAndTrustAdministration

example : breachAttributed31 True True False False := by simp [breachAttributed31]
example : ¬ breachAttributed31 True False True False := by simp [breachAttributed31]
example : ¬ outsourcingMayBeProhibited33 True True 14 := by simp [outsourcingMayBeProhibited33]
example : registrationNotice37 10 True True True := by simp [registrationNotice37]
example : ¬ registrationNotice37 11 True True True := by simp [registrationNotice37]
example : mustSendFile38 True False True True := by simp [mustSendFile38, rightToRequestExamination38]
example : ¬ conciliationOrMediationSatisfies39 True False True 61 := by
  simp [conciliationOrMediationSatisfies39]
example : conciliationOrMediationSatisfies39 True True True 61 := by
  simp [conciliationOrMediationSatisfies39]
example : ¬ inadmissibleSessionCommunications40 True True True := by
  simp [inadmissibleSessionCommunications40]
example : ¬ capitalExemptFromSeizure44 True True False := by simp [capitalExemptFromSeizure44]
example : ¬ excludedForInstitutionalClient45 True False True := by
  simp [excludedForInstitutionalClient45]
example : ¬ canOrderComplianceProgram50 True True True True False True 10 := by
  simp [canOrderComplianceProgram50]
example : canOrderComplianceProgram50 True True True True False False 10 := by
  simp [canOrderComplianceProgram50]
example : acquisitionBarred58 True True True False := by simp [acquisitionBarred58]
example : ¬ investmentOrLoanBarred59 .ownShares True True := by simp [investmentOrLoanBarred59]
example : approvalRequired60 True False True True 10 100 := by simp [approvalRequired60]
example : ¬ approvalRequired60 True True False True 9 100 := by simp [approvalRequired60]

end QuebecLaw.TrustCompanies.ClientProtectionAndTrustAdministration
