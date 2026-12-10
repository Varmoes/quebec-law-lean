import QuebecLaw.ConsumerProtection.EnforcementAndRemedies

namespace QuebecLaw.ConsumerProtection.EnforcementAndRemedies

example : ¬ appointmentObservationRequirementsMet False True True 9 := by
  unfold appointmentObservationRequirementsMet
  decide

example : appointmentObservationRequirementsMet False True True 10 := by
  unfold appointmentObservationRequirementsMet
  decide

example : ¬ merchantFundPaymentProhibited True True True := by
  unfold merchantFundPaymentProhibited
  decide

example : administrationCostAllocations 50 30 25 = (30, 20) := rfl
example : consumerReserveClaimApplied 20 25 100 = some 5 := by decide
example : consumerReserveClaimApplied 20 0 0 = none := rfl

example : ¬ permitNumberRequiredOnContract True .other := id

example : ¬ vehicleAcquisitionConditionProhibited True .requiredCreditOrLeaseInsurance := id

example : vehicleAcquisitionConditionProhibited True .creditContract := trivial

example : ¬ consumerWaiverProhibited True True := by
  unfold consumerWaiverProhibited
  decide

example : injunctionSecurityExemption .bodyUnder316 = true := rfl
example : injunctionSecurityExemption .other = false := rfl
example : noticeLanguageConforms "fr" "fr" := rfl

end QuebecLaw.ConsumerProtection.EnforcementAndRemedies
