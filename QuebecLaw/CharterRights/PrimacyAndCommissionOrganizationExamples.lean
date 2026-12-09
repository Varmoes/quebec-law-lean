import QuebecLaw.CharterRights.PrimacyAndCommissionOrganization

namespace QuebecLaw.CharterRights

example : section52DerogationBarred true false true = false := rfl
example : section53ResolveInterpretiveDoubtInKeepingWithCharter true = true := rfl
example : section54CharterBindsState = true := rfl
example : section55MatterCoveredByLegislativeScope false = false := rfl
example : section56ActorIncludedInExtendedMeaning (.numberedSection 23) .coroner = true := rfl
example : section56ActorIncludedInExtendedMeaning (.numberedSection 24) .coroner = false := rfl
example : QuebecRightsCommissionMission.protectChildrensInterestsAndYouthProtectionRights ∈
    section57CommissionMissions := by decide
example : section58AppointmentRequirementsMet true true 80 120 = true := rfl
example : section58AppointmentRequirementsMet true true 79 120 = false := rfl
example : section58_1RequiredQualificationsMet true false = false := rfl
example : section58_3TermRequirementsMet true true = false := rfl
example : section59MayReduceFixedCompensation = false := rfl
example : section60MemberRemainsInOffice false true = false := rfl
example : section61ComplaintsCommitteeRequirementsMet true 3 = true := rfl
example : RightsCommissionArbitratorDesignationFacts.section62RequirementsMet
    ⟨true, true, true, true, false⟩ = false := rfl
example : section62ArbitrationChapterApplies true true = false := rfl
example : section63GovernmentMustSetStandards true = true := rfl
example : section64OathRequirementMet .designatedArbitrator .presidentOfCommission true = true :=
  rfl
example : RightsCommissionLeadershipFacts.section65RequirementsMet ⟨true, true, false, true⟩ =
    false := rfl
example : section66PresidentMayExerciseDelegatedPower .section77FirstParagraph true = true := rfl
example : section67TemporaryReplacement true false true = .otherVicePresident := rfl
example : section68InquiryCommissionersPowersApply .staff true true = false := rfl
example : section69AdditionalOfficeRequiredIn .quebecCity = .montreal := rfl

end QuebecLaw.CharterRights
