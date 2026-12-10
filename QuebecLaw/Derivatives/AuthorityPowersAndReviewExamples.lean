import QuebecLaw.Derivatives.AuthorityPowersAndReview

namespace QuebecLaw.Derivatives.AuthorityPowersAndReview

example : ¬ decisionWithinAuthority True True True True := by
  simp [decisionWithinAuthority]

example : ¬ directorOrOfficerSolidarilyLiable True True True := by
  simp [directorOrOfficerSolidarilyLiable]

example : mayIssueRecoveryCertificate True False False False True := by
  simp [mayIssueRecoveryCertificate]

example : ¬ mayIssueRecoveryCertificate False True True True True := by
  simp [mayIssueRecoveryCertificate]

example : ¬ ordinaryAdverseDecisionProcedureComplies True True 14 := by
  simp [ordinaryAdverseDecisionProcedureComplies]

example : ¬ communicatesDecisionAsRequired true False True := by
  simp [communicatesDecisionAsRequired]

example : mayApplyForTribunalReview True True 30 := by
  simp [mayApplyForTribunalReview]

end QuebecLaw.Derivatives.AuthorityPowersAndReview
