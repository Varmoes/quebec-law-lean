import QuebecLaw.Persons.ConfinementAndChildren

namespace QuebecLaw.Persons

example : article26ConfinementBasis .holderOfParentalAuthority true false false = false := rfl
example : article26ConfinementBasis (.adultMandataryOrTutor true) false false false = true := rfl
example : article26ConfinementBasis .none false false true = true := rfl
example : article27CourtMayOrderTemporaryConfinement ⟨true, true, true, false⟩ = false := rfl
example : article27CourtMayOrderTemporaryConfinement ⟨true, true, true, true⟩ = true := rfl
example : article27CourtMayAuthorizeOtherExamination ⟨true, true, false, false⟩ true = true := rfl
example : article27PreventiveConfinementAvailable true false = false := rfl
example : article28FirstExamTimely .courtOrderWhenAlreadyPreventivelyConfined 24 = true := rfl
example : article28FirstExamTimely .institutionalTakingInCharge 25 = false := rfl
example : article28SecondExamRequired true = true := rfl
example : article28SecondExamCompliant .institutionalTakingInCharge 96 true = true := rfl
example : article28SecondExamCompliant .courtOrderWhenAlreadyPreventivelyConfined 49 true = false := rfl
example : article28SecondExamCompliant .institutionalTakingInCharge 24 false = false := rfl
example : article28ImmediateReleaseRequired .necessary .unnecessary = true := rfl
example : article28MayKeepWithoutConsentOrOrder .necessary .necessary 47 = true := rfl
example : article28MayKeepWithoutConsentOrOrder .necessary .necessary 48 = false := rfl
example : article29RequiredTopicsCovered ⟨true, true, false⟩ = false := rfl
example : article29ReportTimely 7 = true := rfl
example : article29ReportTimely 8 = false := rfl
example : article29DisclosurePermitted true false = true := rfl
example : article29DisclosurePermitted false false = false := rfl
example : article30CourtAuthorizationConditions ⟨true, false, true⟩ = false := rfl
example : article30CourtAuthorizationConditions ⟨true, true, true⟩ = true := rfl
example : article30_1JudgmentSpecifiesDuration (some 30) = true := rfl
example : article30_1ReleaseRequired false false false = true := rfl
example : article30_1ReleaseRequired true true false = true := rfl
example : article30_1ReleaseRequired true true true = false := rfl
example : article30_1ExtensionConditions ⟨false, true, true⟩ = false := rfl
example : article31InformationRecipient true 13 false .importantLivingConditionsChange =
    some .qualifiedSubstituteConsenter := rfl
example : article31InformationRecipient true 14 false .establishedCarePlan = some .person := rfl
example : article31InformationRecipient true 14 true .importantCarePlanChange =
    some .qualifiedSubstituteConsenter := rfl
example : article32ChildRightApplies .attention true = true := rfl
example : article33ChildDecisionConditions ⟨True, True, fun _ => True⟩ := ⟨trivial, trivial, fun _ => trivial⟩
example (facts : Article33ChildDecisionFacts) (h : article33ChildDecisionConditions facts) :
    facts.considered .spousalViolence ∧ facts.considered .sexualViolence :=
  ⟨h.2.2 .spousalViolence, h.2.2 .sexualViolence⟩
example : article34MustOfferHearing true true = true := rfl
example : article34MustOfferHearing true false = false := rfl
example : article34_1PregnancyConditionForConceivedButUnborn false = false := rfl

end QuebecLaw.Persons
