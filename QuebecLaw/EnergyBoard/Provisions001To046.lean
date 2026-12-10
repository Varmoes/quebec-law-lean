namespace QuebecLaw.EnergyBoard.Provisions001To046

/-- Eligibility depends on the verified version of each provision, not its archive date. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. Energy activity scope and separately specified matters. -/
def actAppliesToEnergyMatter (applicableEdition electricityOrGasSupply
    electricityTransmissionOrDistribution gasPipelineDistribution otherSpecificallyCoveredMatter :
    Prop) : Prop :=
  applicableEdition ∧ (electricityOrGasSupply ∨ electricityTransmissionOrDistribution ∨
    gasPipelineDistribution ∨ otherSpecificallyCoveredMatter)

/-- Section 2. Carrier/distributor definition limb for Hydro-Québec. -/
def hydroQuebecCarrierOrDistributor (applicableEdition isHydroQuebec
    carryingOnTransmissionOrDistribution : Prop) : Prop :=
  applicableEdition ∧ (isHydroQuebec ∧ carryingOnTransmissionOrDistribution)

/-- Section 2.1. Limited deeming for municipal systems and named cooperative. -/
def municipalOrCooperativeDeemedDistributor (applicableEdition
    coveredMunicipalSystemOrNamedCooperative forEnumeratedProvision : Prop) : Prop :=
  applicableEdition ∧ (coveredMunicipalSystemOrNamedCooperative ∧ forEnumeratedProvision)

/-- Section 2.2. Limited deeming for qualifying persons or partnerships supplying Québec petroleum market. -/
def petroleumActorDeemedDistributor (applicableEdition productsIntendedForQuebecMarkets
    qualifyingRefiningTradingOrEntryActivity forEnumeratedProvision : Prop) : Prop :=
  applicableEdition ∧ (productsIntendedForQuebecMarkets ∧ qualifyingRefiningTradingOrEntryActivity ∧
    forEnumeratedProvision)

/-- Section 3. Act binds Government, departments and State mandatary bodies. -/
def stateEntityBound (applicableEdition government department stateMandataryBody : Prop) : Prop :=
  applicableEdition ∧ (government ∨ department ∨ stateMandataryBody)

/-- Section 4. Statutory board establishment. -/
def regieEstablished (applicableEdition : Prop) : Prop := applicableEdition

/-- Section 5. Monitoring, consumer information and balance of interests. -/
def missionCriteriaAddressed (applicableEdition energySectorMonitoring consumerInformation
    balancedInterests : Prop) : Prop :=
  applicableEdition ∧ (energySectorMonitoring ∧ consumerInformation ∧ balancedInterests)

/-- Section 6. Head office determination and Gazette notice. -/
def headOfficeComplies (applicableEdition locatedWhereGovernmentDetermines addressPublishedInGazette
    : Prop) : Prop :=
  applicableEdition ∧ (locatedWhereGovernmentDetermines ∧ addressPublishedInGazette)

/-- Section 7. Ordinary composition, appointment and full-time service. -/
def compositionComplies (applicableEdition betweenTenAndTwelve governmentAppointed
    includesChairAndViceChair ordinaryCommissionersFullTime : Prop) : Prop :=
  applicableEdition ∧ (betweenTenAndTwelve ∧ governmentAppointed ∧ includesChairAndViceChair ∧
    ordinaryCommissionersFullTime)

/-- Section 8. Regulation for recruitment, selection or renewal. -/
def recruitmentProcedureRegulationWithinScope (applicableEdition governmentRegulation
    recruitmentSelectionOrRenewal : Prop) : Prop :=
  applicableEdition ∧ (governmentRegulation ∧ recruitmentSelectionOrRenewal)

/-- Section 9. Conflict prohibition with narrow succession or gift exception. -/
def commissionerConflictProhibited (applicableEdition potentiallyConflictingEnterpriseInterest
    devolvesBySuccessionOrGift promptlyRenouncedOrDisposed : Prop) : Prop :=
  applicableEdition ∧ (potentiallyConflictingEnterpriseInterest ∧ ¬ (devolvesBySuccessionOrGift ∧
    promptlyRenouncedOrDisposed))

/-- Section 10. Ordinary shortened-term grounds and instrument. -/
def shorterOrdinaryTermAuthorized (applicableEdition shortFixedTermInAppointment candidateRequests
    seriousReasons specialCircumstancesInAppointment : Prop) : Prop :=
  applicableEdition ∧ (shortFixedTermInAppointment ∧ (candidateRequests ∨ seriousReasons ∨
    specialCircumstancesInAppointment))

/-- Section 11. Authorized continuation after expiry and resulting temporary status. -/
def expiredCommissionerMayContinue (applicableEdition chairAuthorized
    continuedExaminationOfApplication : Prop) : Prop :=
  applicableEdition ∧ (chairAuthorized ∧ continuedExaminationOfApplication)

