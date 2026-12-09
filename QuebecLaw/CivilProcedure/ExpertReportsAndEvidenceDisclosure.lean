namespace QuebecLaw.CivilProcedure

def article238_reportRequirements (brief independentlyAssessableFactsAndReasoning
    methodologyStated testimonyTaken attachedAsEvidence : Prop) : Prop :=
  brief ∧ independentlyAssessableFactsAndReasoning ∧ methodologyStated ∧
    (testimonyTaken → attachedAsEvidence)

def article238_defaultNonBindingRuleApplies (partiesDeclareAcceptance : Prop) : Prop :=
  ¬ partiesDeclareAcceptance

def article239_jointOrCourtAppointedExpertReportDuty
    (operationsAndConclusionsGivenToParties copyFiledBeforeDeadline : Prop) : Prop :=
  operationsAndConclusionsGivenToParties ∧ copyFiledBeforeDeadline

def article239_partyExpertReportDuty
    (expertSubmitsToAppointingParty partyIntendsUse disclosedToOthersAndFiledWithinDeadlines : Prop) :
    Prop :=
  expertSubmitsToAppointingParty ∧ (partyIntendsUse → disclosedToOthersAndFiledWithinDeadlines)

def article240_jointExpertClarificationAndMeetingDuty (reportFiled trialNotBegun
    courtOrPartiesRequested clarificationsProvided metPartiesToDiscussOpinions : Prop) : Prop :=
  (reportFiled ∧ trialNotBegun ∧ courtOrPartiesRequested) →
    clarificationsProvided ∧ metPartiesToDiscussOpinions

def article240_conflictingExpertReportsMeetingAvailable (conflictingReportsFiled : Prop) : Prop :=
  conflictingReportsFiled

def article240_courtMayOrderMeetingAndAdditionalReport (proceedingOngoing : Prop) : Prop :=
  proceedingOngoing

def article241_reportDismissalApplicationRequirements (beforeTrial irregularity substantialError
    bias otherPartiesNotified : Prop) (daysSinceAwarenessOfGround : Nat) : Prop :=
  beforeTrial ∧ (irregularity ∨ substantialError ∨ bias) ∧ otherPartiesNotified ∧
    daysSinceAwarenessOfGround ≤ 10

inductive ExpertReportDismissalResponse where
  | correction | withdrawal

def article241_correctionOrWithdrawalOnMerits (applicationWellFounded : Prop)
    (_response : ExpertReportDismissalResponse) : Prop :=
  applicationWellFounded

def article241_furtherExpertiseAvailable (reportOrderedWithdrawn : Prop) : Prop :=
  reportOrderedWithdrawn

def article241_feeReductionOrRepaymentAvailable (applicationWellFounded : Prop) : Prop :=
  applicationWellFounded

def article242_physicalOrMentalExaminationGround
    (qualifyingPerson conditionNecessaryToDecide warrantedByNatureComplexityAndPurpose : Prop) :
    Prop :=
  qualifyingPerson ∧ conditionNecessaryToDecide ∧ warrantedByNatureComplexityAndPurpose

def article242_psychosocialExaminationGround (integrityStatusOrCapacityAtIssue necessaryToDecide
    familyMatter personConsents parentsDifferOnOwnOrChildExamination courtOrders : Prop) : Prop :=
  integrityStatusOrCapacityAtIssue ∧ necessaryToDecide ∧
    (familyMatter → personConsents ∨ (parentsDifferOnOwnOrChildExamination ∧ courtOrders))

def article243_examinationNoticeRequirements (personAndOtherPartiesLawyersNotified
    placeDateAndTimeDisclosed examiningExpertNamedToPerson personCompensatedOtherwise
    witnessIndemnitiesAndAllowancesAdvanced : Prop) (noticeDays : Nat) : Prop :=
  personAndOtherPartiesLawyersNotified ∧ placeDateAndTimeDisclosed ∧ 10 ≤ noticeDays ∧
    examiningExpertNamedToPerson ∧
    (personCompensatedOtherwise ∨ witnessIndemnitiesAndAllowancesAdvanced)

def article243_ownExpertMayAccompany (chosenByPerson atPersonsExpense : Prop) : Prop :=
  chosenByPerson ∧ atPersonsExpense

def article244_courtMayStopOrModifyExamination (applicationMade courtFindsAppropriateToProtectPerson :
    Prop) : Prop :=
  applicationMade ∧ courtFindsAppropriateToProtectPerson

