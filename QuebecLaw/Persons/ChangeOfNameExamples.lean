import QuebecLaw.Persons.ChangeOfName

namespace QuebecLaw.Persons

example : article57NameChangeAuthorized none = false := rfl
example : article57NameChangeAuthorized (some .court) = true := rfl
example : article58RegistrarHasAuthority true true false = false := rfl
example : article58RegistrarHasAuthority false false true = true := rfl
example : article59QuebecDomicileRequirementMet false true = true := rfl
example : article60ApplicationSourcePermitted (.minorActingAlone 13) = false := rfl
example : article60ApplicationSourcePermitted (.minorActingAlone 14) = true := rfl
example : article60ApplicationSourcePermitted (.parentsSurnameChangeApplication true true) =
    true := rfl
example : Article61NameChangeApplicationFacts.requirementsMet ⟨true, true, true, false, true⟩ =
    false := rfl
example : article62ObjectionCounts true 13 .tutor = true := rfl
example : article62ObjectionCounts true 14 .tutor = false := rfl
example : article62ObjectionCounts true 14 .minor = true := rfl
example : article62MinorChangeBarred false false false = true := rfl
example : article62MinorChangeBarred true false true = false := rfl
example : article63ApplicationPublicationRequirementMet false ⟨false, true, false⟩ = true := rfl
example : article63ApplicationPublicationRequirementMet false ⟨false, false, false⟩ = false := rfl
example : article63RegistrarMayRequireAdditionalInformation true = true := rfl
example : article63ThirdPersonMustHaveOpportunityToStateViews true = true := rfl
example : article64DeterminedByGovernmentRegulation .feeExemptPersonsOrCategories = true := rfl
example : article65ExclusiveCourtJurisdiction .changeOfFiliation = true := rfl
example : article65ExclusiveCourtJurisdiction .other = false := rfl
example : article66MinorMayActAlone 14 = true := rfl
example : article66SoloApplicationNoticeRequirementMet 14 true false = false := rfl
example : article66SoloApplicationNoticeRequirementMet 14 true true = true := rfl
example : article66_1MaySubmitProposedAdministrativeApplicationToCourt true true false =
    false := rfl
example : article66_1MaySubmitProposedAdministrativeApplicationToCourt true true true =
    true := rfl
example : article67NameChangeEffective (.judgmentAuthorizingChange false) = false := rfl
example : article67NameChangeEffective (.registrarDecisionAuthorizingChange true) = true := rfl
example : article67DecisionNoticePublicationRequired true ⟨false, false, true⟩ = false := rfl
example : article67DecisionNoticePublicationRequired true ⟨false, false, false⟩ = true := rfl
example : article68RightsAndObligationsUnaffected true = true := rfl
example : article69FormerNameDocumentDeemedUnderNewName true true = true := rfl
example : article69DocumentRectificationDemandAvailable true true false = false := rfl
example : article70ProceedingContinuesUnderNewName true true = true := rfl

end QuebecLaw.Persons
