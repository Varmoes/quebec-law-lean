namespace QuebecLaw.OccupationalHealthAndSafety

def section87_designationDuty (establishmentHasCommittee
    atLeastOneRepresentativeDesignatedFromEstablishmentsWorkers : Prop) : Prop :=
  establishmentHasCommittee → atLeastOneRepresentativeDesignatedFromEstablishmentsWorkers

def section87_exOfficioCommitteeMembership (healthAndSafetyRepresentative : Prop) : Prop :=
  healthAndSafetyRepresentative

def section87_1_multiEstablishmentDesignationDuty (committeeEstablishedUnder68_1
    atLeastOneRepresentativeDesignatedForCoveredEstablishments : Prop) : Prop :=
  committeeEstablishedUnder68_1 → atLeastOneRepresentativeDesignatedForCoveredEstablishments

def section87_1_designationAgreementRequirements
    (agreedWithEmployerAndWorkersOfEachEstablishment
      certifiedAssociationsAndUnrepresentedWorkersConsentUnderChosenProcedure : Prop) : Prop :=
  agreedWithEmployerAndWorkersOfEachEstablishment ∧
    certifiedAssociationsAndUnrepresentedWorkersConsentUnderChosenProcedure

def section87_1_fallbackDesignationDuty (noAgreement chosenByWorkerCommitteeMembers
    selectedFromAmongThoseMembers : Prop) : Prop :=
  noAgreement → chosenByWorkerCommitteeMembers ∧ selectedFromAmongThoseMembers

def section87_1_commissionMayRequireRepresentativeInEstablishment
    (commissionConsidersDesirableForWorkerHealthSafetyOrIntegrity : Prop) : Prop :=
  commissionConsidersDesirableForWorkerHealthSafetyOrIntegrity

def section87_1_adaptedRulesApply (representativeDesignatedUnder87_1 : Prop) : Prop :=
  representativeDesignatedUnder87_1

def section87_1_preventionProgramCessationDuty (employerCeasesSection58_1Program
    representativeDesignatedWithoutDelayInEachEstablishmentUnder87And88 : Prop) : Prop :=
  employerCeasesSection58_1Program → representativeDesignatedWithoutDelayInEachEstablishmentUnder87And88

def section88_designationRequired (workersIncludingLentOrHiredOut : Nat)
    (establishmentIn58_1Program regulatoryCasesAndConditionsMet : Prop) : Prop :=
  workersIncludingLentOrHiredOut < 20 ∧ ¬ establishmentIn58_1Program ∧ regulatoryCasesAndConditionsMet

def section88_1_commissionMayRequireRepresentative
    (noCommittee commissionConsidersDesirableForWorkerHealthSafetyOrIntegrity : Prop) : Prop :=
  noCommittee ∧ commissionConsidersDesirableForWorkerHealthSafetyOrIntegrity

def section88_1_chapterApplies (representativeRequiredUnder88_1 : Prop) : Prop :=
  representativeRequiredUnder88_1

def section89_usesSection72DesignationProcedure
    (designationUnder87_88Or88_1 followsSection72Procedure : Prop) : Prop :=
  designationUnder87_88Or88_1 → followsSection72Procedure

inductive SafetyRepresentativeFunction where
  | inspectWorkplaces | accidentNoticesAndInvestigations | identifyDangersIncludingYoungWorkers
  | makeRecommendations | assistWorkersWithRights | accompanyInspector
  | refusalIntervention | complainToCommission | cooperateWithPreventionAndIdentifyRisks

def section90_isRepresentativeFunction (_function : SafetyRepresentativeFunction) : Prop := True

inductive SafetyRepresentativeRecommendationSubject where
  | psychosocialWorkRisks | tasksUnsuitableForWorkersSixteenOrUnder | otherAppropriateRecommendation

def section90_mayRecommend (_subject : SafetyRepresentativeRecommendationSubject) : Prop := True

def section90_recommendationsAddressedToProperRecipients (committeeExists sentToCommittee
    sentToWorkersOrAssociationAndEmployer : Prop) : Prop :=
  (committeeExists → sentToCommittee) ∧ (¬ committeeExists → sentToWorkersOrAssociationAndEmployer)

def section90_preventionParticipation (writtenRecommendationsToEmployer
    riskIdentificationAndAnalysisParticipation contaminantAndDangerousSubstanceIdentification : Prop) :
    Prop :=
  writtenRecommendationsToEmployer ∧ riskIdentificationAndAnalysisParticipation ∧
    contaminantAndDangerousSubstanceIdentification

def section90_committeeDisclosureDuty (committeeExists investigationResultsCommunicatedWhereApplicable
    riskIdentificationAndAnalysisResultsCommunicatedWhereApplicable : Prop) : Prop :=
  committeeExists → investigationResultsCommunicatedWhereApplicable ∧
    riskIdentificationAndAnalysisResultsCommunicatedWhereApplicable

def section91_representativeTrainingRequirements (participatedWithinRegulatedTime
    contentAndDurationMeetRegulation : Prop) : Prop :=
  participatedWithinRegulatedTime ∧ contentAndDurationMeetRegulation

