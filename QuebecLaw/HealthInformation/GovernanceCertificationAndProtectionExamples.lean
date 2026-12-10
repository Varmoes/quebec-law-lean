import QuebecLaw.HealthInformation.GovernanceCertificationAndProtection

namespace QuebecLaw.HealthInformation.GovernanceCertificationAndProtection

example : ¬ authorizationReportDue False False True := by
  simp [authorizationReportDue]

example : ¬ noncertifiedTechnologyAcquisitionOrUseProhibited False True False := by
  simp [noncertifiedTechnologyAcquisitionOrUseProhibited]

example : ¬ writtenDelegationComplies True False True True True := by
  simp [writtenDelegationComplies]

example : assessmentDutySatisfied True True False True := by
  simp [assessmentDutySatisfied]

example : incidentNotificationsRequired True True True False := by
  simp [incidentNotificationsRequired]

example : ¬ incidentNotificationsRequired True True False False := by
  simp [incidentNotificationsRequired]

end QuebecLaw.HealthInformation.GovernanceCertificationAndProtection
