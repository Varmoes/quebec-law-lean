import QuebecLaw.AccessAndPrivacy.PersonalRequestDecisions

namespace QuebecLaw.AccessAndPrivacy.PersonalRequestDecisions

example : requestMayBeConsidered .technological True
    (fun capacity => capacity = .parentalAuthority) := ⟨trivial, trivial, .parentalAuthority, rfl⟩

example : ¬ retrievalPrecisionRequirementMet False False := by
  simp [retrievalPrecisionRequirementMet]

example : identificationAssistanceRequired True True := Or.inr trivial

example : withinResponsePeriod 30 10 True := by
  simp [withinResponsePeriod, RequestProcedure.regularResponsePeriodDays,
    RequestProcedure.maximumExtensionDays]

example : ¬ withinResponsePeriod 31 11 True := by
  simp [withinResponsePeriod, RequestProcedure.regularResponsePeriodDays,
    RequestProcedure.maximumExtensionDays]

example : ¬ decisionDeliveryComplies True True True False True := by
  simp [decisionDeliveryComplies]

example : deemedDenial False := id

end QuebecLaw.AccessAndPrivacy.PersonalRequestDecisions
