import QuebecLaw.AdministrativeJustice.CouncilComplaintsAndCapacity

namespace QuebecLaw.AdministrativeJustice.CouncilComplaintsAndCapacity

example : complaintForm True True True := by simp [complaintForm]

example : ¬ complaintForm True False True := by simp [complaintForm]

example : admissibilityCommittee 7 3 True := by simp [admissibilityCommittee]

example : ¬ admissibilityCommittee 7 4 True := by simp [admissibilityCommittee]

example : immediateDismissalRecommendationSuspension 30 True := by
  simp [immediateDismissalRecommendationSuspension]

example : ¬ immediateDismissalRecommendationSuspension 30 False := by
  simp [immediateDismissalRecommendationSuspension]

example : ¬ capacityOrOfficeInquiry False False True := by simp [capacityOrOfficeInquiry]

end QuebecLaw.AdministrativeJustice.CouncilComplaintsAndCapacity
