import QuebecLaw.MunicipalAdministrativePenalties.Provisions001To011

namespace QuebecLaw.MunicipalAdministrativePenalties.Provisions001To011

example : sameFailurePenaltyAccumulationProhibited True 1 True := by
  simp [sameFailurePenaltyAccumulationProhibited]

example : ¬ sameFailurePenaltyAccumulationProhibited False 2 True := by
  simp [sameFailurePenaltyAccumulationProhibited]

example : ¬ penaltyReviewFrameworkComplies True True True True True False := by
  simp [penaltyReviewFrameworkComplies]

example : municipalContestationBodyDutyMet True False True := by
  simp [municipalContestationBodyDutyMet]

example : ¬ hearingOfficerComplaintSuspensionAuthorized True True False := by
  simp [hearingOfficerComplaintSuspensionAuthorized]

end QuebecLaw.MunicipalAdministrativePenalties.Provisions001To011
