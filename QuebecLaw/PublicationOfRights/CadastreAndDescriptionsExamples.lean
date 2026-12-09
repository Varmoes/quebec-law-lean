import QuebecLaw.PublicationOfRights.CadastreAndDescriptions

namespace QuebecLaw.PublicationOfRights

example : article3024SubjectWithinRegulationPower (.documentFormOrContent true) = false := rfl
example : article3025MayChangeHoursOrTemporarilyClose true = true := rfl
example : ImmatriculationFacts.article3026Complete
    ⟨true, true, true, true, false, true⟩ = false := rfl
example : article3027PlanAccuracyPresumed true = true := rfl
example : article3028PlanEffectiveFrom none = none := rfl
example : article3028OpeningOrderAndDiligenceMet true false = false := rfl
example : article3028_1RenewalRequired true true = false := rfl
example : article3028_1InitiallyPreservedRightsIneffectiveAgainstThirdPerson true false true =
    true := rfl
example : article3029MinisterMustTransmitCopies true false = false := rfl
example : article3030OwnershipLotRequirementMet true false = true := rfl
example : article3030DeclarationImmatriculationRequirementMet false = false := rfl
example : article3031MayImmatriculateSitus .connectionToServedImmovable = false := rfl
example : article3032LotNumbersSufficient true false = false := rfl
example : article3033MustRefuseForMissingLotDescription true false true = false := rfl
example : article3034MustRefuseForSerialDescription true true false = true := rfl
example : article3035Route .unopened false false false = .indexOfNamesOnly := rfl
example : article3035Route .unopened true true true = .applicationToOpenFile := rfl
example : article3035Route .unopened true false true = .noRouteEstablished := rfl
example : article3035Route .openedWithoutReference false false false = .noRouteEstablished := rfl
example : article3035ResourceRightEligibleForSerialFile false = false := rfl

end QuebecLaw.PublicationOfRights
