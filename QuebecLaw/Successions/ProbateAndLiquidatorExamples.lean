import QuebecLaw.Successions.ProbateAndLiquidator

namespace QuebecLaw.Successions

example : article772ProbateRequirements .witnessed true true false true = true := rfl
example : article773ContestationBarredByAcknowledgement true = true := rfl
example : article773AcknowledgingPersonMayApplyForProbate true = true := rfl
example : article774ReconstitutionRequirements true true false true true true = false := rfl
example : article775TestimonyMayBeAdmitted .heldByThirdPerson true true = false := rfl

example : article776LiquidationDutiesSatisfied
    ⟨true, true, true, true, true, true, true, true, false⟩ = false := rfl
example : article777LiquidatorExercisesSeisin true true false = false := rfl
example : article777PublicationRequirements
    ⟨true, true, false, true, true, true, true⟩ = false := rfl
example : article778DirectionDeemedUnwritten true false true = true := rfl
example : article779SimplifiedLiquidationAvailable true false = false := rfl
example : article780PersistsSeparateAgainst .particularLegateeCreditor false = true := rfl
example : article781PreferredOverHeirCreditor .particularLegatee = true := rfl

example : article782HeirPropertyAvailableForSuccessionDebts true false = false := rfl
example : article782HeirCreditorRank .beforeOpening = .priority := rfl
example : article782HeirCreditorRank .afterOpening = .concurrent := rfl
example : article783LiquidatorEligible (.legalPerson false) = false := rfl
example : article784FreeToDeclineOffice false = true := rfl
example : article785HeirsMayDesignateAndProvideReplacement true 2 4 = false := by decide
example : article785HeirsMayDesignateAndProvideReplacement true 3 4 = true := by decide
example : article785_1RepresentativeDesignates .minor .representedHeirAndRepresentativeOnly false
    = true := rfl
example : article785_1DesignationRequirements true true = false := rfl

end QuebecLaw.Successions
