import QuebecLaw.Property.CoownershipFractionsAndDeclaration

namespace QuebecLaw.Property

example : article1045PresumedSharedWall true true .betweenPrivateAndCommon = true := rfl
example : article1045PresumedSharedWall true false .betweenPrivatePortions = false := rfl
example : article1046UndividedOwnershipInCommonPortions true = true := rfl
example : article1046CommonShare 18 = 18 := rfl
example : article1047FractionAlienationIncludes .part true =
    [.shareOfCommonPortions, .applicableRightToUseRestrictedCommonPortions] := rfl
example : article1048SeparationBarApplies .actionInPartition true = true := rfl
example : article1049AlienationPrerequisitesMet true (.newFraction true false true) = false := rfl
example : article1049AlienationPrerequisitesMet true
    (.alteredBoundariesOfContiguousPrivatePortions true) = true := rfl
example : article1050SeparateFractionPurposes = [.propertyAssessment, .propertyTaxation] := rfl
example : article1050SyndicateMustBeImpleaded true = true := rfl
example : article1051DivisionProportion .priorClaim true 12 (some 20) = some 20 := rfl
example : article1051DivisionProportion .hypothec false 12 none = none := rfl
example : article1052DeclarationComplete ⟨true, true, false⟩ = false := rfl
example : article1053ConstitutingActComplete ⟨true, false, true, true, true⟩ = false := rfl
example : article1054BylawsComplete ⟨true, true, true⟩ = true := rfl
example : article1055RealRightRequiredInDescription .accessoryAdditionalSecurity = false := rfl
example : article1055DescriptionComplete true false = false := rfl
example : article1056RestrictionPermitted false false true = true := rfl
example : article1057Opposable true .syndicateGaveCopyInCoOwnerDefault = true := rfl
example : article1057Opposable true .noQualifyingDelivery = false := rfl
example : article1058HoldingOrAlienationPermitted true ⟨true, true, false, true⟩ = false := rfl
example : article1059FormSatisfied true (.declaration true true false) = false := rfl
example : article1059FormSatisfied true (.constitutingActOrFractionDescriptionAmendment true) =
    true := rfl
example : article1060LandRegisterEntryScope (.constitutingActOrFractionDescriptionAmendment false) =
    .commonOnly := rfl
example : article1060LandFilingCompliant true true
    (.constitutingActOrFractionDescriptionAmendment true) .commonOnly = false := rfl
example : article1060LandFilingCompliant false true .declaration .commonAndPrivate = false := rfl
example : article1060BylawAmendmentCompliant true false true = false := rfl
example : article1060NoticeToOwnerRequired true true = true := rfl
example : article1061RegistrationValidForAppurtenantShare true false = true := rfl

end QuebecLaw.Property