def article244_anotherExaminationOrderRequirements (applicationMade necessaryToDecide
    expertAppointedByCourt placeDateTimeAndConditionsSpecified applyingPartyPays : Prop) : Prop :=
  applicationMade ∧ necessaryToDecide ∧ expertAppointedByCourt ∧
    placeDateTimeAndConditionsSpecified ∧ applyingPartyPays

def article245_healthRecordOrderGround (necessaryToDetermineQualifyingPersonsCondition
    personToBeExaminedOrDeathGaveRiseToCivilLiabilityApplication
    santeQuebecOrApplicableInstitutionHoldsRecord : Prop) : Prop :=
  necessaryToDetermineQualifyingPersonsCondition ∧
    personToBeExaminedOrDeathGaveRiseToCivilLiabilityApplication ∧
    santeQuebecOrApplicableInstitutionHoldsRecord

def article245_authorizedCopyScope (informationRelevantAsEvidence : Prop) : Prop :=
  informationRelevantAsEvidence

def article246_caseProtocolDisclosureRequirements (protocolRequired otherwiseDeterminedByCourt alreadyDisclosed
    protocolStatesProcedureAndTimeLimitConsistentWithChapter : Prop) : Prop :=
  (protocolRequired ∧ ¬ otherwiseDeterminedByCourt ∧ ¬ alreadyDisclosed) →
    protocolStatesProcedureAndTimeLimitConsistentWithChapter

def article246_informalAccessRequestGround (protocolLacksRequiredProvisionOrNotRequired
    informedOtherPartyIntendsToUseEvidence : Prop) : Prop :=
  protocolLacksRequiredProvisionOrNotRequired ∧ informedOtherPartyIntendsToUseEvidence

def article246_courtOrderGround
    (informalRequestMade notCompliedWithWithinTenDays : Prop) : Prop :=
  informalRequestMade ∧ notCompliedWithWithinTenDays

inductive SupportingExhibitPleading where
  | judicialApplication | otherPleading

def article247_exhibitListingRequirement (copiesDeliveredOnNotification
    listedInSummons listedInPleadingOrAttachedNotice : Prop) : SupportingExhibitPleading → Prop
  | .judicialApplication => copiesDeliveredOnNotification ∨ listedInSummons
  | .otherPleading => copiesDeliveredOnNotification ∨ listedInPleadingOrAttachedNotice

def article248_trialDisclosureBySettingDownDeclaration
    (evidenceInPartysPossessionAndIntendedForTrial exhibitSupportingPleading protocolProvidesOtherwise
      disclosedNoLaterThanDeclaration : Prop) : Prop :=
  (evidenceInPartysPossessionAndIntendedForTrial ∧ ¬ exhibitSupportingPleading ∧
    ¬ protocolProvidesOtherwise) → disclosedNoLaterThanDeclaration

/-- The period measured from the applicable setting-down order or fixing of the trial date. -/
def article248_alternativeDisclosurePeriod (courtOrderedPeriod : Option Nat) : Nat :=
  courtOrderedPeriod.getD 30

def article248_trialProductionAllowed (disclosedAsRequired authorizedByCourt : Prop) : Prop :=
  disclosedAsRequired ∨ authorizedByCourt

def article249_alternativeAccessRequired (copyRequested cannotDeliverCopyDueToNatureOrCircumstances
    alternativeAccessProvided : Prop) : Prop :=
  (copyRequested ∧ cannotDeliverCopyDueToNatureOrCircumstances) → alternativeAccessProvided

def article249_judgeMaySetTermsAndTime (partiesCannotAgree : Prop) : Prop :=
  partiesCannotAgree

/-- Number of days before trial, using the French text's strict short-scheduling threshold. -/
def article250_defaultFilingLeadDays (trialScheduledInDays : Nat) : Nat :=
  if trialScheduledInDays < 15 then 3 else 15

def article250_regularFilingSatisfied (filedForPretrialConference courtOrderedDeliverySatisfied
    courtSetOtherTime filedByDefaultLeadTime : Prop) : Prop :=
  (courtSetOtherTime → courtOrderedDeliverySatisfied) ∧
    (¬ courtSetOtherTime → filedForPretrialConference ∨ filedByDefaultLeadTime)

def article250_defaultCaseFilingSatisfied (caseProceedsOnDefendantsDefault
    filedWithRequestToSetDownForJudgment : Prop) : Prop :=
  caseProceedsOnDefendantsDefault → filedWithRequestToSetDownForJudgment

