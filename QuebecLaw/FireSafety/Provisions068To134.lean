namespace QuebecLaw.FireSafety.Provisions068To134

/-- S-3.4, s. 66. -/
def boardMeetingQuorumSatisfied
    (verifiedEditionApplicability : Prop) (membersPresent : Nat) (chairPresent solelyTemporaryConflictDepartures : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((8 ≤ membersPresent ∧ chairPresent) ∨ solelyTemporaryConflictDepartures)

/-- S-3.4, s. 67. -/
def assistantDirectorAppointmentTermCompliant
    (verifiedEditionApplicability : Prop) (appointedByGovernmentWhenRequired : Prop) (termYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (appointedByGovernmentWhenRequired ∧ termYears ≤ 5)

/-- S-3.4, s. 68. -/
def schoolStaffingByLawCompliant (verifiedEditionApplicability : Prop) (staffingPlan appointmentCriteriaAndProcess : Prop) : Prop :=
  verifiedEditionApplicability ∧ (staffingPlan ∧ appointmentCriteriaAndProcess)

/-- S-3.4, s. 69. -/
def schoolPersonnelConflictProhibited
    (verifiedEditionApplicability : Prop) (memberOfPersonnel conflictingEmploymentOrInterest : Prop) : Prop :=
  verifiedEditionApplicability ∧ (memberOfPersonnel ∧ conflictingEmploymentOrInterest)

/-- S-3.4, s. 70. -/
def schoolInstrumentPersonalSignatureGate
    (verifiedEditionApplicability : Prop) (chairSigned directorGeneralSigned staffSignedUnderPublishedResolution : Prop) : Prop :=
  verifiedEditionApplicability ∧ (chairSigned ∨ directorGeneralSigned ∨ staffSignedUnderPublishedResolution)

/-- S-3.4, s. 71. -/
def schoolInternalCommitteeByLawAvailable (verifiedEditionApplicability : Prop) (coveredCommitteeManagementSubject : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredCommitteeManagementSubject)

/-- S-3.4, s. 72. -/
def schoolRestrictedTransactionRequiresAuthorization (verifiedEditionApplicability : Prop) (transactionInStatutoryList : Prop) : Prop :=
  verifiedEditionApplicability ∧ (transactionInStatutoryList)

/-- S-3.4, s. 73. -/
def schoolGovernmentFinancialSupportAvailable
    (verifiedEditionApplicability : Prop) (specifiedGuaranteeOrAdvance governmentTermsSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (specifiedGuaranteeOrAdvance ∧ governmentTermsSatisfied)

/-- S-3.4, s. 74. -/
def schoolStateImmovableTransferDutyException (verifiedEditionApplicability : Prop) (schoolAcquiresImmovableInStateDomain : Prop) : Prop :=
  verifiedEditionApplicability ∧ (schoolAcquiresImmovableInStateDomain)

/-- S-3.4, s. 75. -/
def schoolCommercialOrFinancialActProhibited
    (verifiedEditionApplicability : Prop) (operatesCommercialEnterprise buysEnterpriseShares grantsLoanGiftGrantOrSurety : Prop) : Prop :=
  verifiedEditionApplicability ∧ (operatesCommercialEnterprise ∨ buysEnterpriseShares ∨ grantsLoanGiftGrantOrSurety)

/-- S-3.4, s. 76. -/
def schoolServiceChargeGate
    (verifiedEditionApplicability : Prop) (isTuition tuitionByLawSatisfied ministerAuthorizedOtherServiceCharge : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((isTuition ∧ tuitionByLawSatisfied) ∨ (¬ isTuition ∧ ministerAuthorizedOtherServiceCharge))

/-- S-3.4, s. 77. -/
def schoolFiscalYearEnd (verifiedEditionApplicability : Prop) (month day : Nat) : Prop :=
  verifiedEditionApplicability ∧ (month = 6 ∧ day = 30)

/-- S-3.4, s. 78. -/
def schoolAuditRequired (verifiedEditionApplicability : Prop) (annualAuditDue governmentOrderedAudit : Prop) : Prop :=
  verifiedEditionApplicability ∧ (annualAuditDue ∨ governmentOrderedAudit)

/-- S-3.4, s. 79. -/
def schoolReportingTimely
    (verifiedEditionApplicability : Prop) (monthsFromFiscalYearEnd daysFromApplicableTablingTrigger : Nat) (sentBothReports tabledBothReports : Prop) : Prop :=
  verifiedEditionApplicability ∧ (monthsFromFiscalYearEnd ≤ 4 ∧
    sentBothReports ∧ daysFromApplicableTablingTrigger ≤ 30 ∧ tabledBothReports)

/-- S-3.4, s. 81. -/
def commissionerFireInvestigationFunctionApplies
    (verifiedEditionApplicability : Prop) (coveredFireInvestigation displacedByCoronerUnderSection82 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredFireInvestigation ∧ ¬ displacedByCoronerUnderSection82)

/-- S-3.4, s. 82. -/
def coronerFireInvestigationResponsibility (verifiedEditionApplicability : Prop) (fireInvolvesLossOfLife : Prop) : Prop :=
  verifiedEditionApplicability ∧ (fireInvolvesLossOfLife)

/-- S-3.4, s. 83. -/
def goodFaithCommissionerProtectionApplies
    (verifiedEditionApplicability : Prop) (commissionerOrAuthorizedActor goodFaithActWithinFunctions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionerOrAuthorizedActor ∧ goodFaithActWithinFunctions)

/-- S-3.4, s. 84. -/
def commissionerReviewOrInjunctionBar
    (verifiedEditionApplicability : Prop) (officialCommissionerOrAuthorizedActor reviewOrInjunction jurisdictionalQuestion : Prop) : Prop :=
  verifiedEditionApplicability ∧ (officialCommissionerOrAuthorizedActor ∧ reviewOrInjunction ∧ ¬ jurisdictionalQuestion)

/-- S-3.4, s. 85. -/
def ordinaryCommissionerAppointmentCompliant (verifiedEditionApplicability : Prop) (governmentAppointed ministerRecommended : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentAppointed ∧ ministerRecommended)

/-- S-3.4, s. 86. -/
def exceptionalCommissionerAppointmentAvailable
    (verifiedEditionApplicability : Prop) (exceptionalCase particularFireOrSeriesOfSimilarFires : Prop) : Prop :=
  verifiedEditionApplicability ∧ (exceptionalCase ∧ particularFireOrSeriesOfSimilarFires)

/-- S-3.4, s. 87. -/
def commissionerTermCompliant (verifiedEditionApplicability : Prop) (governmentAppointed : Prop) (termYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (governmentAppointed ∧ termYears ≤ 5)

/-- S-3.4, s. 88. -/
def ordinaryCommissionerCompensationFundingCompliant
    (verifiedEditionApplicability : Prop) (governmentSetCompensation legislativeAppropriationsUsed localCharterException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentSetCompensation ∧ legislativeAppropriationsUsed ∧ ¬ localCharterException)

/-- S-3.4, s. 89. -/
def commissionerMinisterialResourceDutySatisfied
    (verifiedEditionApplicability : Prop) (necessaryPersonnelAndMaterialResourcesProvided : Prop) : Prop :=
  verifiedEditionApplicability ∧ (necessaryPersonnelAndMaterialResourcesProvided)

/-- S-3.4, s. 90. -/
def commissionerOathPreconditionSatisfied
    (verifiedEditionApplicability : Prop) (beforeTakingOffice prescribedOathBeforeAuthorizedRecipient : Prop) : Prop :=
  verifiedEditionApplicability ∧ (beforeTakingOffice ∧ prescribedOathBeforeAuthorizedRecipient)

/-- S-3.4, s. 91. -/
def commissionerActivityReportTimely
    (verifiedEditionApplicability : Prop) (sentToMinisterByMarch31 precedingCalendarYearCovered : Prop) : Prop :=
  verifiedEditionApplicability ∧ (sentToMinisterByMarch31 ∧ precedingCalendarYearCovered)

/-- S-3.4, s. 92. -/
def fireNoticeRecipientDuty
    (verifiedEditionApplicability : Prop) (undeterminedOriginAndProbableCauses unclearCircumstances apparentConnectionToOtherFires lossOfLife : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((undeterminedOriginAndProbableCauses ∨ unclearCircumstances ∨ apparentConnectionToOtherFires) ∧
    ¬ lossOfLife)

/-- S-3.4, s. 93. -/
def commissionerInvestigationRequired
    (verifiedEditionApplicability : Prop) (coveredFireInCommissionerJurisdiction commencedOnOwnInitiative ministerRequested : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredFireInCommissionerJurisdiction ∧ (commencedOnOwnInitiative ∨ ministerRequested))

/-- S-3.4, s. 94. -/
def fireSearchReportDeliveryRequired
    (verifiedEditionApplicability : Prop) (firefighterOrPeaceOfficerSearched sameFireUnderCommissionerInvestigation commissionerRequested : Prop) : Prop :=
  verifiedEditionApplicability ∧ (firefighterOrPeaceOfficerSearched ∧
    sameFireUnderCommissionerInvestigation ∧ commissionerRequested)

/-- S-3.4, s. 95. -/
def investigativePremisesEntryGate
    (verifiedEditionApplicability : Prop) (authorizedActor properInvestigationPurpose priorJudicialAuthorization classifiedStatutoryException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (authorizedActor ∧
    properInvestigationPurpose ∧ (priorJudicialAuthorization ∨ classifiedStatutoryException))

/-- S-3.4, s. 96. -/
def occupiedPremisesInspectionTimingGate
    (verifiedEditionApplicability : Prop) (judicialConditionsSatisfied reasonableHour immediatePreservationNecessary : Prop) : Prop :=
  verifiedEditionApplicability ∧ (judicialConditionsSatisfied ∧ (reasonableHour ∨ immediatePreservationNecessary))

/-- S-3.4, s. 97. -/
def investigationEntryCredentialsRequired
    (verifiedEditionApplicability : Prop) (commissionerOrDesignatedPersonEntered requestedToIdentify : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionerOrDesignatedPersonEntered ∧ requestedToIdentify)

/-- S-3.4, s. 98. -/
def penalProcedureSeizedItemRulesApply (verifiedEditionApplicability : Prop) (documentOrThingSeizedInInvestigation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (documentOrThingSeizedInInvestigation)

/-- S-3.4, s. 99. -/
def investigationReportTransmissionCompliant
    (verifiedEditionApplicability : Prop) (diligentlyDrafted certifiedCopiesToMinisterAndNoticeSender : Prop) : Prop :=
  verifiedEditionApplicability ∧ (diligentlyDrafted ∧ certifiedCopiesToMinisterAndNoticeSender)

/-- S-3.4, s. 100. -/
def discretionaryFireInquiryAvailable
    (verifiedEditionApplicability : Prop) (investigationComplete commissionerConsidersExpedient noCurrentPoliceInvestigationImpediment : Prop) : Prop :=
  verifiedEditionApplicability ∧ (investigationComplete ∧ commissionerConsidersExpedient ∧ noCurrentPoliceInvestigationImpediment)

/-- S-3.4, s. 101. -/
def ministerRequestedInquiryRequired
    (verifiedEditionApplicability : Prop) (ministerRequestsInquiry noControllingSection102Bar : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerRequestsInquiry ∧ noControllingSection102Bar)

/-- S-3.4, s. 102. -/
def pendingCriminalCaseBarsFireInquiry
    (verifiedEditionApplicability : Prop) (connectedCriminalProceedingBrought judgmentResJudicata : Prop) : Prop :=
  verifiedEditionApplicability ∧ (connectedCriminalProceedingBrought ∧ ¬ judgmentResJudicata)

/-- S-3.4, s. 103. -/
def singleFireInquiryCountsCompliant (verifiedEditionApplicability : Prop) (inquiryCount : Nat) : Prop :=
  verifiedEditionApplicability ∧ (inquiryCount ≤ 1)

/-- S-3.4, s. 104. -/
def fireInquiryDiligenceSatisfied (verifiedEditionApplicability : Prop) (inquiryConductedDiligently : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inquiryConductedDiligently)

/-- S-3.4, s. 105. -/
def investigationRulesApplyToInquiry
    (verifiedEditionApplicability : Prop) (qualifyingInvestigationRuleAppliedWithAdaptations : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingInvestigationRuleAppliedWithAdaptations)

/-- S-3.4, s. 106. -/
def fireInquiryVenuePermitted
    (verifiedEditionApplicability : Prop) (localMunicipalityOrJudicialDistrictOfAnyFire exceptionalCircumstancesJustifyOtherVenue : Prop) : Prop :=
  verifiedEditionApplicability ∧ (localMunicipalityOrJudicialDistrictOfAnyFire ∨ exceptionalCircumstancesJustifyOtherVenue)

/-- S-3.4, s. 107. -/
def fireInquiryNecessaryAssistanceAvailable
    (verifiedEditionApplicability : Prop) (commissionerConsidersNecessary statutorySupportRole : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionerConsidersNecessary ∧ statutorySupportRole)

/-- S-3.4, s. 108. -/
def fireInquiryNoticeCompliant
    (verifiedEditionApplicability : Prop) (reasonableNoticeOfPlaceDateTime sentToMinisterProsecutorAndRecognizedInterestedParties : Prop) : Prop :=
  verifiedEditionApplicability ∧ (reasonableNoticeOfPlaceDateTime ∧ sentToMinisterProsecutorAndRecognizedInterestedParties)

/-- S-3.4, s. 109. -/
def closedFireHearingOrderAvailable (verifiedEditionApplicability : Prop) (publicOrderGrounds : Prop) : Prop :=
  verifiedEditionApplicability ∧ (publicOrderGrounds)

/-- S-3.4, s. 110. -/
def hearingInformationPublicationBanAvailable
    (verifiedEditionApplicability : Prop) (necessaryForPublicInterestOrProtectedPersonalInterest informationConfidential : Prop) : Prop :=
  verifiedEditionApplicability ∧ (necessaryForPublicInterestOrProtectedPersonalInterest ∨ informationConfidential)

/-- S-3.4, s. 111. -/
def inquiryOpeningExplanationCompliant
    (verifiedEditionApplicability : Prop) (purposeAndGroundsDisclosed alternativeLocationChosen : Prop) (locationReasonsDisclosed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (purposeAndGroundsDisclosed ∧ (alternativeLocationChosen → locationReasonsDisclosed))

/-- S-3.4, s. 112. -/
def hearingFairConductDutySatisfied (verifiedEditionApplicability : Prop) (commissionerConductedProceedingsFairly : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionerConductedProceedingsFairly)

/-- S-3.4, s. 113. -/
def relevantWitnessSummonsRequired
    (verifiedEditionApplicability : Prop) (commissionerBelievesPersonCanProvideRelevantInformation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionerBelievesPersonCanProvideRelevantInformation)

/-- S-3.4, s. 114. -/
def witnessWarrantApplicationAvailable
    (verifiedEditionApplicability : Prop) (witnessDulySummoned expensesAdvanced failedToAppear : Prop) : Prop :=
  verifiedEditionApplicability ∧ (witnessDulySummoned ∧ expensesAdvanced ∧ failedToAppear)

/-- S-3.4, s. 115. -/
def youthProtectionCustodyRequired (verifiedEditionApplicability : Prop) (arrestedOnWitnessWarrant : Prop) (ageYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (arrestedOnWitnessWarrant ∧ ageYears < 18)

/-- S-3.4, s. 116. -/
def unswornWitnessMayBeHeard
    (verifiedEditionApplicability : Prop) (commissionerFindsNoUnderstandingOfOath understandsDutyOfTruth canRelateKnownFacts : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionerFindsNoUnderstandingOfOath ∧ understandsDutyOfTruth ∧ canRelateKnownFacts)

/-- S-3.4, s. 117. -/
def witnessRightsExplanationDutySatisfied
    (verifiedEditionApplicability : Prop) (privilegeRightsAndSelfIncriminationProtectionExplained : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privilegeRightsAndSelfIncriminationProtectionExplained)

/-- S-3.4, s. 118. -/
def professionalDisclosureCompulsionGate
    (verifiedEditionApplicability : Prop) (disclosedByReasonOfProfessionOrPosition protectedByCCPOrLegalClericalConfidentiality : Prop) : Prop :=
  verifiedEditionApplicability ∧ (disclosedByReasonOfProfessionOrPosition ∧ ¬ protectedByCCPOrLegalClericalConfidentiality)

/-- S-3.4, s. 119. -/
def interestedParticipantRelevantQuestionAvailable
    (verifiedEditionApplicability : Prop) (prosecutorOrInterestedPersonOrCounsel relevantAndNecessaryQuestion : Prop) : Prop :=
  verifiedEditionApplicability ∧ (prosecutorOrInterestedPersonOrCounsel ∧ relevantAndNecessaryQuestion)

/-- S-3.4, s. 120. -/
def inquiryRecordingCompliant
    (verifiedEditionApplicability : Prop) (allRequiredEvidenceRepresentationsAndRulingsRecorded courtPermittedRecordingMethod : Prop) : Prop :=
  verifiedEditionApplicability ∧ (allRequiredEvidenceRepresentationsAndRulingsRecorded ∧ courtPermittedRecordingMethod)

/-- S-3.4, s. 121. -/
def inquiryRecorderOathCompliant (verifiedEditionApplicability : Prop) (beforeActing prescribedOathBeforeCommissioner : Prop) : Prop :=
  verifiedEditionApplicability ∧ (beforeActing ∧ prescribedOathBeforeCommissioner)

/-- S-3.4, s. 122. -/
def ministerRequestedInquiryResumptionRequired
    (verifiedEditionApplicability : Prop) (inquiryAdjourned ministerRequiresResumption : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inquiryAdjourned ∧ ministerRequiresResumption)

/-- S-3.4, s. 123. -/
def hearingReportTransmissionCompliant
    (verifiedEditionApplicability : Prop) (hearingCompleted reportDiligentlyDrafted certifiedCopyToMinisterAndNoticeSender : Prop) : Prop :=
  verifiedEditionApplicability ∧ (hearingCompleted ∧ reportDiligentlyDrafted ∧ certifiedCopyToMinisterAndNoticeSender)

/-- S-3.4, s. 124. -/
def inquiryReportInvestigationAppendicesDutySatisfied
    (verifiedEditionApplicability : Prop) (documentsProducedDuringInvestigationAppended : Prop) : Prop :=
  verifiedEditionApplicability ∧ (documentsProducedDuringInvestigationAppended)

/-- S-3.4, s. 125. -/
def unrecoveredInquiryMaterialDestructionAvailable
    (verifiedEditionApplicability : Prop) (inquiryComplete materialNotRecovered oneYearPeriodExpired : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inquiryComplete ∧ materialNotRecovered ∧ oneYearPeriodExpired)

/-- S-3.4, s. 126. -/
def fireRecommendationsTransmissionRequired
    (verifiedEditionApplicability : Prop) (commissionerConsidersTransmissionAppropriate concernedRecipient : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionerConsidersTransmissionAppropriate ∧ concernedRecipient)

/-- S-3.4, s. 127. -/
def appendedFireReportDocumentPublic
    (verifiedEditionApplicability : Prop) (transmittedToBothRequiredRecipients isPeaceOfficerReport disclosureBanApplies : Prop) : Prop :=
  verifiedEditionApplicability ∧ (transmittedToBothRequiredRecipients ∧ ¬ isPeaceOfficerReport ∧ ¬ disclosureBanApplies)

/-- S-3.4, s. 128. -/
def minorIdentityDisclosureProhibited
    (verifiedEditionApplicability : Prop) (personInvolvedInFireOrCalledAsWitness revealsIdentityNameOrAddress : Prop) (ageYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (personInvolvedInFireOrCalledAsWitness ∧ revealsIdentityNameOrAddress ∧ ageYears < 18)

/-- S-3.4, s. 129. -/
def reportRedactionRequired (verifiedEditionApplicability : Prop) (accessOrCopyProvided bannedPassages recipientIsMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (accessOrCopyProvided ∧ bannedPassages ∧ ¬ recipientIsMinister)

/-- S-3.4, s. 130. -/
def unredactedReportAccessAvailable
    (verifiedEditionApplicability : Prop) (qualifyingRecipient peaceOfficerReportNotFiled authorizedExpressPermission : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingRecipient ∧ (peaceOfficerReportNotFiled → authorizedExpressPermission))

/-- S-3.4, s. 131. -/
def nonpublicFireInformationDisclosureAvailable
    (verifiedEditionApplicability : Prop) (requiredInPublicInterest ministerOrCommissionerDisclosing commissionerDisclosingUnfiledPeaceOfficerReport expressMinisterialPermission : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requiredInPublicInterest ∧
    ministerOrCommissionerDisclosing ∧ (commissionerDisclosingUnfiledPeaceOfficerReport → expressMinisterialPermission))

end QuebecLaw.FireSafety.Provisions068To134