/-- Section 12. Government sets remuneration, benefits and other conditions of office. -/
def governmentSetsCommissionerConditions (applicableEdition remuneration benefits
    otherOfficeConditions : Prop) : Prop :=
  applicableEdition ∧ (remuneration ∧ benefits ∧ otherOfficeConditions)

/-- Section 13. Appointments and conditions under bylaws, government terms and collective agreement. -/
def regieStaffingComplies (applicableEdition appointedUnderBylawStaffingPlan
    termsDeterminedByBylawUnderGovernmentAndCollectiveConditions : Prop) : Prop :=
  applicableEdition ∧ (appointedUnderBylawStaffingPlan ∧
    termsDeterminedByBylawUnderGovernmentAndCollectiveConditions)

/-- Section 14. Commissioner must follow chair on work coordination and assignments. -/
def chairWorkDirectionsBindCommissioner (applicableEdition
    chairDirectionToCommissionerAboutWorkCoordinationOrAssignment : Prop) : Prop :=
  applicableEdition ∧ (chairDirectionToCommissionerAboutWorkCoordinationOrAssignment)

/-- Section 15. Acting authority during absence or inability. -/
def actingChairPowersApply (applicableEdition chairAbsentOrUnable
    viceChairOrGovernmentDesignatedCommissioner : Prop) : Prop :=
  applicableEdition ∧ (chairAbsentOrUnable ∧ viceChairOrGovernmentDesignatedCommissioner)

/-- Section 16. Ordinary one- or three-member panels and mandatory three-member proceedings. -/
def panelSizeComplies (applicableEdition chairDesignated coveredMandatoryThree oneOrThree three :
    Prop) : Prop :=
  applicableEdition ∧ (chairDesignated ∧ oneOrThree ∧ (coveredMandatoryThree → three))

/-- Section 18. Reasons, record, certified copies and separately modeled default 60-day deadline. -/
def decisionFormAndNoticeComply (applicableEdition reasoned placedInRecords
    certifiedCopiesPromptlySentToParticipantsAndMinister : Prop) : Prop :=
  applicableEdition ∧ (reasoned ∧ placedInRecords ∧
    certifiedCopiesPromptlySentToParticipantsAndMinister)

/-- Section 18.1. Chair sets and publishes processing objectives. -/
def managementObjectivesComply (applicableEdition chairDeterminesPromptnessAndEfficiencyObjectives
    specifiesProcessingTimeObjectives publishedOnRegieWebsite : Prop) : Prop :=
  applicableEdition ∧ (chairDeterminesPromptnessAndEfficiencyObjectives ∧
    specifiesProcessingTimeObjectives ∧ publishedOnRegieWebsite)

/-- Section 19. Authenticity of authorized signed documents and certified copies. -/
def documentAuthentic (applicableEdition originalSignedOrCopyCertifiedByChairOrDesignee : Prop) :
    Prop :=
  applicableEdition ∧ (originalSignedOrCopyCertifiedByChairOrDesignee)

/-- Section 20. Approved management rules effective upon publication or named later date. -/
def internalManagementRulesInForce (applicableEdition governmentApproved publishedInGazette
    effectiveDateReached : Prop) : Prop :=
  applicableEdition ∧ (governmentApproved ∧ publishedInGazette ∧ effectiveDateReached)

/-- Section 21. Assigned duties and records custody. -/
def secretaryDutiesComply (applicableEdition carriesOutChairAssignments recordCustody : Prop) : Prop
    :=
  applicableEdition ∧ (carriesOutChairAssignments ∧ recordCustody)

/-- Section 22. Bar on proceedings for good-faith official acts in exercise of functions. -/
def officialActProceedingsBar (applicableEdition coveredRegieOfficerBodyOrStaff
    officialActDoneInGoodFaith performedInExerciseOfFunctions : Prop) : Prop :=
  applicableEdition ∧ (coveredRegieOfficerBodyOrStaff ∧ officialActDoneInGoodFaith ∧
    performedInExerciseOfFunctions)

/-- Section 23. March 31 fiscal year-end. -/
def fiscalYearEndComplies (applicableEdition endsMarch31 : Prop) : Prop :=
  applicableEdition ∧ (endsMarch31)

/-- Section 24. June 30 submission and mandatory annual contents, with separate tabling clock. -/
def annualOperationsReportComplies (applicableEdition sentToMinisterByJune30
    coversPreviousYearAndMandatoryContents includesRequestedAdditionalInformation : Prop) : Prop :=
  applicableEdition ∧ (sentToMinisterByJune30 ∧ coversPreviousYearAndMandatoryContents ∧
    includesRequestedAdditionalInformation)

