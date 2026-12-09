import QuebecLaw.Family.QuebecSurrogacyRecords

namespace QuebecLaw.Family

example : QuebecSurrogacyInformationFacts.article541_11RequirementsMet
    ⟨true, false, true, true, true, true⟩ = false := rfl
example : QuebecSurrogacyNotarialAgreementFacts.article541_12RequirementsMet
    ⟨true, true, true, true, false, true⟩ = false := rfl
example : QuebecSurrogacyNotarialAgreementFacts.article541_12RequirementsMet
    ⟨true, true, true, true, true, true⟩ = true := rfl
example : QuebecSurrogacyAgreementContentFacts.article541_13RequirementsMet
    ⟨true, false, true, true, true⟩ = true := rfl
example : article541_14EntrustmentRecipient true false true = none := rfl
example : article541_14LegalDelegation (article541_14EntrustmentRecipient true true false) =
    some .directorOfYouthProtection := rfl
example : article541_14DelegationRecordMeetsForm (.privateWriting true true false) = false := rfl
example : article541_15ConsentWithinWindow 6 = false := rfl
example : article541_15ConsentWithinWindow 7 = true := rfl
example : article541_15ConsentWithinWindow 30 = true := rfl
example : article541_15ConsentWithinWindow 31 = false := rfl
example : (article541_16FiliationRoute true).isExclusiveFiliationRouteWithExpressBirthDeclaration = true := rfl
example : article541_17FiliationRoute true false =
    .acknowledgementOrBloodWithoutSpousalPresumptionOrThirdPersonProviderFiliation := rfl
example : article541_18ConsentDeemed .deathBeforeExpressingWill 29 = false := rfl
example : article541_18ConsentDeemed (.incapacityBeforeExpressingWill false) 30 = false := rfl
example : article541_18FiliationRoute (.incapacityBeforeExpressingWill true) 30 =
    .exclusivelyParentalProjectPartiesFromBirth := rfl
example : article541_18CertificationDisclosurePermitted true false = false := rfl
example : article541_19FiliationRoute true false = .noRouteEstablishedUnderThisRule := rfl
example : article541_19FiliationRoute true true = .exclusivelyParentalProjectParties := rfl

end QuebecLaw.Family
