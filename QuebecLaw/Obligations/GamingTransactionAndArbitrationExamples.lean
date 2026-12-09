import QuebecLaw.Obligations.GamingTransactionAndArbitration

namespace QuebecLaw.Obligations

example : (Article2629GamingFacts.mk true false false true).meetsValidityRule = true := rfl
example : (Article2629GamingFacts.mk false true true false).meetsValidityRule = true := rfl
example : (Article2629GamingFacts.mk false true true true).meetsValidityRule = false := rfl
example : (Article2629GamingFacts.mk false true false false).meetsValidityRule = false := rfl

example : article2630WinnerBarredFromExactingPayment false = true := rfl
example : article2630RecoverableSumInCents false false .other 2000 = none := by decide
example : article2630RecoverableSumInCents false false .minor 2000 = some 2000 := by decide
example : article2630RecoverableSumInCents false true .other 2000 = some 2000 := by decide
example : article2630RecoverableSumInCents true true .minor 2000 = none := by decide

example : article2631TransactionIndivisibleAsToSubject true true .endLawsuit = true := by decide
example : article2631TransactionIndivisibleAsToSubject true false .endLawsuit = false := by decide
example : Article2632Subject.capacityOfPersons.transactionBarred = true := by decide
example : Article2632Subject.other.transactionBarred = false := by decide

example : article2633TransactionEffect true false = ⟨true, false⟩ := rfl
example : article2633TransactionEffect true true = ⟨true, true⟩ := rfl
example : Article2634NullityGround.errorOfLaw.availableForTransaction = false := by decide
example : Article2634NullityGround.otherEstablishedOrdinaryContractGround.availableForTransaction =
    true := by decide

example : article2635TransactionNull true false false = true := rfl
example : article2635TransactionNull true true false = false := rfl
example : article2635TransactionNull true true true = true := rfl
example : article2636TransactionNull true true true = true := rfl
example : article2636TransactionNull true true false = false := rfl

example : (Article2637DiscoveryFacts.unknownDocumentsLaterDiscoveredAfterTransactionOnAllMatters
    false).effect = .noGroundForAnnulmentFromDiscovery := rfl
example : (Article2637DiscoveryFacts.unknownDocumentsLaterDiscoveredAfterTransactionOnAllMatters
    true).effect = .withholdingExceptionApplies := rfl
example : (Article2637DiscoveryFacts.discoveryAfterSingleSubjectTransaction true).effect =
    .singleSubjectTransactionNull := rfl

example : (Article2638ArbitrationFacts.mk true true true true).meetsArbitrationDefinition =
    true := rfl
example : (Article2638ArbitrationFacts.mk true true true false).meetsArbitrationDefinition =
    false := rfl
example : Article2639Subject.familyMatter.arbitrationBarred = true := by decide
example : Article2639Subject.otherPublicOrderMatter.arbitrationBarred = true := by decide
example : article2639MayOpposeSolelyBecauseApplicableRulesArePublicOrder = false := rfl

example : (Article2640Evidence.exchangedCommunications true).writingRequirementMet = true := rfl
example : (Article2640Evidence.exchangedProceedings true true).writingRequirementMet = true := rfl
example : (Article2640Evidence.exchangedProceedings true false).writingRequirementMet = false := rfl

example : article2641DesignationStipulationNull true = true := rfl
example : article2642SeparabilityEffect true true = ⟨true, true⟩ := rfl
example : article2642SeparabilityEffect true false = ⟨true, false⟩ := rfl

example : article2643ProcedureSource true true = .peremptoryLaw := rfl
example : article2643ProcedureSource false true = .contract := rfl
example : article2643ProcedureSource false false = .codeOfCivilProcedure := rfl

end QuebecLaw.Obligations
