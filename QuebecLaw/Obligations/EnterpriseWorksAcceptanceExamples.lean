import QuebecLaw.Obligations.EnterpriseWorksAcceptance

namespace QuebecLaw.Obligations

example : FixedPriceVarianceClaim.barredUnderArticle2109
    .clientDemandsReductionForLessWorkOrCost = true := rfl

example : article2109PriceRemainsAgreed false = true := rfl
example : article2109PriceRemainsAgreed true = false := rfl

example : article2110WorkCompleted true false = false := rfl
example : article2110WorkCompleted true true = true := rfl
example : WorkAcceptanceDeclaration.withReservation.acceptedUnderArticle2110 = true := rfl
example : WorkAcceptanceDeclaration.none.acceptedUnderArticle2110 = false := rfl
example : article2111PaymentPremature false = true := rfl
example : (Article2111WithholdingFacts.mk true true true true false).mayWithhold = true := rfl
example : (Article2111WithholdingFacts.mk true true true true true).mayWithhold = false := rfl
example : (Article2111WithholdingFacts.mk true true false true false).mayWithhold = false := rfl
example : article2112Assessor true false = .expertDesignatedByCourt := rfl
example : article2112Assessor true true = .expertDesignatedByParties := rfl
example : article2113RemediesPreserved true true = true := rfl
example : article2113RemediesPreserved true false = false := rfl
example : article2114MayAcceptInParts true = true := rfl
example : article2114PhasePricePayable true false = false := rfl
example : article2114PhaseAcceptancePresumed true false = true := rfl
example : article2114PhaseAcceptancePresumed true true = false := rfl

example : Article2115LossFacts.contractorLiableUnderArticle2115
    (Article2115LossFacts.mk true false false false false false) = true := rfl
example : Article2115LossFacts.contractorLiableUnderArticle2115
    (Article2115LossFacts.mk true false false true false false) = false := rfl
example : Article2115LossFacts.contractorLiableUnderArticle2115
    (Article2115LossFacts.mk true true false false false true) = false := rfl
example : Article2115LossFacts.contractorLiableUnderArticle2115
    (Article2115LossFacts.mk true true false false true false) = true := rfl
example : Article2115LossFacts.contractorMayClaimPriceUnderClientPropertyRule
    (Article2115LossFacts.mk true true false false false true) = true := rfl
example : Article2115LossFacts.contractorMayClaimPriceUnderClientPropertyRule
    (Article2115LossFacts.mk true true false false true false) = false := rfl

example : article2116PrescriptionAnchor = .completionOfWork := rfl
example : article2117ClientMayInspect true false = true := rfl
example : article2117ClientMayInspect true true = false := rfl

example : Article2118Participant.subcontractorAsToOwnWork.solidarilyLiableUnderArticle2118
    true false (some .defectInGround) = true := by decide
example : Article2118Participant.other.solidarilyLiableUnderArticle2118
    true false (some .faultyDesign) = false := by decide
example : Article2118Participant.contractorWithinScope.solidarilyLiableUnderArticle2118
    true true (some .faultyDesign) = false := by decide
example : Article2118Participant.contractorWithinScope.solidarilyLiableUnderArticle2118
    false false (some .faultyConstruction) = false := by decide

example : (Article2119ParticipantProof.professional true false).relievedFromLiability false =
    false := rfl
example : (Article2119ParticipantProof.professional true true).relievedFromLiability false =
    true := rfl
example : (Article2119ParticipantProof.contractor false).relievedFromLiability true = true := rfl
example : (Article2119ParticipantProof.subcontractor true).relievedFromLiability false = true := rfl

end QuebecLaw.Obligations
