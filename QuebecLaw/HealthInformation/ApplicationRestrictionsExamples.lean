import QuebecLaw.HealthInformation.ApplicationRestrictions

namespace QuebecLaw.HealthInformation.ApplicationRestrictions

example : consentOrWithdrawalMediumAllowed .verbal := by simp [consentOrWithdrawalMediumAllowed]

example : ¬ restrictionNoticeCompliant ⟨True, True, True, False, False, True, True⟩ True True := by
  simp [restrictionNoticeCompliant, NoticeForm.compliant]

example : ¬ refusalNoticeCompliant ⟨True, True, False, False, False, False, True⟩ True True False := by
  simp [refusalNoticeCompliant, NoticeForm.compliant]

example : ¬ accessAuthorizationMayBeGranted 20241130 .independentLabourUnderSection668
    True True True True := by
  simp [accessAuthorizationMayBeGranted, AuthorizationBasis.qualifies]

example : accessAuthorizationMayBeGranted 20241201 .independentLabourUnderSection668
    True True True True := by
  simp [accessAuthorizationMayBeGranted, AuthorizationBasis.qualifies]

example : editionExpressesGrantDuty .fr .bodyPersonnel True := by
  simp [editionExpressesGrantDuty]

example : ¬ editionExpressesGrantDuty .en .bodyPersonnel True := by
  simp [editionExpressesGrantDuty]

end QuebecLaw.HealthInformation.ApplicationRestrictions
