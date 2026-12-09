import QuebecLaw.Successions.Acceptance

namespace QuebecLaw.Successions

example : article635HeirMayExerciseTransmittedOption true false = false := rfl
example : article635RenouncedShareAccruesToCoheirs true true true = true := rfl
example : article636OptionAnnulmentRequirementsMet true false = false := rfl
example : article637AcceptanceEstablished .actNecessarilyImplyingAcceptance = true := rfl
example : article638DeemedAccepted (.emancipatedMinor true false) true = true := rfl
example : article638DeemedAccepted (.emancipatedMinor true true) true = false := rfl
example : article638DeemedAccepted (.adultUnderProtectionMandate true) false = true := rfl
example : article638ProtectedSuccessorDebtCeiling 100 = 100 := rfl
example : article639AcceptanceFollows false true = true := rfl
example : article640AcceptancePresumed true false false = false := rfl
example : article640AcceptancePresumed true false true = true := rfl
example : article641AcceptanceFollows false true false = true := rfl
example : article642ActAloneDoesNotEntailAcceptance .purelyConservatory = true := rfl
example : article643DistributionAloneDoesNotEntailAcceptance true false = false := rfl
example : article643BurialSiteTransferAloneDoesNotEntailAcceptance true = true := rfl
example : article643_1RemittanceAloneDoesNotEntailAcceptance true true = true := rfl
example : article644DispositionWithoutImpliedAcceptance true
    (.giftToCharityOrDistributionToSuccessors false) = false := rfl
example : article644DispositionWithoutImpliedAcceptance true
    (.giftToCharityOrDistributionToSuccessors true) = true := rfl
example : article645AcceptanceConfirmsTransmissionAtDeath true = true := rfl

end QuebecLaw.Successions
