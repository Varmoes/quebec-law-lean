import QuebecLaw.Obligations.HypothecObligationsAndForm

namespace QuebecLaw.Obligations

example : article2687ObligationMayBeSecured .nonMonetary = true := rfl
example : article2688MissingOrPartialPrestationNoInvalidity true true = true := rfl
example : article2689SpecificSumRequirementMet false = false := rfl
example : article2690EffectiveRateSufficient true = true := rfl
example : article2691MaySeekReduction true true = true := rfl
example : article2691MaySeekCancellation true true false = false := rfl
example : HypothecRepresentativeAppointmentAuthority.article2692CanAppoint .grantor = true := rfl
example : HypothecRepresentativeCandidate.article2692Eligible .soleCreditor = true := rfl
example : article2692ReplacementBasis false = .creditorDetermination := rfl
example : article2692SecurityContinuesForSuccessor true = true := rfl
example : article2692RepresentativeHypothecAvailable true = true := rfl
example : article2692FormRequirementMet true false = true := rfl
example : article2692FormRequirementMet false false = false := rfl
example : article2692SuccessorMayExerciseHypothecRights true true false = false := rfl
example : article2692SuccessorMayExerciseHypothecRights true false false = true := rfl
example : article2693ImmovableFormRequirementMet false = false := rfl
example : article2694ImmovableDescriptionRequirementMet true = true := rfl
example : Article2695HypothecObject.classifiedImmovable .insuranceIndemnitiesCoveringRents =
    true := rfl
example : article2696WrittenFormRequirementMet false = false := rfl
example : Article2697MovableDescription.requirementMet (.universality true) = true := rfl
example : article2698TakesEffect false = false := rfl
example : article2698RankDate (some (10 : Nat)) = some 10 := rfl
example : article2699OpposableFromPerformance true true (some 10) = true := rfl
example : article2699OpposableFromPerformance true true (some 11) = false := rfl
example : Article2700NoticeFacts.preservedByNotice
    ⟨true, false, some .writtenConsentToTransfer, true, true, some 15, some 16⟩ = true := rfl
example : Article2700NoticeFacts.copyTransmittedOnTime
    ⟨true, false, some .writtenConsentToTransfer, true, true, some 15, some 16⟩ = false := rfl
example : Article2700NoticeFacts.preservedByNotice
    ⟨true, false, some .writtenTransferAndAcquirerInformation, true, true, some 16, some 15⟩ =
    false := rfl
example : article2701PublicationPermitted true = true := rfl
example : article2701_1DeemedPublished true = true := rfl
example : article2701_1HypothecsRankConcurrently 1 = false := rfl
example : article2701_1HypothecsRankConcurrently 2 = true := rfl

end QuebecLaw.Obligations
