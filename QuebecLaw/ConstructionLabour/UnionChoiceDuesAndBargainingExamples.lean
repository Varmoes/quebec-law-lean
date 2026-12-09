import QuebecLaw.ConstructionLabour.UnionChoiceDuesAndBargaining

namespace QuebecLaw.ConstructionLabour

example : section35RepresentativenessPercent 2 3 = some (200, 3) := rfl
example : section35RepresentativenessPercent 0 0 = none := rfl
example : section35_2ChoiceAvailable true false true true = false := rfl
example : section35_2LastChoiceMaintainedForSection38 true true true = true := rfl
example : section35_2CommissionListDeliveryComplies true true 14 = false := rfl
example : section35_3PresumptionContinues true true 20260701 20260630 = false := rfl
example : section35_3PresumptionContinues true true 20260630 20260630 = true := rfl
example : section35_3NewChoiceRequired true = true := rfl
example : section35_3NewChoiceComplies true true false = false := rfl
example : section35_4CommissionNoticeRequired true = true := rfl
example : section36UnionCardRequired false true = true := rfl
example : section36UnionCardContentsComply true false true true = false := rfl
example : section36UnionCardEffectiveDate 20260501 = 20260501 := rfl
example : section36_1NewEntrantCardMayIssue true true false = false := rfl
example : section36_1CardEffectiveDate 20260504 = 20260504 := rfl
example : section37CardAssociationDeemedLastActualChoice true true false = false := rfl
example : section38AssessmentAmount 100 (some 20) = 120 := rfl
example : section38EmployerRemittanceComplies true false = false := rfl
example : section38_1OptionalAssessmentRequired .csdCsnOrFtq true false false
    (.coveredLegalChallengeOrContribution true false) = false := rfl
example : section38_1OptionalAssessmentRequired .csdCsnOrFtq true false false
    (.advertisingCampaign true true false false) = false := rfl
example : section38_1OptionalAssessmentRequired .csdCsnOrFtq true false false
    (.participationInSocialMovement true false false) = true := rfl
example : section38_1OptionalAssessmentRequired .section1AOrBAssociationOrAffiliatedEmployeeAssociation
    true false true (.participationInSocialMovement true false false) = false := rfl
example : section38_1RelatedExpenditureRequiresOptionalFunds true true = true := rfl
example : section38_2AnnualMemberPresentationComplies true true true false = false := rfl
example : section38_2MemberVotingDocumentComplies true false true true = false := rfl
example : section38_3OptionalAssessmentAuthorized true true 30 12 6 10 = true := rfl
example : section38_3OptionalAssessmentAuthorized true true 30 12 5 10 = false := rfl
example : section38_3OptionalAssessmentAuthorized true true 31 12 6 10 = false := rfl
example : section39ConstructionEmploymentPermitted true false = false := rfl
example : section40EmployerMembershipAndRemittanceComply true true false = false := rfl
example : section41DesignatedAgent true false = .employersAssociation := rfl
example : section41DesignatedAgent false false = .sectorBasedAssociation := rfl
example : section41EmploymentConditionMayBeNegotiated true false = false := rfl
example : section41_1DistributionAndInformationComply true false = false := rfl
example : section41_2BylawContentsComply ⟨true, true, true, true, false, true⟩ = false := rfl
example : section41_2EmployerEligibleToParticipate true false = false := rfl
example : section41_2_1RecognizedClientConsultationRequired .residential true = false := rfl
example : section41_2_1RecognizedClientConsultationRequired .civilEngineeringAndRoads true =
    true := rfl
example : section41_3RepresentativeAssociationMayNegotiate true false = false := rfl
example : section41_4NoticeComplies true 6 = false := rfl
example : section41_4NoticeComplies true 7 = true := rfl
example : section41_4MinisterMustAppointProtocolArbitrator false = true := rfl
example : section41_4ArbitralProtocolModificationPermitted true = true := rfl

end QuebecLaw.ConstructionLabour
