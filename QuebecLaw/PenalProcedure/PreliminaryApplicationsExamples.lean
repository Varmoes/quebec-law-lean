import QuebecLaw.PenalProcedure.PreliminaryApplications

namespace QuebecLaw.PenalProcedure.PreliminaryApplications

example : ¬ preliminaryApplicationAllowed True := by simp [preliminaryApplicationAllowed]

example : preliminaryApplicationFormalitiesComply True False False False True := by
  simp [preliminaryApplicationFormalitiesComply]

example : ¬ countAmendmentMustBeAllowed True True True False True := by
  simp [countAmendmentMustBeAllowed]

example : ¬ minutesRecordingMayBeAllowed False True := by simp [minutesRecordingMayBeAllowed]

example : ¬ immediatePleaCostCeilingComplies True 100 99 := by
  simp [immediatePleaCostCeilingComplies]

end QuebecLaw.PenalProcedure.PreliminaryApplications
