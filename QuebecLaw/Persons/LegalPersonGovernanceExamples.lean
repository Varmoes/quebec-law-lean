import QuebecLaw.Persons.LegalPersonGovernance

namespace QuebecLaw.Persons

example : article310GoverningSourceApplies (.unanimousMembersAgreement false) = false := rfl
example : article310ConstitutingActPrevailsOverBylaws true = true := rfl
example : article311ActsThroughOrgan .generalMeetingOfMembers = true := rfl
example : article312OfficerActsBind true false = false := rfl
example : article313BylawsEstablishContractualRelation true = true := rfl
example : article314DefaultPerpetualExistence true = false := rfl
example : article315ContributionBinding true true = false := rfl
example : LegalPersonFraudFacts.article316MayHoldLiable ⟨.director, true, true, true, true⟩ =
    true := rfl
example : LegalPersonFraudFacts.article316MayHoldLiable ⟨.other, true, true, true, true⟩ =
    false := rfl
example : article317InvocationOfPersonalityBarred true true = true := rfl
example : article318CourtMayBindAsLegalPerson true true false = false := rfl
example : article319RatificationAvailable true = true := rfl
example : article319RatificationEffect true = .substitutionWithMandataryRightsAndObligations :=
  rfl
example : article320ActorBound true true false = true := rfl
example : article320ActorBound true true true = false := rfl

end QuebecLaw.Persons
