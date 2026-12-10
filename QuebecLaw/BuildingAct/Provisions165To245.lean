namespace QuebecLaw.BuildingAct.Provisions165To245

/-- B-1.1 s. 86.13. Public certificate register contents. -/
def certificateRegisterComplies (publicRegister namesAndContactsEntered certificateNumbersEntered :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (publicRegister ∧ namesAndContactsEntered ∧
    certificateNumbersEntered)

/-- B-1.1 s. 86.14. Discretionary register and required regulation contents. -/
def problemsRegisterRegulationComplies (registerOfMainObservedProblems
    regulationSpecifiesFormContentAndTerms : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (registerOfMainObservedProblems ∧
    regulationSpecifiesFormContentAndTerms)

/-- B-1.1 s. 87. Statutory identity of the Board. -/
def boardEstablishedAsRegie (bodyIsRegieDuBatimentDuQuebec : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (bodyIsRegieDuBatimentDuQuebec)

/-- B-1.1 s. 88. Own-name acts bind Board alone. -/
def onlyBoardBoundInOwnName (boardActsInOwnName : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (boardActsInOwnName)

/-- B-1.1 s. 89. Government choice and Gazette notice of location or relocation. -/
def headOfficeLocationProcedureComplies (governmentDeterminedLocation gazetteNoticePublished :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentDeterminedLocation ∧ gazetteNoticePublished)

/-- B-1.1 s. 90. Thirteen government appointees, including chair and chief executive. -/
def boardCompositionComplies (members : Nat) (governmentAppointedMembers chairIncluded
    chiefExecutiveIncluded : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (members = 13 ∧ governmentAppointedMembers ∧ chairIncluded ∧
    chiefExecutiveIncluded)

/-- B-1.1 s. 91. Chair appointment from qualifying independent members. -/
def chairDesignationComplies (governmentDesignee memberAppointedUnderFirstParagraph
    independentMember : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentDesignee ∧ memberAppointedUnderFirstParagraph ∧
    independentMember)

/-- B-1.1 s. 91.4. Chief executive's responsibility for implementing board decisions. -/
def chiefExecutiveDecisionImplementationDutyComplies (boardDecisionImplemented : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardDecisionImplemented)

/-- B-1.1 s. 91.5. Three appointments, investigation portfolio and five-year term cap. -/
def vicePresidentAppointmentsComply (count years : Nat) (appointedByGovernment
    investigationVicePresidentIncluded : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (appointedByGovernment ∧ count = 3 ∧ years ≤ 5 ∧
    investigationVicePresidentIncluded)

/-- B-1.1 s. 92. Appointment method governs non-executive vacancy. -/
def replacementMustFollowAppointmentMethod (vacancyOnBoard chiefExecutivePosition : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (vacancyOnBoard ∧ ¬ chiefExecutivePosition)

/-- B-1.1 s. 93. Acting chief executive is selected from vice-presidents. -/
def ministerMustDesignateActingChiefExecutive (chiefExecutiveAbsentOrUnable : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (chiefExecutiveAbsentOrUnable)

/-- B-1.1 s. 95. Full-time requirement for covered officers. -/
def fullTimeRequirement (chiefExecutiveOrVicePresident : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (chiefExecutiveOrVicePresident)

/-- B-1.1 s. 96. Board bears specified costs. -/
def boardBearsCoveredEmploymentCosts (costUnderSection96OrGovernanceAct3_4 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (costUnderSection96OrGovernanceAct3_4)

/-- B-1.1 s. 98. Geographic permission for Board meeting. -/
def meetingPlacePermitted (placeInQuebec : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (placeInQuebec)

/-- B-1.1 s. 99. Unanimously signed decision has regular-meeting value. -/
def signedDecisionEquivalentToMeeting (allMembersSigned : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (allMembersSigned)

/-- B-1.1 s. 100. Quorum and member-present voting majorities. -/
def meetingVotePasses (members present votesInFavour : Nat) (chiefExecutiveOrChairPresent : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (present ≤ members ∧ votesInFavour ≤ present ∧ members < 2 *
    present ∧ chiefExecutiveOrChairPresent ∧ present < 2 * votesInFavour)

/-- B-1.1 s. 100.1. Express waiver or attendance, subject to contest exception. -/
def meetingNoticeWaived (expressWaiver attended attendedToContestLegality : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (expressWaiver ∨ (attended ∧ ¬ attendedToContestLegality))

/-- B-1.1 s. 100.2. Agreement and communication conditions. -/
def remoteParticipationPermitted (allMembersAgreed equipmentEnablesDirectCommunication : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (allMembersAgreed ∧ equipmentEnablesDirectCommunication)

/-- B-1.1 s. 100.3. Meeting equivalence for fully signed resolution. -/
def writtenResolutionEquivalentToMeeting (written allVotingMembersSigned : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (written ∧ allVotingMembersSigned)

/-- B-1.1 s. 101. Approval is effective date trigger. -/
def internalBylawsInForce (bylawsAdopted governmentApprovedBylaws : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (bylawsAdopted ∧ governmentApprovedBylaws)

/-- B-1.1 s. 102. Public Service Act appointment requirement. -/
def staffAppointmentComplies (coveredSecretaryOrStaffAppointment publicServiceActCompliedWith :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSecretaryOrStaffAppointment ∧
    publicServiceActCompliedWith)

/-- B-1.1 s. 109.6. Exclusive functions gate. -/
def commissionerHasExclusiveDecisionalRole (governmentAppointedCommissioner
    functionEnumeratedInSection : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAppointedCommissioner ∧ functionEnumeratedInSection)

/-- B-1.1 s. 109.7. Permission to complete after term expiry. -/
def commissionerMayCompleteAfterTerm (examinationAlreadyBegun termExpired
    chiefExecutiveAllowsCompletion : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (examinationAlreadyBegun ∧ termExpired ∧
    chiefExecutiveAllowsCompletion)

/-- B-1.1 s. 109.8. Government sets applicable remuneration, benefits and conditions. -/
def commissionerEmploymentTermsSetByGovernment (commissionersPayBenefitsOrEmploymentTerms : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (commissionersPayBenefitsOrEmploymentTerms)

/-- B-1.1 s. 110. Statutory public-protection mission. -/
def publicProtectionWithinBoardMission (supervisingAdministrationToProtectPublic : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (supervisingAdministrationToProtectPublic)

/-- B-1.1 s. 111. Qualification oversight. -/
def qualificationChecksWithinBoardResponsibilities (coveredContractorOwnerBuilderOrInspector
    qualificationCheckForIntegrityCompetenceOrSolvency : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredContractorOwnerBuilderOrInspector ∧
    qualificationCheckForIntegrityCompetenceOrSolvency)

/-- B-1.1 s. 112. Reasonable-hour supervisory entry gate. -/
def supervisoryEntryAuthorized (boardExercisingSupervision coveredSite reasonableHour : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardExercisingSupervision ∧ coveredSite ∧ reasonableHour)

/-- B-1.1 s. 113. Notice and return of samples where possible. -/
def samplingSafeguardsComply (personInformed returnPossible returnedAfterAnalysis : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (personInformed ∧ (returnPossible → returnedAfterAnalysis))

/-- B-1.1 s. 114. Authority to require a covered person to submit material, equipment or
    installations to conformity verification. -/
def submissionForTestingAuthority (boardRequest coveredPersonOrUndertaking
    materialEquipmentOrInstallationSubmittedForVerification : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardRequest ∧ coveredPersonOrUndertaking ∧
    materialEquipmentOrInstallationSubmittedForVerification)

/-- B-1.1 s. 115. Scope of tests, photography and recordings. -/
def inspectionEvidenceCollectionScope (board coveredLocation statutoryTestPhotoOrRecording : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (board ∧ coveredLocation ∧ statutoryTestPhotoOrRecording)

/-- B-1.1 s. 116. Scope of order for apparatus and data. -/
def measurementOrderAuthority (board coveredAddressee measurementApparatusAndDataOrder : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (board ∧ coveredAddressee ∧ measurementApparatusAndDataOrder)

/-- B-1.1 s. 117. Authority to require material needed for a check. -/
def supportForCheckMayBeRequired (boardRequest neededToCarryOutCheck : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardRequest ∧ neededToCarryOutCheck)

/-- B-1.1 s. 118. Identity and certificate duty on request. -/
def identificationDutyComplies (credentialsRequested identifiedSelf showedAppointmentCertificate :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (credentialsRequested → identifiedSelf ∧
    showedAppointmentCertificate)

/-- B-1.1 s. 119. Prior network connection consent when required by Board. -/
def connectionConsentRequirementAvailable (boardImposedRequirement electricityOrPipedGasDistributor
    coveredNetworkConnection : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardImposedRequirement ∧ electricityOrPipedGasDistributor ∧
    coveredNetworkConnection)

/-- B-1.1 s. 120. Prior supply authorization when required by Board. -/
def supplyAuthorizationRequirementAvailable (boardImposedRequirement
    electricityGasOrPetroleumDistributor coveredSupply : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardImposedRequirement ∧ electricityGasOrPetroleumDistributor
    ∧ coveredSupply)

/-- B-1.1 s. 121. Specific verification powers and duties imported by reference. -/
def distributionAgentVerificationRulesApply (coveredDistributionAgent
    verifyingCoveredInstallationOrWork : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredDistributionAgent ∧ verifyingCoveredInstallationOrWork)

/-- B-1.1 s. 122. Core content of remedial notice. -/
def remedialNoticeCoreComplies (written identifiesDefects fixesComplianceDeadline : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (written ∧ identifiesDefects ∧ fixesComplianceDeadline)

/-- B-1.1 s. 123. Core content of compliance order. -/
def complianceOrderCoreComplies (boardIssued enjoinsCompliance fixesComplianceDeadline : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardIssued ∧ enjoinsCompliance ∧ fixesComplianceDeadline)

/-- B-1.1 s. 124. Public danger and continuing restriction. -/
def dangerOrderBarsReopeningOrUse (boardBelievedPublicDanger applicableOrder
    boardPermitsReopeningOrUse : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardBelievedPublicDanger ∧ applicableOrder ∧ ¬
    boardPermitsReopeningOrUse)

/-- B-1.1 s. 124.1. Missing or inadequate licence enables suspension. -/
def unlicensedWorkSuspensionAvailable (carriedOutOrCausedWork lacksLicenceOrAppropriateClass :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (carriedOutOrCausedWork ∧ lacksLicenceOrAppropriateClass)

/-- B-1.1 s. 125. Superior Court application for noncompliance. -/
def injunctionApplicationAvailable (boardOrder refusalOrNeglectToComply boardOrInterestedApplicant
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardOrder ∧ refusalOrNeglectToComply ∧
    boardOrInterestedApplicant)

/-- B-1.1 s. 126. Effect on subsequent registered purchaser. -/
def registeredOrderAffectsPurchaser (orderAgainstOwner registeredOrder
    purchaserRightSubsequentlyRegistered : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (orderAgainstOwner ∧ registeredOrder ∧
    purchaserRightSubsequentlyRegistered)

/-- B-1.1 s. 127. Equivalence grounds for alternative approval. -/
def equivalentAlternativeApprovalAvailable (coveredAlternative boardFindsEquivalentQuality
    boardFindsEqualProtectionOfPublic : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredAlternative ∧ (boardFindsEquivalentQuality ∨
    boardFindsEqualProtectionOfPublic))

/-- B-1.1 s. 127.1. Initial and extension limits of alternative-use order. -/
def ministerialAlternativeOrderTermComplies (years extensions longestExtension : Nat)
    (boardApprovalUnder127 ministerConsidersExtensionNecessary : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardApprovalUnder127 ∧ years ≤ 5 ∧ extensions ≤ 2 ∧
    longestExtension ≤ 2 ∧ (0 < extensions → ministerConsidersExtensionNecessary))

/-- B-1.1 s. 128. Board discretion for different measures. -/
def differentMeasuresPermissionAvailable (coveredBuildingFacilityOrInstallation
    codeOrRegulationShownNotReasonablyApplicable : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (coveredBuildingFacilityOrInstallation ∧
    codeOrRegulationShownNotReasonablyApplicable)

/-- B-1.1 s. 128.2. Licence verification duty of CCQ inspectors in overlapping jurisdiction. -/
def ccqInspectorLicenceCheckDutyApplies (ccqInspector overlappingJurisdiction
    coveredContractorOrOwnerBuilder : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ccqInspector ∧ overlappingJurisdiction ∧
    coveredContractorOrOwnerBuilder)

/-- B-1.1 s. 128.3. Adverse permit measure grounds visible in both archived editions. -/
def adversePermitMeasureGroundAvailable (coveredPermit termsViolated
    falsifiedMisrepresentedOrWithheldInformation failedRemedialNotice failedCommissionerCondition
    failedOrder unpaidBoardSum : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredPermit ∧ (termsViolated ∨
    falsifiedMisrepresentedOrWithheldInformation ∨ failedRemedialNotice ∨
    failedCommissionerCondition ∨ failedOrder ∨ unpaidBoardSum))

/-- B-1.1 s. 128.4. Adverse recognition measure grounds. -/
def adverseRecognitionMeasureGroundAvailable (coveredRecognition termsViolated
    falsifiedMisrepresentedOrWithheldInformation failedOrder failedCommissionerCondition
    conflictOfInterest unpaidBoardSum : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredRecognition ∧ (termsViolated ∨
    falsifiedMisrepresentedOrWithheldInformation ∨ failedOrder ∨ failedCommissionerCondition ∨
    conflictOfInterest ∨ unpaidBoardSum))

/-- B-1.1 s. 128.5. Notice, minimum observation period, writing and reasons. -/
def adverseDecisionProcedureComplies (daysForObservations : Nat) (priorWrittenNoticeCompliesWithJ3
    writtenDecision reasonsGiven : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (priorWrittenNoticeCompliesWithJ3 ∧ 10 ≤ daysForObservations ∧
    writtenDecision ∧ reasonsGiven)

/-- B-1.1 s. 129. Inquiry jurisdiction. -/
def boardInquiryAuthority (matterRelatedToAct coveredBoardOrCommissioner : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (matterRelatedToAct ∧ coveredBoardOrCommissioner)

/-- B-1.1 s. 129.1. Construction-related information authority. -/
def constructionInformationRequestAuthority (actOrRegulationsPurpose coveredAccessActBody
    relevantConstructionInformationHeld : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (actOrRegulationsPurpose ∧ coveredAccessActBody ∧
    relevantConstructionInformationHeld)

/-- B-1.1 s. 129.1.1. Personal information exchange permitted by covered agreement. -/
def agreementPersonalInformationExchangeAvailable (coveredGovernmentAgreement accordingToLaw
    agreementPermitsExchange preventionDetectionOrRepressionOfCoveredOffence : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredGovernmentAgreement ∧ accordingToLaw ∧
    agreementPermitsExchange ∧ preventionDetectionOrRepressionOfCoveredOffence)

/-- B-1.1 s. 129.1.2. Agreement with Québec department or body for statutory implementation. -/
def quebecDepartmentAgreementAvailable (quebecGovernmentDepartmentOrBody
    coveredActImplementationPurpose : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (quebecGovernmentDepartmentOrBody ∧
    coveredActImplementationPurpose)

/-- B-1.1 s. 129.2. Disclosure authority and two protected exceptions. -/
def suspectedViolationDisclosurePermitted (beliefActOrOmissionViolatesActOrRegulation
    barredByAccessActSection33 lawyerOrNotaryClientSecrecy : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (beliefActOrOmissionViolatesActOrRegulation ∧ ¬
    barredByAccessActSection33 ∧ ¬ lawyerOrNotaryClientSecrecy)

/-- B-1.1 s. 129.2.1. Civil immunity for good-faith communication. -/
def goodFaithDisclosureCivilImmunity (informationCoveredOrRequiredOrAuthorized
    goodFaithCommunicationToBoard : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (informationCoveredOrRequiredOrAuthorized ∧
    goodFaithCommunicationToBoard)

/-- B-1.1 s. 129.2.2. Reprisals and threats. -/
def reprisalProhibitionApplies (adverseActionOnGroundOfProtectedDisclosureOrCooperation
    threatToDeterDisclosureOrCooperation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (adverseActionOnGroundOfProtectedDisclosureOrCooperation ∨
    threatToDeterDisclosureOrCooperation)

/-- B-1.1 s. 129.2.3. Access and rectification override. -/
def accessOrRectificationBar (informationCommunicatedUnder129_2 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (informationCommunicatedUnder129_2)

/-- B-1.1 s. 129.3. Delegated authority for designated corporations. -/
def professionalCorporationMandateAvailable (governmentGivesMandate corporationNamedInStatute
    mandateWithinPermittedScope : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentGivesMandate ∧ corporationNamedInStatute ∧
    mandateWithinPermittedScope)

/-- B-1.1 s. 129.4. Mandate agreement effective date. -/
def corporationAgreementEffective (gazettePublished specifiedLaterDateMetIfAny : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (gazettePublished ∧ specifiedLaterDateMetIfAny)

/-- B-1.1 s. 129.5. Personnel restriction on access to contractor solvency information. -/
def solvencyInformationAccessGate (coveredOfficerCommitteeMemberOrOfficeHolder
    identifiedInAgreement : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredOfficerCommitteeMemberOrOfficeHolder ∧
    identifiedInAgreement)

/-- B-1.1 s. 129.6. Immunity for good-faith official acts under mandate. -/
def mandataryOfficialActImmunity (protectedCorporationOrIndividual actCarryingOutMandate
    officialAct goodFaith : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (protectedCorporationOrIndividual ∧ actCarryingOutMandate ∧
    officialAct ∧ goodFaith)

/-- B-1.1 s. 129.7. Transfer of record status within agreement scope. -/
def boardRecordBecomesCorporationRecord (boardRecord withinAgreementTransferScope : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardRecord ∧ withinAgreementTransferScope)

end QuebecLaw.BuildingAct.Provisions165To245
