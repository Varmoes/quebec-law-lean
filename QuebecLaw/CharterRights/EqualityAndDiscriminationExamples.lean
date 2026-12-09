import QuebecLaw.CharterRights.EqualityAndDiscrimination

namespace QuebecLaw.CharterRights

example : discriminationUnderSection10 .ethnicOrNationalOrigin true false = false := rfl
example : discriminationUnderSection10 (.age true) true true = false := rfl
example : discriminationUnderSection10 .meansToPalliateHandicap true true = true := rfl
example : prohibitedHarassmentUnderSection10_1 .pregnancy true = true := rfl
example : communicationProhibitedUnderSection11 .authorizeSuchAct true = true := rfl

private def privateRoomRental : CharterRoomRentalFacts := ⟨true, true, true, false⟩

example : privateRoomRental.exemptFromSections12And13 = true := rfl
example : refusalProhibitedUnderSection12 true true privateRoomRental.exemptFromSections12And13 =
    false := rfl
example : juridicalClauseProhibitedAndWithoutEffectUnderSection13 true false = true := rfl
example : discriminatoryAccessInterferenceProhibited .publicTransportation true = true := rfl
example : discriminationInEmploymentMatterProhibited .probationDuration true = true := rfl
example : discriminationInAssociationMatterProhibited .other .admission true = false := rfl
example : employmentBureauDiscriminationProhibited .applicationClassification true true =
    true := rfl
example : protectedInformationRequestProhibitedUnderSection18_1 .religion true false true false =
    true := rfl
example : protectedInformationRequestProhibitedUnderSection18_1 .religion true false true true =
    false := rfl
example : employmentConvictionPenaltyProhibited .dismissal true false true = true := rfl
example : employmentConvictionPenaltyProhibited .refusalToHire false true false = false := rfl
example : equalPayWithoutDiscriminationRequired true true false = false := rfl
example : payDifferenceDeemedNondiscriminatoryUnderSection19 .seniority false = false := rfl
example : payEquityMeasureDeemedNondiscriminatoryOnBasisOfSex true true = true := rfl
example : distinctionDeemedNondiscriminatoryUnderSection20 false true true false .religious =
    true := rfl
example : distinctionDeemedNondiscriminatoryUnderSection20 false false true false .religious =
    false := rfl
example : coveredContractOrPlanRiskDistinctionNondiscriminatory .age true true true false =
    false := rfl
example : coveredContractOrPlanRiskDistinctionNondiscriminatory .health true true false false =
    true := rfl

end QuebecLaw.CharterRights
