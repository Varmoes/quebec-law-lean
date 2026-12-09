import QuebecLaw.Obligations.DepositCustody

namespace QuebecLaw.Obligations

example : (Article2280DepositFacts.mk true true .actual true true).meetsDepositDefinition =
    true := rfl
example : Article2280DepositFacts.meetsDepositDefinition
    ⟨true, false, .actual, true, true⟩ = false := rfl
example : article2280TitleRule false = .gratuitousDefault := rfl
example : article2280TitleRule true = .onerousTitlePermittedByUsageOrAgreement := rfl

example : (DepositHandingOver.fictitious true).sufficientUnderArticle2281 = true := rfl
example : (DepositHandingOver.fictitious false).sufficientUnderArticle2281 = false := rfl
example : DepositHandingOver.noneEstablished.sufficientUnderArticle2281 = false := rfl

example : article2282Recourse .minor .remainsInDepositaryHands = .mayRevendicateProperty := rfl
example : article2282Recourse .adultUnderTutorship (.restitutionInKindImpossible 4500 3000) =
    .mayClaimValueUpToEnrichment 3000 := by decide
example : article2282Recourse .underProtectionMandate (.restitutionInKindImpossible 3000 4500) =
    .mayClaimValueUpToEnrichment 3000 := by decide
example : article2282Recourse .outsideProtectedCategories .remainsInDepositaryHands =
    .noRecourseEstablishedUnderThisRule := rfl

example : (Article2283CustodyFacts.mk true true false).meetsDuties = false := rfl
example : (Article2283CustodyFacts.mk true true true).meetsDuties = true := rfl
example : (Article2283CustodyFacts.mk false false false).meetsDuties = false := rfl

example : Article2284OwnershipProofTarget.depositor.demandBarred = true := rfl
example : Article2284OwnershipProofTarget.personToWhomPropertyMustBeRestored.demandBarred =
    true := rfl
example : Article2284OwnershipProofTarget.other.demandBarred = false := rfl

example : article2285RestitutionDueOnDemand true = true := rfl
example : Article2285IssuedDocument.otherDocumentGivingHolderWithdrawalRight.mayRequireReturn =
    true := rfl
example : Article2285IssuedDocument.noneEstablished.mayRequireReturn = false := rfl

example : article2286RestitutionObject .originalPropertyAvailable = some .samePropertyReceived :=
  rfl
example : article2286RestitutionObject (.perishedBySuperiorForce true) =
    some .replacementReceivedForLoss := rfl
example : article2286RestitutionObject (.perishedBySuperiorForce false) = none := rfl

example : article2287Effect true true false = ⟨true, false⟩ := rfl
example : article2287Effect false true true = ⟨false, true⟩ := rfl

end QuebecLaw.Obligations