/-- Section 25. Mandatory hearing triggers for rates, specified applications, section 59 and Minister. -/
def publicHearingRequired (applicableEdition coveredRateProceedingOrApplication
    section59CostOrAmountDetermination ministerRequiresForEnergyMatter : Prop) : Prop :=
  applicableEdition ∧ (coveredRateProceedingOrApplication ∨ section59CostOrAmountDetermination ∨
    ministerRequiresForEnergyMatter)

/-- Section 26. Written pre-hearing instructions and applicable consultation information. -/
def preHearingInstructionsComply (applicableEdition written beforeHearing
    givesDocumentDeadlineAndHearingPlaceAndDate consultationSessionInformationIfApplicable : Prop) :
    Prop :=
  applicableEdition ∧ (written ∧ beforeHearing ∧ givesDocumentDeadlineAndHearingPlaceAndDate ∧
    consultationSessionInformationIfApplicable)

/-- Section 27. Discretionary pre-hearing conference. -/
def preHearingConferenceMayBeCalled (applicableEdition chairOrDesignatedCommissioner considersUseful
    circumstancesAllow : Prop) : Prop :=
  applicableEdition ∧ (chairOrDesignatedCommissioner ∧ considersUseful ∧ circumstancesAllow)

/-- Section 28. Statutory conference purposes. -/
def preHearingConferencePurpose (applicableEdition definesIssuesOrPositions
    exchangesInformationOrPlansHearing considersProofOrSimplification : Prop) : Prop :=
  applicableEdition ∧ (definesIssuesOrPositions ∨ exchangesInformationOrPlansHearing ∨
    considersProofOrSimplification)

/-- Section 29. Effect of recorded agreements and decisions, subject to injustice exception. -/
def conferenceMinutesGovernHearing (applicableEdition recordedAgreementOrDecision relevantToHearing
    derogationAllowedToPreventInjustice : Prop) : Prop :=
  applicableEdition ∧ (recordedAgreementOrDecision ∧ relevantToHearing ∧ ¬
    derogationAllowedToPreventInjustice)

/-- Section 30. Restriction on disclosure, publication or release for protected interests. -/
def informationRestrictionAvailable (applicableEdition specifiedInformationOrDocuments
    confidentialityRequires publicInterestRequires : Prop) : Prop :=
  applicableEdition ∧ (specifiedInformationOrDocuments ∧ (confidentialityRequires ∨
    publicInterestRequires))

/-- Section 31. Core statutory categories of exclusive jurisdiction. -/
def exclusiveJurisdictionApplies (applicableEdition coveredRatesOrService
    distributionOrRateMonitoring complaintOrRequiredApplication : Prop) : Prop :=
  applicableEdition ∧ (coveredRatesOrService ∨ distributionOrRateMonitoring ∨
    complaintOrRequiredApplication)

/-- Section 32. Initiation and listed powers, with general rate principles separately modeled. -/
def generalRegulatoryDeterminationAvailable (applicableEdition
    boardInitiatesOrInterestedPersonApplies listedDeterminationSubject : Prop) : Prop :=
  applicableEdition ∧ (boardInitiatesOrInterestedPersonApplies ∧ listedDeterminationSubject)

/-- Section 32.1. Agreement with qualifying governmental or international body. -/
def intergovernmentalAgreementAvailable (applicableEdition
    permissibleGovernmentOrInternationalCounterparty accordanceWithLaw : Prop) : Prop :=
  applicableEdition ∧ (permissibleGovernmentOrInternationalCounterparty ∧ accordanceWithLaw)

/-- Section 33. Pre-decision agricultural commission advice. -/
def agriculturalCommissionAdviceRequired (applicableEdition decisionMayModifyImmovableUse
    inDesignatedReservedOrAgriculturalZone : Prop) : Prop :=
  applicableEdition ∧ (decisionMayModifyImmovableUse ∧ inDesignatedReservedOrAgriculturalZone)

/-- Section 34. Protective order or decision to safeguard rights. -/
def protectiveOrderAvailable (applicableEdition
    regieConsidersAppropriateToSafeguardConcernedPersonsRights : Prop) : Prop :=
  applicableEdition ∧ (regieConsidersAppropriateToSafeguardConcernedPersonsRights)

/-- Section 34.1. Necessary information/document production order. -/
def productionOrderAvailable (applicableEdition informationOrDocumentNecessaryForRegieFunctions :
    Prop) : Prop :=
  applicableEdition ∧ (informationOrDocumentNecessaryForRegieFunctions)

/-- Section 35. Inquiry necessity and statutory authority. -/
def inquiryAvailable (applicableEdition necessaryForRegieFunctions : Prop) : Prop :=
  applicableEdition ∧ (necessaryForRegieFunctions)