def section91_trainingLeaveAndExpenses (timeOffNeeded trainingLeaveWithoutLossOfPay
    commissionBearsRegulatedRegistrationTravelAndAccommodationCosts : Prop) : Prop :=
  (timeOffNeeded → trainingLeaveWithoutLossOfPay) ∧
    commissionBearsRegulatedRegistrationTravelAndAccommodationCosts

def section92_necessaryTimeOffForFunction : SafetyRepresentativeFunction → Prop
  | .accidentNoticesAndInvestigations | .accompanyInspector | .refusalIntervention => True
  | _ => False

def section92_otherFunctionsTimeAgreed
    (designationUnder88Or88_1 agreedByRepresentativeAndEmployer agreedByCommitteeMembers : Prop) :
    Prop :=
  (designationUnder88Or88_1 ∧ agreedByRepresentativeAndEmployer) ∨
    (¬ designationUnder88Or88_1 ∧ agreedByCommitteeMembers)

def section92_regulatedMinimumTimeApplies (noAgreement regulatoryCaseAndConditionsMet : Prop) : Prop :=
  noAgreement ∧ regulatoryCaseAndConditionsMet

def section92_regulatoryWorkerCount (headcountIncludingLentOrHiredWorkers
    studentsOnQualifyingPlacementWithOtherEmployer : Nat) (educationalInstitution : Bool) : Nat :=
  if educationalInstitution then headcountIncludingLentOrHiredWorkers -
    studentsOnQualifyingPlacementWithOtherEmployer
  else headcountIncludingLentOrHiredWorkers

def section93_noticeRequired (takesTimeOffToExerciseFunctions
    supervisorEmployerOrAgentNotified : Prop) : Prop :=
  takesTimeOffToExerciseFunctions → supervisorEmployerOrAgentNotified

def section94_employerDuties (cooperates providesReasonablyNeededEquipment permitsFunctions : Prop) :
    Prop :=
  cooperates ∧ providesReasonablyNeededEquipment ∧ permitsFunctions

def section96_representativeDeemedAtWork (exercisingFunctions : Prop) : Prop :=
  exercisingFunctions

inductive RepresentativeAdverseMeasure where
  | dismissal | suspension | transfer | discrimination | reprisal | otherPenalty

def section97_abuseException (abusedFunctions : Prop) : RepresentativeAdverseMeasure → Prop
  | .dismissal | .suspension | .transfer | .otherPenalty => abusedFunctions
  | .discrimination | .reprisal => False

def section97_adverseMeasureProhibited (groundIsPerformanceOfRepresentativeFunctions
    abusedFunctions : Prop) (measure : RepresentativeAdverseMeasure) : Prop :=
  groundIsPerformanceOfRepresentativeFunctions ∧ ¬ section97_abuseException abusedFunctions measure

def section97_1_liaisonAppointmentDuty (representativeDesignationNotRequired
    associationsAndUnrepresentedWorkersDesignateUnderJointlyDeterminedProcedure : Prop) : Prop :=
  representativeDesignationNotRequired →
    associationsAndUnrepresentedWorkersDesignateUnderJointlyDeterminedProcedure

inductive SafetyLiaisonFunction where
  | cooperateWithEmployerToFacilitateWorkerCommunication | complainToCommission

def section97_2_isLiaisonFunction (_function : SafetyLiaisonFunction) : Prop := True

def section97_3_preventionCooperation (writtenRecommendationsPresentedToEmployer : Prop) : Prop :=
  writtenRecommendationsPresentedToEmployer

inductive SafetyLiaisonRecommendationSubject where
  | identifyWorkplaceRisks | identifyRisksAffectingWorkersSixteenOrUnder | tasksUnsuitableForYoungWorkers

def section97_3_mayRecommendInWriting (_subject : SafetyLiaisonRecommendationSubject) : Prop :=
  True

def section97_3_employerReplyRequirement (employerReplied : Prop) (daysAfterRecommendation : Nat) :
    Prop :=
  employerReplied ∧ daysAfterRecommendation ≤ 30

def section97_3_liaisonMayComplainAfterNoFollowUp
    (thirtyDayPeriodExpired employerFollowedUp : Prop) : Prop :=
  thirtyDayPeriodExpired ∧ ¬ employerFollowedUp

inductive AdaptedLiaisonRule where
  | notice93 | employerCooperation94 | deemedAtWork96 | protection97

def section97_4_ruleAppliesWithAdaptations (_rule : AdaptedLiaisonRule) : Prop := True

def section97_4_necessaryTimeOffAllowed (neededToExerciseLiaisonFunctions : Prop) : Prop :=
  neededToExerciseLiaisonFunctions

def section97_5_liaisonTrainingRequirements
    (participatedInYearAfterDesignation contentAndDurationSetByCommission : Prop) : Prop :=
  participatedInYearAfterDesignation ∧ contentAndDurationSetByCommission

def section97_5_liaisonTrainingLeaveAndExpenses (timeOffNeeded trainingLeaveWithoutLossOfPay
    commissionBearsRegulatedRegistrationTravelAndAccommodationCosts : Prop) : Prop :=
  (timeOffNeeded → trainingLeaveWithoutLossOfPay) ∧
    commissionBearsRegulatedRegistrationTravelAndAccommodationCosts

end QuebecLaw.OccupationalHealthAndSafety
