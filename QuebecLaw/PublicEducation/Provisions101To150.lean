namespace QuebecLaw.PublicEducation.Provisions101To150

/-- I-13.3, s. 66. -/
def schoolGoverningBoardOperatingBudgetBalanced (verifiedEditionApplicability : Prop) (expenditures allocatedResources : Nat) : Prop :=
  verifiedEditionApplicability ∧ (expenditures = allocatedResources)

/-- I-13.3, s. 67. -/
def schoolGoverningBoardMeetingRulesCompliant
    (verifiedEditionApplicability : Prop) (scheduledMeetings advanceDays : Nat) (agendaAndDocumentsSentToAllMembersAndSubstitutes : Prop) : Prop :=
  verifiedEditionApplicability ∧ (5 ≤ scheduledMeetings ∧ 7 ≤ advanceDays ∧ agendaAndDocumentsSentToAllMembersAndSubstitutes)

/-- I-13.3, s. 68. -/
def schoolGoverningBoardMayCloseMeeting (verifiedEditionApplicability : Prop) (matterCouldCauseInjuryToPerson : Prop) : Prop :=
  verifiedEditionApplicability ∧ (matterCouldCauseInjuryToPerson)

/-- I-13.3, s. 68.1. -/
def schoolBoardRemoteMeetingParticipationPermitted
    (verifiedEditionApplicability : Prop) (directCommunicationForParticipantsAndAttendees internalRulesProhibit boardMemberOrPrincipalPhysicallyPresent : Prop) : Prop :=
  verifiedEditionApplicability ∧ (directCommunicationForParticipantsAndAttendees ∧
    ¬ internalRulesProhibit ∧ boardMemberOrPrincipalPhysicallyPresent)

/-- I-13.3, s. 69. -/
def schoolBoardMinutesReadingMayBeOmitted
    (verifiedEditionApplicability : Prop) (copyDeliveredToEachMemberPresent : Prop) (hoursBeforeApprovalMeeting : Nat) : Prop :=
  verifiedEditionApplicability ∧ (copyDeliveredToEachMemberPresent ∧ 6 ≤ hoursBeforeApprovalMeeting)

/-- I-13.3, s. 70. -/
def schoolBoardMemberConflictDutiesSatisfied
    (verifiedEditionApplicability : Prop) (coveredConflictingEnterpriseInterest writtenDisclosureToPrincipal declinedVoteAndInfluence withdrewDuringDiscussionOrVote : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredConflictingEnterpriseInterest → (writtenDisclosureToPrincipal ∧
    declinedVoteAndInfluence ∧ withdrewDuringDiscussionOrVote))

/-- I-13.3, s. 71. -/
def schoolBoardMemberCoreConductDutiesSatisfied
    (verifiedEditionApplicability : Prop) (withinConferredFunctionsAndPowers reasonableCarePrudenceAndDiligence honestyLoyaltyAndListedInterests democraticAndQuebecValuesAndStateLaicityGuideConduct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinConferredFunctionsAndPowers ∧
    reasonableCarePrudenceAndDiligence ∧ honestyLoyaltyAndListedInterests ∧ democraticAndQuebecValuesAndStateLaicityGuideConduct)

/-- I-13.3, s. 72. -/
def schoolBoardGoodFaithActProceedingsProtection
    (verifiedEditionApplicability : Prop) (boardMember goodFaithActInExerciseOfFunctions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardMember ∧ goodFaithActInExerciseOfFunctions)

