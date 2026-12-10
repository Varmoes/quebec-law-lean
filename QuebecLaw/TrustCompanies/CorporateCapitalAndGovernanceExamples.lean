import QuebecLaw.TrustCompanies.CorporateCapitalAndGovernance

namespace QuebecLaw.TrustCompanies.CorporateCapitalAndGovernance

example : ¬ repurchaseRequired180 True True True := by simp [repurchaseRequired180]
example : ¬ titleCeasesToApply181 True True := by simp [titleCeasesToApply181]
example : ¬ mayRequireControlledLegalPerson185 True True True 19 1000 := by
  simp [mayRequireControlledLegalPerson185]
example : mayRequireControlledLegalPerson185 True True True 20 1000 := by
  simp [mayRequireControlledLegalPerson185]
example : ¬ dividendBarred191 True False True := by simp [dividendBarred191]
example : advanceNoticeTimely192 10 40 := by simp [advanceNoticeTimely192]
example : ¬ advanceNoticeTimely192 11 40 := by simp [advanceNoticeTimely192]
example : ¬ votingRightsAlternativeOrder197 True True True 6 := by simp [votingRightsAlternativeOrder197]
example : ¬ quebecResidentMajority199 2 4 := by simp [quebecResidentMajority199]
example : priorNotice202 True True 10 := by simp [priorNotice202]
example : ¬ priorNotice202 True False 14 := by simp [priorNotice202]
example : boardQuorumMinimum204 3 5 := by simp [boardQuorumMinimum204]
example : replacementReference206 4 = some 191 := rfl
example : articlesPermission207 .cancelContinuance = some .minister := rfl
example : articlesPermission207 .obviousErrorCorrection = none := rfl

end QuebecLaw.TrustCompanies.CorporateCapitalAndGovernance