def article251_partyRealEvidenceDisclosureRequired
    (possessesRealEvidence otherPartiesRequest presentedToThem submittedToExpertOnAgreedTerms :
      Prop) : Prop :=
  (possessesRealEvidence ∧ otherPartiesRequest) →
    presentedToThem ∨ submittedToExpertOnAgreedTerms

def article251_partyRealEvidencePreservationRequired
    (possessesRealEvidence preservesRealEvidenceUntilTrialEnds
      preservesSuitableRepresentationOfStateUntilTrialEnds : Prop) : Prop :=
  possessesRealEvidence →
    preservesRealEvidenceUntilTrialEnds ∨ preservesSuitableRepresentationOfStateUntilTrialEnds

inductive ThirdPersonEvidenceMeasure where
  | disclose | presentToParties | submitToExpert | preserve

def article251_thirdPersonEvidenceDuty
    (thirdPersonHoldsRelevantDocumentOrRealEvidence courtOrdersMeasure compliedWithOrder : Prop)
    (_measure : ThirdPersonEvidenceMeasure) : Prop :=
  (thirdPersonHoldsRelevantDocumentOrRealEvidence ∧ courtOrdersMeasure) → compliedWithOrder

def article252_interlocutoryEvidenceProduction (isRealEvidence promptlyDisclosed
    availableAsSoonAsPossibleBeforeHearing authorizedByCourt : Prop) : Prop :=
  authorizedByCourt ∨ (isRealEvidence ∧ availableAsSoonAsPossibleBeforeHearing) ∨
    (¬ isRealEvidence ∧ promptlyDisclosed)

inductive PreProceedingEvidenceMeasure where
  | examineWitnessWhoMayBeAbsentDieOrBecomeIncapacitated
  | inspectThingOrPropertyWhoseStateMayAffectOutcome

def article253_prospectivePartyMayPreserveEvidence (expectsToBecomeParty reasonableApprehension
    necessaryEvidenceMayBeLostOrHardToProduce prospectiveOpponentConsents courtAuthorizes : Prop)
    (_measure : PreProceedingEvidenceMeasure) : Prop :=
  expectsToBecomeParty ∧ reasonableApprehension ∧ necessaryEvidenceMayBeLostOrHardToProduce ∧
    (prospectiveOpponentConsents ∨ courtAuthorizes)

def article253_maySeekNeighboringImmovableInspection
    (carryingOutWorkOnImmovable workMightDamageNeighboringImmovable : Prop) : Prop :=
  carryingOutWorkOnImmovable ∧ workMightDamageNeighboringImmovable

structure PreProceedingEvidenceApplicationContents where
  reasonsForApprehension : Prop
  interestedPersonsAndWitnessContactInformation : Prop
  factsAndNatureOfPotentialDispute : Prop
  factsForExaminationWhereApplicable : Prop
  descriptionAndLocationWhereApplicable : Prop
  inspectionPurposeAndInspectorContactWhereApplicable : Prop

def article254_applicationContents (contents : PreProceedingEvidenceApplicationContents) : Prop :=
  contents.reasonsForApprehension ∧ contents.interestedPersonsAndWitnessContactInformation ∧
    contents.factsAndNatureOfPotentialDispute ∧ contents.factsForExaminationWhereApplicable ∧
    contents.descriptionAndLocationWhereApplicable ∧ contents.inspectionPurposeAndInspectorContactWhereApplicable

def article254_applicationProcedure (potentialDisputeForum interlocutoryForm
    interestedPersonsAndApplicableThirdPersonNotified : Prop) (noticeDays : Nat) : Prop :=
  potentialDisputeForum ∧ interlocutoryForm ∧ interestedPersonsAndApplicableThirdPersonNotified ∧
    5 ≤ noticeDays

def article255_grantedApplicationArrangements
    (partiesAgreeOnTimeAndPlace inspectionConditionsAlreadyDeterminedOrAgreed : Prop) : Prop :=
  partiesAgreeOnTimeAndPlace ∧ inspectionConditionsAlreadyDeterminedOrAgreed

def article255_applicantBearsDiscoveryCosts : Prop := True

def article255_authorizedDepositionsAndReportsCountAsLegalCosts
    (evidenceSubsequentlyUsedInProceeding : Prop) : Prop :=
  evidenceSubsequentlyUsedInProceeding

end QuebecLaw.CivilProcedure
