import QuebecLaw.Successions.NotarialWillFormalities

namespace QuebecLaw.Successions

example : article717OrdinaryExecutionRequirementsMet true .notaryAndTestatorAlone true true =
    true := rfl
example : article717OrdinaryExecutionRequirementsMet true
    .inPresenceOfWitnessChosenByTestator true false = false := rfl
example : article718OrdinaryFormalitiesPresumed false = true := rfl
example : article718SpecialFormalitiesReasonStatedIfRequired true false = false := rfl
example : article719DeclarationSubstitutesForTestatorSignature true true true = true := rfl
example : article719DeclarationSubstitutesForTestatorSignature true true false = false := rfl
example : article720BlindTestatorReadingRequirementsMet true true false = false := rfl
example : article721DeafTestatorReadingRequirementsMet true .notaryAndTestatorAlone true true
    (.testatorUnableToSpeak true) = true := rfl
example : article721DeafTestatorReadingRequirementsMet true
    .inPresenceOfWitnessChosenByTestator true true (.testatorAbleToSpeak false) = false := rfl
example : article722WritingRequirementMet true false = false := rfl
example : Article722_1InterpreterFacts.requirementsMet
    ⟨true, true, true, true, .unrelated, true, true, true⟩ false = true := rfl
example : Article722_1InterpreterFacts.requirementsMet
    ⟨true, true, true, true, .unrelated, true, true, false⟩ false = false := rfl
example : Article722_1InterpreterFacts.requirementsMet
    ⟨true, true, true, true, .relatedOrConnectedInCollateralLine 3, true, true, true⟩ false =
    false := rfl
example : article723NotaryEligibleAsToRelationship false .spouse = false := rfl
example : article723NotaryEligibleAsToRelationship false (.relatedOrConnectedInDirectLine 4) =
    false := rfl
example : article723NotaryEligibleAsToRelationship true (.relatedOrConnectedInDirectLine 4) =
    true := rfl
example : article724OfficiatingNotaryMayBeDesignatedLiquidator false = false := rfl
example : article725WitnessEligible true true false = false := rfl
example : article725WitnessEligible true true true = true := rfl
example : article725WitnessIdentificationRequirementMet true false = false := rfl

end QuebecLaw.Successions
