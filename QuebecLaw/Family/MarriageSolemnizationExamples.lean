import QuebecLaw.Family.MarriageSolemnization

namespace QuebecLaw.Family

example : article365MarriageFormMet true true false = false := rfl
example : article365MarriageFormMet true true true = true := rfl
example : Article366OfficiantBasis.competent (.otherMinisterDesignate false) = false := rfl
example : Article366OfficiantBasis.competent
    (.residentMinisterOfReligion true true true true false true) = false := rfl
example : Article366OfficiantBasis.competent (.temporaryNonresidentMinisterOfReligion true true) =
    true := rfl
example : Article366OfficiantBasis.competent (.governmentMohawkAgreement true false) =
    false := rfl
example : article367MinisterOfReligionCannotBeCompelled true = true := rfl

example : article368PublicationConditionMet false true 19 = false := by decide
example : article368PublicationConditionMet false true 20 = true := by decide
example : article368PublicationConditionMet true false 0 = true := rfl
example : Article369PublicationDetails.complies ⟨true, true, true, false⟩ = false := rfl
example : article369RegistrarMustVerifyCompetence true = true := rfl

example : article370RegistrarMayDispenseWithPublication true false = false := rfl
example : article370OfficiantMayDispenseWithPublication true true true = true := rfl
example : article370OfficiantMayDispenseWithPublication true true false = false := rfl
example : article370OfficiantDispensationFilingComplies false true = false := rfl
example : article371RenewalOfPublicationRequired true false = true := rfl
example : article371RenewalOfPublicationRequired true true = false := rfl

example : article372MayOpposeMarriage true true = true := rfl
example : Article372MinorRole.defendant.mayActAlone = true := rfl
example : Article373OfficiantChecks.complies
    ⟨true, true, true, .civilUnionWithSameIntendedSpouse, .civilUnionWithSameIntendedSpouse, true⟩ =
    true := rfl
example : Article373OfficiantChecks.complies
    ⟨true, true, true, .none, .civilUnionWithOtherSpouse, true⟩ = false := rfl
example : Article373OfficiantChecks.complies ⟨true, true, true, .none, .none, false⟩ =
    false := rfl
example : article373MinorApplicationAdviceRequirementMet false = false := rfl
example : Article374CeremonyFacts.complies ⟨true, false, true⟩ = false := rfl

example : article375DeclarationTransmittedInTime true 30 = true := by decide
example : article375DeclarationTransmittedInTime true 31 = false := by decide
example : Article376OfficiantFeeRoute.designatedMunicipalOfficial.fundingSource =
    .municipalByLawDutiesWithinRegulatedLimitsForMunicipality := rfl
example : Article376OfficiantFeeRoute.clerkOrDeputyClerk.fundingSource =
    .regulatedDutiesForMinisterOfFinance := rfl
example : article376_1RuleApplies true false = false := rfl
example : article376_2MayTakeClassifiedMeasure true false = false := rfl

example : article377MinisterMustInformRegistrar true true = false := rfl
example : article377NotarialListCommunicationComplies true false = false := rfl
example : article377NoticeDue .religiousSociety true = true := rfl
example : article378ProofModeSufficient false true = true := rfl
example : article379FormDefectOfActSuppliedByStatus true true = true := rfl
example : article379FormDefectOfActSuppliedByStatus false true = false := rfl

end QuebecLaw.Family