/-- Section 35.1. Intervention route and usefulness test. -/
def interventionMustBeGranted (applicableEdition interestedApplicant
    publicHearingOrOtherApplicationAllowed usefulToProceedingsInPublicInterest : Prop) : Prop :=
  applicableEdition ∧ (interestedApplicant ∧ publicHearingOrOtherApplicationAllowed ∧
    usefulToProceedingsInPublicInterest)

/-- Section 36. Order for eligible participant expenses on usefulness and equitable distribution. -/
def participantExpenseOrderAvailable (applicableEdition eligibleCarrierDistributorOrStorageHolder
    participationDeemedUseful equitableDistribution : Prop) : Prop :=
  applicableEdition ∧ (eligibleCarrierDistributorOrStorageHolder ∧ participationDeemedUseful ∧
    equitableDistribution)

/-- Section 37. Three revision grounds, observations and original-panel bar on defect route. -/
def revisionOrRevocationAvailable (applicableEdition materialNewFact
    sufficientCausePreventedObservations decisionRevisitedOnInvalidatingSubstantiveOrProceduralDefect
    opportunityToPresentObservations originalCommissioners : Prop) : Prop :=
  applicableEdition ∧ ((materialNewFact ∨ sufficientCausePreventedObservations ∨
    decisionRevisitedOnInvalidatingSubstantiveOrProceduralDefect) ∧
    opportunityToPresentObservations ∧
    (decisionRevisitedOnInvalidatingSubstantiveOrProceduralDefect → ¬ originalCommissioners))

/-- Section 38. Rectification for a clerical error. -/
def clericalCorrectionAvailable (applicableEdition writingCalculationOrOtherClericalError : Prop) :
    Prop :=
  applicableEdition ∧ (writingCalculationOrOtherClericalError)

/-- Section 39. Certified decision/order deposited in proper district for judgment effect. -/
def decisionDepositComplies (applicableEdition regieOrInterestedPerson certifiedDecisionOrOrder
    properSuperiorCourtDistrict : Prop) : Prop :=
  applicableEdition ∧ (regieOrInterestedPerson ∧ certifiedDecisionOrOrder ∧
    properSuperiorCourtDistrict)

/-- Section 40. No appeal from Régie decisions. -/
def noStatutoryAppeal (applicableEdition regieDecision : Prop) : Prop :=
  applicableEdition ∧ (regieDecision)


/-- Sections 7 and 10. Ordinary composition and statutory appointment periods. -/
def ordinaryCommissionerCountComplies (commissioners : Nat) : Prop :=
  10 ≤ commissioners ∧ commissioners ≤ 12

def ordinaryCommissionerTermYears : Nat := 5

def fixedSupernumeraryTermWithinCap (years : Nat) : Prop := years ≤ 2

inductive ReplacementDisposition where
  | substituteAndContinue | remainingCommissionersMayDecide | recommenceWithThree
  | recommenceWithOne
  deriving DecidableEq

/-- Section 16. This classification applies after a designated commissioner dies or cannot act. -/
def replacementDisposition (originalThree endOfSubmissionsReached unanimousRemaining
    participantsAgreeToContinue : Bool) : ReplacementDisposition :=
  if originalThree then
    if endOfSubmissionsReached then
      if unanimousRemaining then .remainingCommissionersMayDecide else .recommenceWithThree
    else .substituteAndContinue
  else
    if !endOfSubmissionsReached && participantsAgreeToContinue then .substituteAndContinue
    else .recommenceWithOne

/-- Section 18. A valid extension is supplied after assessing the chair's statutory power. -/
def decisionTimely (applicableEdition validExtensionCoversElapsedDays : Prop)
    (elapsedDaysAfterObservationsAndArgument : Nat) : Prop :=
  applicableEdition ∧ (elapsedDaysAfterObservationsAndArgument ≤ 60 ∨
    validExtensionCoversElapsedDays)

/-- The archived English clause gives the historical commencement date for publication. -/
def section59DecisionPublicationRequired (applicableEdition decisionUnderSection59 : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  applicableEdition ∧ decisionUnderSection59 ∧ 19980211 ≤ dateYYYYMMDD

/-- Section 24. Elapsed days measured from receipt while sitting or otherwise from resumption. -/
def reportTablingTimely (daysAfterApplicableEvent : Nat) : Prop :=
  daysAfterApplicableEvent ≤ 30

/-- Section 32(3). The archived English text annotates the commencement date. -/
def generalRatePrinciplesPowerApplies (applicableEdition boardInitiatesOrInterestedPersonApplies :
    Prop) (dateYYYYMMDD : Nat) : Prop :=
  applicableEdition ∧ boardInitiatesOrInterestedPersonApplies ∧ 19980318 ≤ dateYYYYMMDD

end QuebecLaw.EnergyBoard.Provisions001To046
