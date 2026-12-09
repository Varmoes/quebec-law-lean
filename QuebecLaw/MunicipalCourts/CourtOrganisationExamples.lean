import QuebecLaw.MunicipalCourts.CourtOrganisation

namespace QuebecLaw.MunicipalCourts.CourtOrganisation

example : ¬ sittingPresidingJudgeCountCompliant 2 := by
  simp [sittingPresidingJudgeCountCompliant]

example : ¬ sittingScheduleCompliant 6 2 2 false := by simp [sittingScheduleCompliant]
example : sittingScheduleCompliant 6 2 2 true := by simp [sittingScheduleCompliant]
example : ¬ sittingScheduleCompliant 6 1 1 true := by simp [sittingScheduleCompliant]

example : ¬ temporaryForceMajeureVenueApplies True True True True := by
  simp [temporaryForceMajeureVenueApplies]

example : ¬ delegatedClericalActAllowed True True False True := by
  simp [delegatedClericalActAllowed]

example : clerkActivityProhibited True False True False := by
  simp [clerkActivityProhibited]

end QuebecLaw.MunicipalCourts.CourtOrganisation
