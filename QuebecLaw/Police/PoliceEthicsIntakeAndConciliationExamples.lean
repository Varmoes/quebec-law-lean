import QuebecLaw.Police.PoliceEthicsIntakeAndConciliation

namespace QuebecLaw.Police

example : section129CommissionerAppointmentComplies true true true 9 = false := by decide
example : section129CommissionerAppointmentComplies true true true 10 = true := by decide
example : section133OathRequirementMet true true false true = false := rfl
example : section135ProtectionAgainstSuit .investigator true false = false := rfl
example : section138DelegationPermitted .section188 true true = false := rfl
example : section139CompulsionProtectionApplies .french .investigator true false true false =
    false := rfl
example : section139CompulsionProtectionApplies .french .staff true false true true = true := rfl
example : section139CompulsionProtectionApplies .english .staff true false true true = false := rfl
example : section142TablingTimely (.sinceResumption 30) = true := by decide
example : section143AvailableFilingKind true false true = some .complaint := rfl
example : section143AvailableFilingKind true false false = some .report := rfl
example : section145TransmissionComplies true true 6 = false := by decide
example : section147ObjectionSubmittedInTime true 30 = true := by decide
example : section147FinalReviewDecisionTimely 11 = false := by decide
example : section147_1CommissionerMustInvestigate (section147_1TimelyWrittenChoice true 30 .refuses) =
    true := by decide
example : section147_1ConciliationPresumedAccepted
    (section147_1TimelyWrittenChoice true 31 .refuses) = true := by decide

end QuebecLaw.Police
