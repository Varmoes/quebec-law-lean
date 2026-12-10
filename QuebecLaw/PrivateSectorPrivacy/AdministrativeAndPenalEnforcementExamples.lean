import QuebecLaw.PrivateSectorPrivacy.AdministrativeAndPenalEnforcement

namespace QuebecLaw.PrivateSectorPrivacy.AdministrativeAndPenalEnforcement

example : ¬ inquiryPowerAvailable True True True := by
  unfold inquiryPowerAvailable
  decide

example : ¬ penaltyImposerAuthorized True True := by
  unfold penaltyImposerAuthorized
  decide

example : ¬ interestCanBeginAfterNotice 30 := by
  unfold interestCanBeginAfterNotice
  decide

example : penaltyInterestSuspendedForDelay 31 True := by
  unfold penaltyInterestSuspendedForDelay
  decide

example : ¬ priorPenalStatementBarsPenalty True True True False := by
  unfold priorPenalStatementBarsPenalty
  decide

example : maximumAdministrativePenalty false 600000000 = 12000000 := by decide
example : maximumAdministrativePenalty false 500000000 = 10000000 := by decide
example : penalFineBounds true true 0 = (10000, 200000) := by decide
example : penalFineBounds false true 1000000000 = (30000, 80000000) := by decide
example : punitiveDamagesMinimum true false true = none := rfl
example : punitiveDamagesMinimum true true true = some 1000 := rfl

end QuebecLaw.PrivateSectorPrivacy.AdministrativeAndPenalEnforcement
