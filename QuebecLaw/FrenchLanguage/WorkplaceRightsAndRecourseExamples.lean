import QuebecLaw.FrenchLanguage.WorkplaceRightsAndRecourse

namespace QuebecLaw.FrenchLanguage

example : section41OfferComplies false = false := rfl
example : section41WrittenContractComplies true true true false true = false := rfl
example : section41WrittenContractComplies false false true false true = true := rfl
example : section41WrittenCommunicationComplies false true = true := rfl
example : section41EmploymentDocumentComplies true true false = false := rfl
example : section42ParallelOffersComply true true false true = false := rfl
example : section43CollectiveAgreementComplies false = false := rfl
example : section43GroupAgreementComplies false true = true := rfl
example : section44AwardTranslation true true false false =
    .certifiedFrenchImmediatelyAttachedAtPartiesCostIfApplicable := rfl
example : section44AwardTranslation true false true true = .certifiedEnglishAtRequestingPartyCost := rfl
example : section45SanctionProhibited true (.frenchOnlyOrInsufficientOtherLanguage false) = false := rfl
example : section45SanctionProhibited true .francizationCommitteeOrSubcommitteeParticipation = true := rfl
example : section45PositionRequirementProhibitedPractice true true false = true := rfl
example : section45_1DiscriminationOrHarassmentProhibited true true .claimedAbilityToUseFrench =
    true := rfl
example : section45_1EmployerMeasuresComply true true false = false := rfl
example : section46PositionRequirementProhibited true true true = false := rfl
example : section46OfferJustificationComplies true false = false := rfl
example : section46_1DeemedInsufficientSteps true false true = true := rfl
example : section46_1InterpretationPermitted true = false := rfl
example : section47CommissionComplaintAvailable true true false 45 = true := rfl
example : section47CommissionComplaintAvailable true true false 46 = false := rfl
example : section47_1SettlementAppointmentPermitted true true true = false := rfl
example : section47_1InformationConfidential true = true := rfl
example : section47_1CompulsionBarApplies true true true = false := rfl
example : section47_1PublicAccessRightBarApplies true = true := rfl
example : section47_2ImmediateReferralRequired true true = false := rfl
example : section47_2AdaptedLabourRemedyRulesApply true = true := rfl
example : section47_2ReinstatementBarApplies true false true = true := rfl
example : section47_3CommissionRepresentationPermitted true true = false := rfl
example : section47_4CommissionComplaintAvailable true true false = true := rfl
example : section47_4LabourStandardsProcedureApplies true = true := rfl
example : section47_5CommissionOmissionMayNotBeInvoked true true = true := rfl
example : section48FrenchDocumentAvailabilityComplies true false = false := rfl
example : section49CommunicationsComply true false true true = true := rfl
example : section49CommunicationsComply true false true false = false := rfl
example : section50Provisions41Through49DeemedIntegral true = true := rfl
example : section50AgreementRemedyRequired true false = false := rfl
example : section50PersonalArbitrationSubmissionPermitted true true true true = true := rfl
example : section50_1FrenchPolicyAndCertificatesRequired true true = true := rfl
example : section50_1BothVersionsAvailableForExamAndCopy true true false = false := rfl
example : section50_1WorkerMayInvokeEitherVersion true true true = true := rfl
example : section50_2FrenchInformationAndServiceRequired true = true := rfl

end QuebecLaw.FrenchLanguage
