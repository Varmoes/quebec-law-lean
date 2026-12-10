namespace QuebecLaw.CivilProtection.Provisions050To098

/-- S-2.4 s. 50. Coordinator threshold for warning and mobilization. -/
def coordinatorWarningAndMobilizationRequired (disasterOrImminenceRequiresResponse : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (disasterOrImminenceRequiresResponse)

/-- S-2.4 s. 51. Recipient need and protective purpose gate. -/
def emergencyInformationDisclosurePermitted (ministerOrDesignatedPerson
    disasterThreatensLifeHealthOrIntegrity informationObtainedUnderSection
    recipientNeedsItForProtection : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOrDesignatedPerson ∧
    disasterThreatensLifeHealthOrIntegrity ∧ informationObtainedUnderSection ∧
    recipientNeedsItForProtection)

/-- S-2.4 s. 52. Government authorization or exemption for cooperative response. -/
def cooperativeResponseAuthorizationAvailable (governmentAction
    authorizationOrExemptionProvidedByLaw actRequiredForRapidEfficientCooperativeResponse
    disasterOrImminence : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAction ∧ authorizationOrExemptionProvidedByLaw ∧
    actRequiredForRapidEfficientCooperativeResponse ∧ disasterOrImminence)

/-- S-2.4 s. 53. Initial national emergency declaration. -/
def nationalEmergencyDeclarationAvailable (days : Nat)
    (governmentDeclares coveredSituationOccursOrIsImminent
      governmentConsidersExtraordinaryPowersNecessaryForImmediateProtection
      verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ governmentDeclares ∧ coveredSituationOccursOrIsImminent ∧
    governmentConsidersExtraordinaryPowersNecessaryForImmediateProtection ∧ days ≤ 10

/-- S-2.4 s. 53. Renewal windows with Assembly consent branch. -/
def nationalEmergencyRenewalAvailable (days : Nat) (governmentRenews beforeExpiry
    declarationConditionsPersist assemblyConsents : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRenews ∧ beforeExpiry ∧ declarationConditionsPersist
    ∧ (days ≤ 10 ∨ (assemblyConsents ∧ days ≤ 30)))

/-- S-2.4 s. 54. Ministerial fallback, with ordinary emergency threshold and 48-hour cap. -/
def ministerialEmergencyDeclarationAvailable (hours : Nat) (ministerDeclares
    governmentUnableToMeetTimely nationalEmergencyGroundsMet : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerDeclares ∧ governmentUnableToMeetTimely ∧
    nationalEmergencyGroundsMet ∧ hours ≤ 48)

/-- S-2.4 s. 55. Shared declaration and renewal requirements. -/
def emergencyInstrumentCoreComplies (specifiedNatureTerritoryAndDuration
    specifiedRequiredPowersAndReasons publishedInGazette : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (specifiedNatureTerritoryAndDuration ∧
    specifiedRequiredPowersAndReasons ∧ publishedInGazette)

/-- S-2.4 s. 56. Disallowance takes effect on passage. -/
def assemblyDisallowanceEffective (motionPassedUnderAssemblyRules passageDateReached : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (motionPassedUnderAssemblyRules ∧ passageDateReached)

/-- S-2.4 s. 57. General actor, in-force and purpose gates for emergency powers. -/
def extraordinaryEmergencyPowerGate (stateOfEmergencyInEffect governmentOrAuthorizedMinister
    protectLifeHealthOrIntegrity prescribedPowerConditionsSatisfied : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (stateOfEmergencyInEffect ∧ governmentOrAuthorizedMinister ∧
    protectLifeHealthOrIntegrity ∧ prescribedPowerConditionsSatisfied)

/-- S-2.4 s. 58. Funding source for required extraordinary powers expenditure. -/
def emergencyPowerCostsFundedByConsolidatedRevenueFund (requiredByGovernmentOrAuthorizedMinister
    incurredInExerciseOfSubdivisionPower : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requiredByGovernmentOrAuthorizedMinister ∧
    incurredInExerciseOfSubdivisionPower)

/-- S-2.4 s. 59. Duty to lift as soon as statutory conditions cease. -/
def nationalEmergencyMustBeLifted (nationalEmergencyInEffect
    section53FirstParagraphConditionsNoLongerMet : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (nationalEmergencyInEffect ∧
    section53FirstParagraphConditionsNoLongerMet)

/-- S-2.4 s. 60. Ordinary report timing and recess branch. -/
def emergencyReportTablingTimely (assemblySitting filedWithinSixMonths
    filedWithin15DaysOfResumption : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((assemblySitting ∧ filedWithinSixMonths) ∨ (¬ assemblySitting ∧
    filedWithin15DaysOfResumption))

/-- S-2.4 s. 61. Application and limitation for covered requisition. -/
def requisitionCompensationApplicationWithinScope
    (servicesRequiredOrPropertyRequisitionedUnder57_8To10 appliesToGovernment
    beforeOneYearFromEmergencyEnd : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (servicesRequiredOrPropertyRequisitionedUnder57_8To10 ∧
    appliesToGovernment ∧ beforeOneYearFromEmergencyEnd)

/-- S-2.4 s. 62. Specific program power. -/
def specificAssistanceProgramAvailable (government establishesForCoveredEventImminenceOrProbability
    meetsParticularNeeds : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (government ∧ establishesForCoveredEventImminenceOrProbability ∧
    meetsParticularNeeds)

/-- S-2.4 s. 63. Required program terms. -/
def programTermsCoreComplete (eligibilityRecipientsAndSituationsDetermined
    paymentScalesCriteriaConditionsAndMechanicsDetermined : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (eligibilityRecipientsAndSituationsDetermined ∧
    paymentScalesCriteriaConditionsAndMechanicsDetermined)

/-- S-2.4 s. 64. Separately applies the immediate-protection and non-disaster exceptions. -/
def preventionOrLossMakesApplicantIneligible (section62ImmediateProtectionProgram
    otherNonDisasterEvent qualifyingPreventionOmittedWithoutValidReason responsibleForOwnLosses :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (¬ section62ImmediateProtectionProgram ∧
    (responsibleForOwnLosses ∨ (qualifyingPreventionOmittedWithoutValidReason ∧ ¬
    otherNonDisasterEvent)))

/-- S-2.4 s. 65. Municipal bar, authorized cure and program exceptions. -/
def municipalNoncomplianceBarsPayment (municipalAuthority failedCivilProtectionObligation
    remediedWithinMinisterialPermission section62ImmediateProtectionProgram otherNonDisasterEvent :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (municipalAuthority ∧ failedCivilProtectionObligation ∧ ¬
    remediedWithinMinisterialPermission ∧ ¬ section62ImmediateProtectionProgram ∧ ¬
    otherNonDisasterEvent)

/-- S-2.4 s. 66. Gazette and public dissemination requirements. -/
def programNoticeDutyComplies (publishedInGazette
    disseminatedToPromptlyReachConcernedPersonsByEfficientMeans : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (publishedInGazette ∧
    disseminatedToPromptlyReachConcernedPersonsByEfficientMeans)

/-- S-2.4 s. 67. Program administration delegation. -/
def programAdministrationDelegationAvailable (responsibleMinister eligibleDelegate
    mandateWithinDefinedExtentAndConditions : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (responsibleMinister ∧ eligibleDelegate ∧
    mandateWithinDefinedExtentAndConditions)

/-- S-2.4 s. 68. Specific program publication and any later specified commencement. -/
def specificProgramCommencementGate (specificProgram underSection62SecondParagraph
    publishedInGazette laterDateReachedIfSpecified : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (specificProgram ∧ underSection62SecondParagraph ∧
    publishedInGazette ∧ laterDateReachedIfSpecified)

/-- S-2.4 s. 69. Duty to help applicant understand program and, where applicable, submit
    application. -/
def programAuthorityMustAssist (applicantRequestsAssistance : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (applicantRequestsAssistance)

/-- S-2.4 s. 70. Consent-free disclosure to municipality with functional need. -/
def municipalProgramInformationDisclosurePermitted (administeringAuthority implementingProgram
    municipalRecipientNeedsInformationForFunctions : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (administeringAuthority ∧ implementingProgram ∧
    municipalRecipientNeedsInformationForFunctions)

/-- S-2.4 s. 71. Necessity, manifest benefit and minimization. -/
def publicBodyDisclosureWithoutConsentPermitted (programImplemented accessActPublicBody
    necessaryToReachOrLocate manifestlyBenefitsPerson onlyRequiredInformation : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (programImplemented ∧ accessActPublicBody ∧
    necessaryToReachOrLocate ∧ manifestlyBenefitsPerson ∧ onlyRequiredInformation)

/-- S-2.4 s. 72. Disclosure scope and civic address or lot identifier constraint. -/
def publicPaymentDisclosureCoreComplies (naturalPersonPaymentInListedCategory
    associatesRecipientName onlyPermittedPropertyIdentifier : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (naturalPersonPaymentInListedCategory ∧ ¬
    associatesRecipientName ∧ onlyPermittedPropertyIdentifier)

/-- S-2.4 s. 73. Progressive or tardy damage rule. -/
def progressiveDamageClaimTimely (damageIsProgressiveOrTardy
    firstAppearedNoMoreThanFiveYearsAfterApplicableTrigger beforeOneYearFromFirstAppearance : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (damageIsProgressiveOrTardy ∧
    firstAppearedNoMoreThanFiveYearsAfterApplicableTrigger ∧ beforeOneYearFromFirstAppearance)

/-- S-2.4 s. 74. Exceptional extension of program benefits. -/
def ministerMayGrantExceptionalBenefits (responsibleMinister exceptionalCircumstances
    otherwiseExcludedNaturalPerson : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (responsibleMinister ∧ exceptionalCircumstances ∧
    otherwiseExcludedNaturalPerson)

/-- S-2.4 s. 75. Personal right and assignment exception. -/
def programAwardCannotBeAssigned (awardOrEntitlement programProvidesAssignmentException : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (awardOrEntitlement ∧ ¬ programProvidesAssignmentException)

/-- S-2.4 s. 76. Exclusive-purpose use of financial assistance. -/
def assistanceUseComplies (programFinancialAssistance usedExclusivelyForPaidPurposes : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (programFinancialAssistance ∧ usedExclusivelyForPaidPurposes)

/-- S-2.4 s. 77. Subrogation against responsible third party limited to payment. -/
def governmentSubrogationAmountWithinLimit (claimed paid : Nat) (programRecipient
    responsibleThirdParty : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (programRecipient ∧ responsibleThirdParty ∧ claimed ≤ paid)

/-- S-2.4 s. 78. Overpayment and qualified administrative-error exception. -/
def recipientMustRepay (receivedWithoutEntitlement administrativeError reasonablyDiscoverable :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (receivedWithoutEntitlement ∧ ¬ (administrativeError ∧ ¬
    reasonablyDiscoverable))

/-- S-2.4 s. 79. Legal hypothec on debtor property for covered claims. -/
def claimSecuredByLegalHypothec (subrogationOrOverpaymentAmountDue propertyOfDebtor : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (subrogationOrOverpaymentAmountDue ∧ propertyOfDebtor)

/-- S-2.4 s. 80. Review scope, format, time and impossibility exception. -/
def programDecisionReviewApplicationGate (directlyConcerned decisionWithinListedCategories
    exceptionalDecisionUnder74 writtenWithMainGrounds withinTwoMonthsFromNotification
    provenEarlierActionImpossible : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (directlyConcerned ∧ decisionWithinListedCategories ∧ ¬
    exceptionalDecisionUnder74 ∧ writtenWithMainGrounds ∧ (withinTwoMonthsFromNotification ∨
    provenEarlierActionImpossible))

/-- S-2.4 s. 81. Funding for program costs and preparatory analysis. -/
def programCostsFundedByConsolidatedRevenueFund
    (costForProgramOrAnalysisWhetherToEstablishOrImplement : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (costForProgramOrAnalysisWhetherToEstablishOrImplement)

/-- S-2.4 s. 82. Fine ceiling for regulatory offences. -/
def regulatoryOffenceFineWithinCeiling (dollars : Nat) (governmentRegulation
    identifiesViolationAsOffence : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧ identifiesViolationAsOffence ∧ dollars ≤
    10000)

/-- S-2.4 s. 83. Deeming on compliance with covered order. -/
def superiorForceDeemed (compliedWithOrderUnder23Or57 : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (compliedWithOrderUnder23Or57)

/-- S-2.4 s. 84. Ordinary third-party civil liability attribution. -/
def ordinaryResponderDeemedSubordinate (qualifyingMobilizationServicesTrainingOrExercise
    placedUnderAuthority specialStatutoryAllocationApplies : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingMobilizationServicesTrainingOrExercise ∧
    placedUnderAuthority ∧ ¬ specialStatutoryAllocationApplies)

/-- S-2.4 s. 85. Personal exemption and fault exception. -/
def participatingResponderLiabilityExemption (personCoveredBy84 participatingInCoveredDeployment
    damageResultedFromActOrOmission grossOrIntentionalFaultCausedDamage : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (personCoveredBy84 ∧ participatingInCoveredDeployment ∧
    damageResultedFromActOrOmission ∧ ¬ grossOrIntentionalFaultCausedDamage)

/-- S-2.4 s. 86. Duty to represent or defend and exceptions. -/
def authorityDefenceDutyApplies (deemedSubordinate coveredInquiryOrProceeding authorityIsPlaintiff
    personSpecificallyConsentedInWritingToRelease : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (deemedSubordinate ∧ coveredInquiryOrProceeding ∧ ¬
    authorityIsPlaintiff ∧ ¬ personSpecificallyConsentedInWritingToRelease)

/-- S-2.4 s. 87. Immunity for minister and listed actors. -/
def goodFaithFunctionImmunity (ministerOrListedActor actOrOmissionInCoveredFunctions goodFaith :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOrListedActor ∧ actOrOmissionInCoveredFunctions ∧
    goodFaith)

/-- S-2.4 s. 88. Protection for notified emergency-related inability to work. -/
def employeeEmergencyAbsenceSanctionProhibited (employerOrAgent imposedCoveredSanction
    solelyBecauseAbsenceForCoveredRequiredOrAcceptedServices informedEmployer : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (employerOrAgent ∧ imposedCoveredSanction ∧
    solelyBecauseAbsenceForCoveredRequiredOrAcceptedServices ∧ informedEmployer)

/-- S-2.4 s. 89. First-offence fine range for listed offences. -/
def statutoryOffenceFineInRange (dollars : Nat) (naturalPerson : Bool) (listedSection89Offence :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedSection89Offence ∧ (if naturalPerson then 1000 ≤ dollars
    ∧ dollars ≤ 5000 else 3000 ≤ dollars ∧ dollars ≤ 15000))

/-- S-2.4 s. 90. Fine range for employer violation of section 88. -/
def employerSanctionOffenceFineInRange (dollars : Nat) (employerContravenedSection88 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (employerContravenedSection88 ∧ 500 ≤ dollars ∧ dollars ≤ 2500)

/-- S-2.4 s. 91. Deemed commission by aid or inducement. -/
def secondaryParticipantDeemedOffender (principalCommittedActOffence helpedByActOrOmission
    inducedByCoveredMeans : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (principalCommittedActOffence ∧ (helpedByActOrOmission ∨
    inducedByCoveredMeans))

/-- S-2.4 s. 92. Rebuttable presumption and due diligence. -/
def directorOffencePresumptionApplies (coveredDirectorOrOfficer
    coveredEntityOrRepresentativeCommittedOffence dueDiligenceEstablished : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredDirectorOrOfficer ∧
    coveredEntityOrRepresentativeCommittedOffence ∧ ¬ dueDiligenceEstablished)

/-- S-2.4 s. 93. Fine multiplier for subsequent offence. -/
def repeatOffenceFineDoubles (ordinary doubled : Nat) (subsequentOffenceUnderActOrRegulation :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (subsequentOffenceUnderActOrRegulation ∧ doubled = 2 * ordinary)

/-- S-2.4 s. 94. Prior notice and opportunity to present evidence. -/
def remedyOrderApplicationProcedureComplies (coveredNoncomplianceConviction
    partiesPresentBeforeJudge noticeAtLeastTenDaysPrior requestedTimeForEvidence
    reasonableTimeGranted : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredNoncomplianceConviction ∧ (partiesPresentBeforeJudge ∨
    noticeAtLeastTenDaysPrior) ∧ (requestedTimeForEvidence → reasonableTimeGranted))

/-- S-2.4 s. 95. Municipal prosecution authority. -/
def localMunicipalityMayProsecute (actOrRegulationOffence offenceInMunicipalTerritory : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (actOrRegulationOffence ∧ offenceInMunicipalTerritory)

/-- S-2.4 s. 96. Limited continuity of S-2.3 r. -/
def predecessorRegulationDeemedMadeUnderNewAct (s23r3Regulation forSecondParagraphOfSection7 :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (s23r3Regulation ∧ forSecondParagraphOfSection7)

/-- S-2.4 s. 97. Continuation on May 28, 2024, with same composition and operating framework. -/
def predecessorBodiesContinue (namedPredecessorBody formedOnMay28_2024 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (namedPredecessorBody ∧ formedOnMay28_2024)

/-- S-2.4 s. 98. Statutory ministerial designation. -/
def ministerResponsibleForAdministration (ministerOfPublicSecurity : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOfPublicSecurity)

end QuebecLaw.CivilProtection.Provisions050To098
