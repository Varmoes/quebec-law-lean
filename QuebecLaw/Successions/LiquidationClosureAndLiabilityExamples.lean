import QuebecLaw.Successions.LiquidationClosureAndLiability

namespace QuebecLaw.Successions

example : article814Priority true true = .preferredByWill := rfl
example : article814RemainderShare 80 30 100 = some ⟨2400, 100⟩ := rfl
example : article815RecourseAvailable true .particularLegatee .otherCreditor true = false := rfl
example : article816LateUnknownClaimantMayPursueRecipients true true false = false := rfl
example : article817ReserveShortfallRecipientCap true 60 50 = some 50 := rfl
example : article818HypothecaryRightsRetainedAgainstRecipient true true = true := rfl
example : article819LiquidationComplete false true = true := rfl
example : article819LiquidationEnded false = false := rfl
example : SuccessionFinalAccountFacts.article820RequirementsMet ⟨true, true, true, true, false⟩ =
    false := rfl
example : article821AccountRoute false true = .renderInCourt := rfl
example : article822ClosurePublicationMeetsRequirements true true false = false := rfl
example : article823SoleHeirUnpaidDebtCap 60 50 = 50 := rfl
example : proportionalSuccessionLiability 100 1 3 false = some ⟨100, 3⟩ := rfl
example : proportionalSuccessionLiability 100 1 3 true = none := rfl
example : article824UsufructGeneralLegateeSolelyLiableTowardCreditors true true = true := rfl
example : article825LiableWithoutRecourseToBareOwner false true = false := rfl
example : article826ParticularLegacyRecourseCap true false 20 40 = 0 := rfl
example : article827ParticularLegateeMayBeLiable true false = false := rfl
example : article828UniversalityRecourse true false = .particularLegateeAlone := rfl
example : article829ReimbursementCap 70 20 40 = 40 := rfl
example : article830InsolventShareAllocation true false false 60 1 4 = some ⟨60, 4⟩ := rfl
example : article830InsolventShareAllocation true true true 60 1 4 = some ⟨60, 1⟩ := rfl

end QuebecLaw.Successions
