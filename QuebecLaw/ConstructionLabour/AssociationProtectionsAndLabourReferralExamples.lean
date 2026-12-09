import QuebecLaw.ConstructionLabour.AssociationProtectionsAndLabourReferral

namespace QuebecLaw.ConstructionLabour

example : section96ConstitutiveRulesComply
    ⟨true, true, true, true, true, true, true, false, true, true, true, true⟩ = false := rfl
example : section96ListedDecisionComplies .strike true true 5 10 = false := rfl
example : section96ListedDecisionComplies .strike true true 6 10 = true := rfl
example : section97ConstitutiveApprovalComplies false true 0 0 = true := rfl
example : section97ConstitutiveApprovalComplies true false 6 10 = true := rfl
example : section97ReviewIntervalComplies 6 4 = false := rfl
example : section97_1SecretBallotDurationComplies .principalAssessment 11 = false := rfl
example : section97_1SecretBallotDurationComplies .principalAssessment 12 = true := rfl
example : section97_2PrincipalAssessmentAuthorized true 5 10 = false := rfl
example : section97_3MeetingNoticeComplies true true true false true = false := rfl
example : section98SolicitationProhibited true false true = false := rfl
example : section99WorkplaceMemberMeetingProhibited true true = false := rfl
example : section100EmployerSideInterferenceProhibited true true = true := rfl
example : section100EmployeeSideInterferenceProhibited true true false = true := rfl
example : section101ConductProhibited .pressuresThirdPartyToCommitProhibitedAction
    .penalizeUnionChoiceOrMembership = true := rfl
example : section101_1EmploymentReferenceProhibited true false true = false := rfl
example : section102NonmembershipDiscriminationProhibited true true false = false := rfl
example : section104MembershipRefusalProhibited true true = true := rfl
example : section105ComplaintTimely .complainantBecameAware true true true 15 = true := rfl
example : section105ComplaintTimely .actOccurred true true true 16 = false := rfl
example : section106RespondentBearsGoodAndSufficientReasonBurden true = true := rfl
example : section107AdaptedLabourCodeRemedyRulesApply true = true := rfl
example : section107Section15aIndemnityMayBindNonEmployer true = true := rfl
example : section107ReinstatementWithBenefitsMayBeOrdered false true = false := rfl
example : section107_1ReferralServiceProvisionPermitted .creeNationGovernment false = false := rfl
example : section107_1DeemedAssociation .kativikRegionalGovernment = true := rfl
example : section107_2CommissionReferralParticipationPermitted true false = false := rfl
example : section107_3LicenceApplicationQualifies false true = false := rfl
example : section107_3DisqualifyingOffence true false = true := rfl
example : section107_4BureauWithinMinistryOfLabour = true := rfl
example : section107_5BureauMustSendRelevantInformation true false = false := rfl
example : section107_6CommissionExpenseObligationComplies true false = false := rfl
example : section107_7AutomaticRegistration true true = true := rfl
example : section107_7EmployeeAvailabilityReportingComplies true false true = false := rfl
example : section107_8MayAccessDeclaredNeeds false false = false := rfl
example : section107_8AssociationMayProvideCandidate true false true = false := rfl
example : section107_9HiringCompliesWithDeclaration true 8 9 = false := rfl
example : section107_9MustHireCandidateReferredByService = false := rfl
example : section107_9DirectReferralRequestProhibited true = true := rfl
example : section107_10HiringNumberRequirementComplies true false true = false := rfl
example : section107_10CommissionMustAssignNumber true true = true := rfl
example : section107_11EmploymentEventNoticeComplies .layoff true false = false := rfl

end QuebecLaw.ConstructionLabour
