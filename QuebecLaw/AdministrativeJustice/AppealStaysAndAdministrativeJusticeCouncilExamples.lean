import QuebecLaw.AdministrativeJustice.AppealStaysAndAdministrativeJusticeCouncil

namespace QuebecLaw.AdministrativeJustice.AppealStaysAndAdministrativeJusticeCouncil

example : ¬ judgeMayStayPendingLeave True True False := by simp [judgeMayStayPendingLeave]
example : ¬ appealStaysExecution True True := by simp [appealStaysExecution]
example : appealStaysExecution True False := by simp [appealStaysExecution]
example : renewalWithinFrenchLimit 1 := by simp [renewalWithinFrenchLimit]
example : ¬ renewalWithinEnglishLimit 2 := by simp [renewalWithinEnglishLimit]
example : ¬ closedSittingPermitted True False := by simp [closedSittingPermitted]
example : ethicsComplaintGroundMet True False True False := by simp [ethicsComplaintGroundMet]

end QuebecLaw.AdministrativeJustice.AppealStaysAndAdministrativeJusticeCouncil