/-- I-13.3, s. 73. -/
def schoolBoardMemberThirdPartyDefenceRequired
    (verifiedEditionApplicability : Prop) (memberProsecutedByThirdPerson actInExerciseOfBoardFunctions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (memberProsecutedByThirdPerson ∧ actInExerciseOfBoardFunctions)

/-- I-13.3, s. 73. Defence-cost repayment is discretionary on either the penal or criminal
route without a statutory exception, or the liability route for a bad-faith official act. -/
def schoolBoardMemberDefenceCostRepaymentAvailable
    (verifiedEditionApplicability penalOrCriminalProsecution reasonableGroundsActWasLawful
      withdrawnDismissedDischargedOrAcquitted foundLiableForDamageFromBadFaithOfficialAct : Prop) : Prop :=
  verifiedEditionApplicability ∧
    ((penalOrCriminalProsecution ∧ ¬ reasonableGroundsActWasLawful ∧
      ¬ withdrawnDismissedDischargedOrAcquitted) ∨ foundLiableForDamageFromBadFaithOfficialAct)

/-- I-13.3, s. 74. -/
def schoolEducationalProjectGovernanceSatisfied
    (verifiedEditionApplicability : Prop) (boardAnalyzedSchoolSituation consideredCentreCommitmentToSuccessPlan adoptedAndOverseesProject evaluatesAtSpecifiedIntervals concertedActionThroughout : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardAnalyzedSchoolSituation ∧
    consideredCentreCommitmentToSuccessPlan ∧ adoptedAndOverseesProject ∧ evaluatesAtSpecifiedIntervals ∧ concertedActionThroughout)

/-- I-13.3, s. 75. -/
def schoolEducationalProjectPublicationTimely
    (verifiedEditionApplicability : Prop) (sentToSchoolServiceCentre madePublic : Prop) (daysAfterSending : Nat) : Prop :=
  verifiedEditionApplicability ∧ (sentToSchoolServiceCentre ∧ madePublic ∧ daysAfterSending ≤ 30)

/-- I-13.3, s. 75.0.1. -/
def schoolFinancialContributionWithinActualCost
    (verifiedEditionApplicability : Prop) (coveredRequiredFee : Prop) (contribution actualCost : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredRequiredFee ∧ contribution ≤ actualCost)

/-- I-13.3, s. 75.1. -/
def schoolAntiBullyingPlanCoreRequirementsSatisfied
    (verifiedEditionApplicability : Prop) (boardAdoptedPrincipalPlanInMinisterForm confidentialityAndReportingIncluded supportSanctionsAndFollowUpIncluded dedicatedSexualViolenceSectionWithRequiredTrainingAndSafeguards reviewedAnnuallyAndUpdatedIfNeeded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardAdoptedPrincipalPlanInMinisterForm ∧
    confidentialityAndReportingIncluded ∧ supportSanctionsAndFollowUpIncluded ∧ dedicatedSexualViolenceSectionWithRequiredTrainingAndSafeguards ∧ reviewedAnnuallyAndUpdatedIfNeeded)

/-- I-13.3, s. 75.2. -/
def schoolAntiBullyingUndertakingsSpecified
    (verifiedEditionApplicability : Prop) (undertakingsForVictimAndParentsSpecified perpetratorActionsAndUndertakingsSpecified : Prop) : Prop :=
  verifiedEditionApplicability ∧ (undertakingsForVictimAndParentsSpecified ∧ perpetratorActionsAndUndertakingsSpecified)

/-- I-13.3, s. 75.3. -/
def schoolStaffPreventionDutySatisfied
    (verifiedEditionApplicability : Prop) (staffCollaboratesWithPlan seesToPreventionForStudents : Prop) : Prop :=
  verifiedEditionApplicability ∧ (staffCollaboratesWithPlan ∧ seesToPreventionForStudents)

/-- I-13.3, s. 76. -/
def schoolConductRuleApprovalAndContentsSatisfied
    (verifiedEditionApplicability : Prop) (approvedPrincipalRulesAndSafetyMeasures specifiedRequiredAttitudes specifiedProhibitedConduct specifiedProportionateSanctions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (approvedPrincipalRulesAndSafetyMeasures ∧
    specifiedRequiredAttitudes ∧ specifiedProhibitedConduct ∧ specifiedProportionateSanctions)

/-- I-13.3, s. 77. -/
def schoolPlanCollaborationProcedureSatisfied
    (verifiedEditionApplicability : Prop) (planDevelopedWithSchoolStaff generalMeetingProcedureEstablished principalFixedProcedureInDefault : Prop) : Prop :=
  verifiedEditionApplicability ∧ (planDevelopedWithSchoolStaff ∧
    (generalMeetingProcedureEstablished ∨ principalFixedProcedureInDefault))

/-- I-13.3, s. 77.1. -/
def schoolDocumentCostPrinciplesEstablished
    (verifiedEditionApplicability : Prop) (principalProposed governingBoardEstablishedCostPrinciples : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalProposed ∧ governingBoardEstablishedCostPrinciples)

/-- I-13.3, s. 77.2. -/
def schoolChildcareOperatingRulesCompliant
    (verifiedEditionApplicability : Prop) (principalProposed governingBoardAdopted conformsToSection256Framework : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalProposed ∧ governingBoardAdopted ∧ conformsToSection256Framework)

/-- I-13.3, s. 78. -/
def schoolBoardAdviceToServiceCentreRequired
    (verifiedEditionApplicability : Prop) (matterMustBeSubmitted likelyFacilitatesSchoolOperation likelyImprovesSchoolServiceOrganization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (matterMustBeSubmitted ∨ likelyFacilitatesSchoolOperation ∨ likelyImprovesSchoolServiceOrganization)

/-- I-13.3, s. 78.1. -/
def schoolBoardAdviceToPrincipalAvailable
    (verifiedEditionApplicability : Prop) (membersTotal membersApproving : Nat) (facilitatesProperSchoolOperation excludedSubject : Prop) : Prop :=
  verifiedEditionApplicability ∧ (0 < membersTotal ∧
    membersApproving ≤ membersTotal ∧ 2 * membersTotal ≤ 3 * membersApproving ∧ facilitatesProperSchoolOperation ∧ ¬ excludedSubject)

/-- I-13.3, s. 78.2. -/
def schoolBoardSupportCommitteeAvailable (verifiedEditionApplicability : Prop) (supportsBoardInExerciseOfFunctions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (supportsBoardInExerciseOfFunctions)

/-- I-13.3, s. 79. -/
def schoolGoverningBoardConsultationRequired
    (verifiedEditionApplicability : Prop) (schoolDeedAmendmentOrRevocation principalSelectionCriteria : Prop) : Prop :=
  verifiedEditionApplicability ∧ (schoolDeedAmendmentOrRevocation ∨ principalSelectionCriteria)

/-- I-13.3, s. 80. -/
def schoolBoardPoolingOrJointActivityAgreementAvailable
    (verifiedEditionApplicability : Prop) (withinBoardPowers otherInstitutionOfSameCentre involvesPoolingOrJointActivity : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinBoardPowers ∧ otherInstitutionOfSameCentre ∧ involvesPoolingOrJointActivity)

/-- I-13.3, s. 81. -/
def schoolBoardInformationTransmissionSatisfied
    (verifiedEditionApplicability : Prop) (centreRequiresForExerciseOfFunctions informationFurnishedInSpecifiedFormAndTime : Prop) : Prop :=
  verifiedEditionApplicability ∧ (centreRequiresForExerciseOfFunctions → informationFurnishedInSpecifiedFormAndTime)

/-- I-13.3, s. 82. -/
def schoolBoardAnnualActivityReportSatisfied
    (verifiedEditionApplicability : Prop) (boardPreparedAndAdopted compliedWithSection4576Regulation copySentToCentre : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardPreparedAndAdopted ∧ compliedWithSection4576Regulation ∧ copySentToCentre)

/-- I-13.3, s. 83. -/
def schoolBoardAnnualServiceQualityReportingSatisfied
    (verifiedEditionApplicability : Prop) (parentsAndCommunityInformedOfServices serviceQualityReportedAnnually : Prop) : Prop :=
  verifiedEditionApplicability ∧ (parentsAndCommunityInformedOfServices ∧ serviceQualityReportedAnnually)

/-- I-13.3, s. 83.1. -/
def schoolPreventionResultsEvaluationAndDistributionSatisfied
    (verifiedEditionApplicability : Prop) (annuallyEvaluatedPreventionAndResponseResults reportDistributedToParentsStaffAndAssignedRegionalOmbudsman : Prop) : Prop :=
  verifiedEditionApplicability ∧ (annuallyEvaluatedPreventionAndResponseResults ∧
    reportDistributedToParentsStaffAndAssignedRegionalOmbudsman)

/-- I-13.3, s. 84. -/
def basicSchoolRegulationImplementationApproved
    (verifiedEditionApplicability : Prop) (principalProposedApproach governingBoardApproved : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalProposedApproach ∧ governingBoardApproved)

/-- I-13.3, s. 85. -/
def schoolProgramAdaptationApproachApprovalSatisfied
    (verifiedEditionApplicability : Prop) (principalProposedOverallApproach governingBoardApprovedEnrichmentAdaptationOrLocalProgramApproach : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalProposedOverallApproach ∧
    governingBoardApprovedEnrichmentAdaptationOrLocalProgramApproach)

/-- I-13.3, s. 86. -/
def schoolSubjectTimeAllocationApprovalCompliant
    (verifiedEditionApplicability : Prop) (principalProposed governingBoardApproved compulsoryObjectivesAndContentsSecured certificationRulesSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalProposed ∧
    governingBoardApproved ∧ compulsoryObjectivesAndContentsSecured ∧ certificationRulesSatisfied)

/-- I-13.3, s. 87. -/
def schoolActivityProgrammingApprovalRequired
    (verifiedEditionApplicability : Prop) (principalProposedEducationActivities changesRegularArrivalDepartureOrRequiresLeavingPremises : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalProposedEducationActivities ∧ changesRegularArrivalDepartureOrRequiresLeavingPremises)

/-- I-13.3, s. 88. -/
def specialEducationalServicesImplementationApprovalSatisfied
    (verifiedEditionApplicability : Prop) (principalProposedApplicableStudentOrSpecialServicesApproach governingBoardApproved : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalProposedApplicableStudentOrSpecialServicesApproach ∧ governingBoardApproved)

/-- I-13.3, s. 89. -/
def educationalServiceProposalCollaborationSatisfied
    (verifiedEditionApplicability : Prop) (teacherCollaborationRoute : Bool) (teachersCollaborated schoolStaffCollaborated : Prop) : Prop :=
  verifiedEditionApplicability ∧ (if teacherCollaborationRoute then teachersCollaborated else schoolStaffCollaborated)

/-- I-13.3, s. 89.1. -/
def schoolBoardParentsMayConsultSchoolParents
    (verifiedEditionApplicability : Prop) (parentsServingOnBoard educationalServiceMatter : Prop) : Prop :=
  verifiedEditionApplicability ∧ (parentsServingOnBoard ∧ educationalServiceMatter)

/-- I-13.3, s. 89.2. -/
def schoolStudentConsultationDutySatisfied
    (verifiedEditionApplicability : Prop) (schoolYearRelevantOperationsConsultation studentsMayCommentOnTheirOwnTopics : Prop) (consultationsDuringYear : Nat) : Prop :=
  verifiedEditionApplicability ∧ (schoolYearRelevantOperationsConsultation ∧
    studentsMayCommentOnTheirOwnTopics ∧ 1 ≤ consultationsDuringYear)

/-- I-13.3, s. 90. -/
def schoolBoardSupplementaryServiceOrganizationAvailable
    (verifiedEditionApplicability : Prop) (supplementalEducationalOrSocialCulturalSportsServices : Prop) : Prop :=
  verifiedEditionApplicability ∧ (supplementalEducationalOrSocialCulturalSportsServices)

/-- I-13.3, s. 91. -/
def schoolBoardSupplementaryServicesContractAvailable
    (verifiedEditionApplicability : Prop) (inSchoolServiceCentreName withinSchoolBudget forSection90GoodsOrServices : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inSchoolServiceCentreName ∧ withinSchoolBudget ∧ forSection90GoodsOrServices)

/-- I-13.3, s. 92. -/
def schoolSupplementaryServiceRevenueCredited
    (verifiedEditionApplicability : Prop) (revenueFromSection90GoodsOrServices creditedToSchoolAppropriation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (revenueFromSection90GoodsOrServices → creditedToSchoolAppropriation)

/-- I-13.3, s. 93. -/
def longSchoolPremisesUseAgreementAuthorized
    (verifiedEditionApplicability : Prop) (coveredPremisesUseAgreement : Prop) (termExceedsOneYear : Prop) (priorCentreAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPremisesUseAgreement ∧ (termExceedsOneYear → priorCentreAuthorization))

/-- I-13.3, s. 94. -/
def schoolVoluntaryContributionMayBeAccepted
    (verifiedEditionApplicability : Prop) (inSchoolServiceCentreName fundsSchoolActivity incompatibleCondition : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inSchoolServiceCentreName ∧ fundsSchoolActivity ∧ ¬ incompatibleCondition)

/-- I-13.3, s. 95. -/
def schoolAnnualBudgetApprovalProcessSatisfied
    (verifiedEditionApplicability : Prop) (proposedByPrincipal adoptedByBoard submittedForCentreApproval : Prop) : Prop :=
  verifiedEditionApplicability ∧ (proposedByPrincipal ∧ adoptedByBoard ∧ submittedForCentreApproval)

/-- I-13.3, s. 96. -/
def schoolParentOrganizationFormationCompliant
    (verifiedEditionApplicability : Prop) (section47ParentsMeetingDecidedToForm nameCompositionAndRulesDetermined membersElected : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section47ParentsMeetingDecidedToForm ∧ nameCompositionAndRulesDetermined ∧ membersElected)

/-- I-13.3, s. 96.1. -/
def multipleParentOrganizationsAvailable
    (verifiedEditionApplicability : Prop) (multipleImmovablesInEstablishmentDeed bothElementaryAndSecondaryInstruction : Prop) : Prop :=
  verifiedEditionApplicability ∧ (multipleImmovablesInEstablishmentDeed ∨ bothElementaryAndSecondaryInstruction)

/-- I-13.3, s. 96.2. -/
def parentOrganizationEducationalPurpose
    (verifiedEditionApplicability : Prop) (encouragesParentCollaborationOnEducationalProject parentParticipationInChildEducationalSuccess : Prop) : Prop :=
  verifiedEditionApplicability ∧ (encouragesParentCollaborationOnEducationalProject ∧ parentParticipationInChildEducationalSuccess)

/-- I-13.3, s. 96.3. -/
def parentOrganizationAdviceAvailable
    (verifiedEditionApplicability : Prop) (matterConcernsParents matterReferredByGoverningBoardParentRepresentatives : Prop) : Prop :=
  verifiedEditionApplicability ∧ (matterConcernsParents ∨ matterReferredByGoverningBoardParentRepresentatives)

/-- I-13.3, s. 96.4. -/
def parentOrganizationSchoolSupportAvailable
    (verifiedEditionApplicability : Prop) (parentParticipationOrganization requestedFreeSchoolSupportAndFacilities conformsToPrincipalConditionsSetAfterBoardConsultation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (parentParticipationOrganization ∧
    requestedFreeSchoolSupportAndFacilities ∧ conformsToPrincipalConditionsSetAfterBoardConsultation)

/-- I-13.3, s. 96.5. -/
def secondarySecondCycleStudentCommitteeFormationDuty
    (verifiedEditionApplicability : Prop) (schoolOffersSecondarySecondCycle septemberOfSchoolYear : Prop) : Prop :=
  verifiedEditionApplicability ∧ (schoolOffersSecondarySecondCycle ∧ septemberOfSchoolYear)

/-- I-13.3, s. 96.6. -/
def studentCommitteeEducationalPurpose
    (verifiedEditionApplicability : Prop) (supportsStudentCollaborationOnEducationalProject encouragesParticipationInEducationalSuccessActivitiesAndConsultation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (supportsStudentCollaborationOnEducationalProject ∧
    encouragesParticipationInEducationalSuccessActivitiesAndConsultation)

/-- I-13.3, s. 96.7. -/
def studentOrganizationOnsiteMeetingAvailable
    (verifiedEditionApplicability : Prop) (studentCommitteeOrRepresentativeAssociation meetingForOrganizationalFunctions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (studentCommitteeOrRepresentativeAssociation ∧ meetingForOrganizationalFunctions)

end QuebecLaw.PublicEducation.Provisions101To150
