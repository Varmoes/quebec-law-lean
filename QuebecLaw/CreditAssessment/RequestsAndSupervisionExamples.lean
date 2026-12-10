import QuebecLaw.CreditAssessment.RequestsAndSupervision

namespace QuebecLaw.CreditAssessment.RequestsAndSupervision

example : ¬ replyCompliant True True True True True (.refusal False) := by
  simp [replyCompliant, RequestReply.contentCompliant]

example : ¬ grantedRequestFollowUpCompliant True True True (.creditRating True False) := by
  simp [grantedRequestFollowUpCompliant, GrantedAction.completed]

example : transferRequired .commission True True ∧ sendingBodyRetainsJurisdiction True True := by
  simp [transferRequired, ComplaintBody.otherBodyHasJurisdiction, sendingBodyRetainsJurisdiction]

example : ¬ failureAttributedToAgent True (.controller True False) := by
  simp [failureAttributedToAgent, FailureActor.attributable]

example : affiliateInspectionPowerExtends True True True False := by
  simp [affiliateInspectionPowerExtends]

example : ¬ authorityMayProhibitThirdPartyPerformance True True 14 := by
  simp [authorityMayProhibitThirdPartyPerformance]

example : authorityMayProhibitThirdPartyPerformance True True 15 := by
  simp [authorityMayProhibitThirdPartyPerformance]

end QuebecLaw.CreditAssessment.RequestsAndSupervision
