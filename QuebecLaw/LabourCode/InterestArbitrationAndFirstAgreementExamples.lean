import QuebecLaw.LabourCode.InterestArbitrationAndFirstAgreement

namespace QuebecLaw.LabourCode

example : section82SittingPublic false = true := rfl
example : section83ArbitratorHasSittingPower true true = false := rfl
example : section84WitnessSummonsRequirements .arbitratorInitiative true false = false := rfl
example : section85WitnessCompulsionRouteAvailable false true = false := rfl
example : section86WitnessEntitlements true true = ⟨false, true⟩ := rfl
example : section86WitnessCostPayer true = .partiesInEqualShares := rfl
example : section87ArbitratorMayCommunicateOrNotify .document true = true := rfl
example : section88AwardFormValid true true false = false := rfl
example : section89AwardTransmissionComplies true false = false := rfl

example : section90AwardRenderedWithinTime 61 0 = false := by decide
example : section90AwardRenderedWithinTime 90 30 = true := by decide
example : section90DiscretionaryExtensionAvailable true true 31 = false := by decide
example : section91TemporaryAwardAvailable false true = false := rfl
example : section91_1CorrectionAvailable .calculation = true := rfl
example : section92ExpiredAwardMayDetermineMatter true false = false := rfl
example : section93AwardMayBeExecuted true true false = true := rfl

example : section93_1MayRequestFirstAgreementArbitration true true false = false := rfl
example : section93_2ApplicationRequirements true false = false := rfl
example : section93_3MinisterMayEntrustArbitrator true true = true := rfl
example : section93_4DecisionCommunicationComplete true false = false := rfl
example : section93_5StrikeOrLockoutMustEnd true true = true := rfl
example : section93_7AwardRespectsAgreement true true = false := rfl
example : section93_9OrdinaryArbitrationSectionApplies 91 (some 1) = true := rfl
example : section93_9OrdinaryArbitrationSectionApplies 93 (some 1) = false := rfl

end QuebecLaw.LabourCode
