import QuebecLaw.Family.AdoptionEligibility

namespace QuebecLaw.Family

example : article543AdoptionConditionsMet true true true = false := rfl
example : QuebecIndigenousAdoptionCustomFacts.article543_1MaySubstituteConditions
    ⟨true, true, false, true⟩ = false := rfl
example : article543_1SubsequentProvisionApplies true false = true := rfl
example : article543_1AuthorityEligible true .authorityForAdoptersCommunityOrNation = false := rfl
example : IndigenousAdoptionCertificateFacts.article543_1CertificateRequirementsMet
    ⟨true, true, true, true, true, false, true⟩ = false := rfl
example : article544MinorAdoptionConsentOrEligibilityMet false true = true := rfl
example : article544_1ConsentCovers .noRecognition .recognizesPreExistingBondOrBonds =
    false := rfl
example : article544_1ConsentCovers .either .recognizesPreExistingBondOrBonds = true := rfl
example : article545AdultAdopteeRequirementMet false true = true := rfl
example : article546AdopterConfigurationPermitted [true, true] = true := rfl
example : article546AdopterConfigurationPermitted [true, false] = false := rfl
example : article547AgeDifferenceRequirementMet false true false = true := rfl
example : article547_1AssessmentRule true = .atCourtsDiscretion := rfl
example : article548ConsentFormMet true false = false := rfl
example : articles549And550ConsentRule 9 .consentNotEstablished =
    .noConsentBarrierUnderTheseRules := rfl
example : articles549And550ConsentRule 10 .consentNotEstablished =
    .consentRequiredAndMissing := rfl
example : articles549And550ConsentRule 13 .refuses = .courtMayDeferOrGrantDespiteRefusal := rfl
example : articles549And550ConsentRule 14 .refuses = .refusalBarsAdoption := rfl
example : article550RefusalBarsAdoption 14 true = true := rfl

end QuebecLaw.Family
