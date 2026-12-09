import QuebecLaw.Successions.WitnessedWillsAndLegacyKinds

namespace QuebecLaw.Successions

example : article726HolographFormMet true true false = false := rfl
example : WitnessedWillExecutionFacts.article727RequirementsMet
    ⟨true, true, .testatorAcknowledgedEarlierSignature, true⟩ = true := rfl
example : article728PageRequirementsMet true false true = true := rfl
example : article728PageRequirementsMet true false false = false := rfl
example : UnreadableWillExecutionFacts.article729RequirementsMet
    ⟨true, true, true, .testatorAcknowledgedEarlierSignature, true⟩ = false := rfl
example : article730WrittenDeclarationMeetsRequirements true true true = true := rfl
example : InterpretedWitnessedWillFacts.article730_1RequirementsMet
    ⟨true, true, true, false, false, true, true, true, .other, true, true⟩ = true := rfl
example : InterpretedWitnessedWillFacts.article730_1RequirementsMet
    ⟨true, true, true, true, false, true, true, true, .other, true, true⟩ = false := rfl
example : article730_1InterpreterRelationDisqualifies (.collateralRelativeOrAffine 3) = true := rfl
example : article730_1InterpreterRelationDisqualifies (.collateralRelativeOrAffine 4) = false := rfl
example : articles732To735LegacyKind .entireSuccession = .universal := rfl
example : articles732To735LegacyKind (.ownershipOrDismembermentOfWholeOrAliquotShareOfCategory
    .acquests) = .generalTitle := rfl
example : articles732To735LegacyKind .other = .particularTitle := rfl

end QuebecLaw.Successions
