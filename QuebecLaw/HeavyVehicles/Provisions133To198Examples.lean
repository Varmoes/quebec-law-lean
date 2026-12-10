import QuebecLaw.HeavyVehicles.Provisions133To198

namespace QuebecLaw.HeavyVehicles.Provisions133To198

example : ¬ experimentalMaintenanceProgramCertificationExempt True False := by
  simp [experimentalMaintenanceProgramCertificationExempt]

example : historicalRegistrationApplicationOrMeetingNoticeRequired False True := by
  simp [historicalRegistrationApplicationOrMeetingNoticeRequired]

example : historicalRegistrationNoticeFollowUpComplies 30 True True := by
  simp [historicalRegistrationNoticeFollowUpComplies]

example : ¬ historicalRegistrationNoticeFollowUpComplies 31 True True := by
  simp [historicalRegistrationNoticeFollowUpComplies]

example : ¬ historicalFormerTruckTransportPrivilegeCore True True True := by
  simp [historicalFormerTruckTransportPrivilegeCore]

end QuebecLaw.HeavyVehicles.Provisions133To198
