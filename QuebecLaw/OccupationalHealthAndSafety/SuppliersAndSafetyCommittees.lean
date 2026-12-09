namespace QuebecLaw.OccupationalHealthAndSafety

inductive Section63SupplyAction where
  | manufacture | supply | sell | lease | distribute | install
  deriving Repr, DecidableEq

def section63SupplyCompliant (_action : Section63SupplyAction)
    (coveredArticleOrProcess safe conformsToRegulatoryStandards : Bool) : Bool :=
  !coveredArticleOrProcess || (safe && conformsToRegulatoryStandards)

def section64PriorNoticeRequired (_action : Section63SupplyAction)
    (contaminantOrDangerousSubstance onListUnder223Paragraph3 researchPurpose
      exclusivelyResearchLaboratory orCommissionPermitsWorkplace : Bool) : Bool :=
  contaminantOrDangerousSubstance && !onListUnder223Paragraph3 &&
    !(researchPurpose && (exclusivelyResearchLaboratory || orCommissionPermitsWorkplace))

def section64NoticeCompliant (priorNoticeToCommission prescribedInformationForEachAgentOrCombination :
    Bool) : Bool :=
  priorNoticeToCommission && prescribedInformationForEachAgentOrCombination

def section65InspectorMayObtainExpertOpinion (coveredThing toDetermineWorkerHealthOrSafetyRisks :
    Bool) : Bool :=
  coveredThing && toDetermineWorkerHealthOrSafetyRisks

inductive Section65CostDebtor where
  | manufacturer | supplier | user | other
  deriving Repr, DecidableEq

def section65ClaimedExpertCostPayable (debtor : Section65CostDebtor) (claimed : Bool) : Bool :=
  claimed && debtor != .other

inductive Section66OrderSubject where
  | manufacture | supply | use | activityPotentiallyEmittingContaminant
  deriving Repr, DecidableEq

def section66CommissionMayProhibitOrRestrict (_subject : Section66OrderSubject)
    (commissionConsidersPotentialDangerToWorker : Bool) : Bool :=
  commissionConsidersPotentialDangerToWorker

def section67DangerousSubstanceLabelCompliant (labelRuleExists compliesWithLabelRule
    compositionUseRisksAndEmergencyMeasuresStatedExceptProtectedManufacturingSecrets : Bool) :
    Bool :=
  if labelRuleExists then compliesWithLabelRule
  else compositionUseRisksAndEmergencyMeasuresStatedExceptProtectedManufacturingSecrets

def section68CountedWorkers (ordinaryWorkers lentOrHiredOutWorkers : Nat) : Nat :=
  ordinaryWorkers + lentOrHiredOutWorkers

def section68EstablishmentCommitteeRequired (daysDuringYearWithAtLeastTwentyWorkers : Nat)
    (commissionRequiresForWorkerProtection : Bool) : Bool :=
  decide (21 ≤ daysDuringYearWithAtLeastTwentyWorkers) || commissionRequiresForWorkerProtection

def section68MustMaintainAfterDrop (workerCountFellBelowTwentyDuringYear
    notPastDecember31OfFollowingYear : Bool) : Bool :=
  workerCountFellBelowTwentyDuringYear && notPastDecember31OfFollowingYear

def section68_1SharedCommitteeReplacesLocalCommittees (implementsProgramUnder58_1 : Bool) :
    Bool :=
  implementsProgramUnder58_1

def section68_1AdaptedSingleCommitteeRulesApply (sharedCommitteeUnder68_1 : Bool) : Bool :=
  sharedCommitteeUnder68_1

def section68_1LocalCommitteesMustBeEstablishedWithoutDelay (programUnder58_1Ceased
    establishmentWithin68FirstParagraph : Bool) : Bool :=
  programUnder58_1Ceased && establishmentWithin68FirstParagraph

def section68_2AdditionalCommitteeAvailable (establishmentUnder68_1
    employerAndWorkersAgreeWithCertifiedAndUnrepresentedConsentAsApplicable
    commissionRequiresForDesignatedEstablishment : Bool) : Bool :=
  establishmentUnder68_1 &&
    (employerAndWorkersAgreeWithCertifiedAndUnrepresentedConsentAsApplicable ||
      commissionRequiresForDesignatedEstablishment)

def section68_2AdaptedChapterAndPreventionResponsibilitiesApply (additionalCommitteeUnder68_2 :
    Bool) : Bool :=
  additionalCommitteeUnder68_2

def section69VoluntaryCommitteeAvailableOutside68And68_1 (establishmentUnder68Or68_1 : Bool) :
    Bool :=
  !establishmentUnder68Or68_1

def section69VoluntaryCommitteeMakesOwnRulesInsteadOfChapter (committeeUnder69 : Bool) : Bool :=
  committeeUnder69

def section70WorkerRepresentativeCount (agreedByEmployerAndWorkersWithRequiredConsent :
    Option Nat) (prescribedByRegulation : Nat) : Nat :=
  agreedByEmployerAndWorkersWithRequiredConsent.getD prescribedByRegulation

def section70EmployerCountCompliant (employerRepresentatives workerRepresentatives : Nat) : Bool :=
  decide (1 ≤ employerRepresentatives ∧ employerRepresentatives ≤ workerRepresentatives)

def section71CompositionCompliant (workerRepresentatives totalMembers : Nat)
    (healthAndSafetyRepresentativeOnWorkerSide properDesignationsOnBothSides : Bool) : Bool :=
  decide (workerRepresentatives ≤ totalMembers ∧ totalMembers ≤ 2 * workerRepresentatives) &&
    healthAndSafetyRepresentativeOnWorkerSide && properDesignationsOnBothSides

inductive Section72WorkerDesignation where
  | singleCertifiedAssociationRepresentingAll
  | agreementOfMultipleCertifiedAssociationsTogetherRepresentingAll
  | designationUnderApplicableRegulation
  deriving Repr, DecidableEq

def section72DesignationRoute (certifiedAssociations : Nat)
    (allWorkersRepresented associationsAgreed : Bool) : Section72WorkerDesignation :=
  if allWorkersRepresented && certifiedAssociations == 1 then .singleCertifiedAssociationRepresentingAll
  else if allWorkersRepresented && decide (2 ≤ certifiedAssociations) && associationsAgreed then
    .agreementOfMultipleCertifiedAssociationsTogetherRepresentingAll
  else .designationUnderApplicableRegulation

def section72DesignationCompliant (requiredRoute actualRoute : Section72WorkerDesignation)
    (designatedFromEstablishmentWorkers : Bool) : Bool :=
  requiredRoute == actualRoute && designatedFromEstablishmentWorkers

def section73VotesPerSide : Nat := 1

def section74MeetingMaximumIntervalInMonths (agreedMaximum : Option Nat)
    (regulatoryMaximumIfMoreFrequent : Option Nat) : Nat :=
  agreedMaximum.getD (min 3 (regulatoryMaximumIfMoreFrequent.getD 3))

def section74OperationRulesCompliant (membersAgreedRules
    compliesWithAgreement orApplicableMinimumRegulatoryRules : Bool) : Bool :=
  if membersAgreedRules then compliesWithAgreement else orApplicableMinimumRegulatoryRules

def section74_1MeetingTimeCompliant (duringRegularWorkingHours membersAgreedOtherwise : Bool) :
    Bool :=
  duringRegularWorkingHours || membersAgreedOtherwise

def section75ExpertParticipationPermitted (invited participatesWithoutVoting : Bool) : Bool :=
  invited && participatesWithoutVoting

def section76RepresentativeDeemedAtWork (workerRepresentative participatingInCommitteeWorkOrMeeting :
    Bool) : Bool :=
  workerRepresentative && participatingInCommitteeWorkOrMeeting

def section77RepresentativeMustNotify (workerRepresentative takingTimeOffForCommitteeWorkOrMeeting :
    Bool) : Bool :=
  workerRepresentative && takingTimeOffForCommitteeWorkOrMeeting

inductive Section77NotificationRecipient where
  | immediateSupervisor | employer | employersAgent | other
  deriving Repr, DecidableEq

def section77NotificationRecipientQualifies (recipient : Section77NotificationRecipient) : Bool :=
  recipient != .other

inductive Section78CommitteeFunction where
  | determineTrainingAndInformationPrograms
  | selectSuitableRegulationCompliantPersonalProtection
  | reviewCooperateOnAndRecommendPreventionProgram
  | recommendWhetherToSeekOccupationalHealthProvider
  | identifyAndAnalyzeRisksIncludingForWorkers16OrUnderAndIdentifyContaminants
  | keepAccidentDiseaseAndNearMissRegisters
  | mandateMembersIncludingSafetyRepresentativeWithTime
  | receiveAccidentNoticesInvestigateAndRecommend
  | receiveExamineRecordAndAnswerSuggestionsAndComplaints
  | considerSafetyRepresentativesRecommendations
  | studyInspectionReports
  | studyCommissionAndOtherBodyData
  | performOtherAgreedTask
  deriving Repr, DecidableEq

def section78CommitteeFunctions : List Section78CommitteeFunction :=
  [.determineTrainingAndInformationPrograms, .selectSuitableRegulationCompliantPersonalProtection,
    .reviewCooperateOnAndRecommendPreventionProgram, .recommendWhetherToSeekOccupationalHealthProvider,
    .identifyAndAnalyzeRisksIncludingForWorkers16OrUnderAndIdentifyContaminants,
    .keepAccidentDiseaseAndNearMissRegisters, .mandateMembersIncludingSafetyRepresentativeWithTime,
    .receiveAccidentNoticesInvestigateAndRecommend, .receiveExamineRecordAndAnswerSuggestionsAndComplaints,
    .considerSafetyRepresentativesRecommendations, .studyInspectionReports, .studyCommissionAndOtherBodyData,
    .performOtherAgreedTask]

def section78MayConsultOccupationalHealthProvider (performingFunctionUnderParagraph5 : Bool) :
    Bool :=
  performingFunctionUnderParagraph5

def section78_1TrainingCompliant (withinRegulatedTime takesTrainingOfRequiredContentAndDuration :
    Bool) : Bool :=
  withinRegulatedTime && takesTrainingOfRequiredContentAndDuration

def section78_1PaidReleaseAvailable (timeNecessaryForTraining : Bool) : Bool :=
  timeNecessaryForTraining

inductive Section78_1Expense where
  | registration | travel | accommodation | other
  deriving Repr, DecidableEq

def section78_1CommissionBearsExpense (expense : Section78_1Expense)
    (regulatoryConditionsMet : Bool) : Bool :=
  expense != .other && regulatoryConditionsMet

def section79WrittenDisagreementProcessCompliant (noAgreementOn78Paragraph3Or4
    workerRepresentativesRecommendationsInWriting employerRepresentativesExplainedDisagreementInWriting :
    Bool) : Bool :=
  !noAgreementOn78Paragraph3Or4 ||
    (workerRepresentativesRecommendationsInWriting && employerRepresentativesExplainedDisagreementInWriting)

def section79EitherPartyMayRefer (disputePersists : Bool) : Bool :=
  disputePersists

def section79CommissionDecisionExecutory (decisionOnReferral : Bool) : Bool :=
  decisionOnReferral

def section80PostingCompliant (namesPostedInReasonablySufficientConspicuousAccessiblePlaces : Bool) :
    Bool :=
  namesPostedInReasonablySufficientConspicuousAccessiblePlaces

inductive Section81Measure where
  | dismissSuspendTransferOrOtherPenalty
  | discriminationOrReprisal
  deriving Repr, DecidableEq

def section81ActionProhibited (measure : Section81Measure) (becauseCommitteeMember
    workerAbusedCommitteeFunction : Bool) : Bool :=
  becauseCommitteeMember &&
    (measure == .discriminationOrReprisal || !workerAbusedCommitteeFunction)

def section82MultipleCommitteesAvailable (establishmentUnder68 agreedWithApplicableCertifiedAssociations
    agreementSetsNumberOfCommitteesAndMembers : Bool) : Bool :=
  establishmentUnder68 && agreedWithApplicableCertifiedAssociations && agreementSetsNumberOfCommitteesAndMembers

def section82EquivalentRightsAndFunctions (committeesUnder82 : Bool) : Bool :=
  committeesUnder82

inductive Section82Designation where
  | bySingleCertifiedAssociation
  | accordingToAgreementAmongMultipleCertifiedAssociations
  deriving Repr, DecidableEq

def section82WorkerDesignationCompliant (_designation : Section82Designation)
    (applicableAssociationOrAgreementRouteFollowed : Bool) : Bool :=
  applicableAssociationOrAgreementRouteFollowed

def section83WholeEstablishmentCommitteeCompliant (workerRepresentativesDesignatedByRepresentativesFromEachCommittee
    performsFunctionsEntrustedByOtherCommittees : Bool) : Bool :=
  workerRepresentativesDesignatedByRepresentativesFromEachCommittee &&
    performsFunctionsEntrustedByOtherCommittees

def section83PreventionProgramCompliant (takesEachCommitteeUnder82ResponsibilitiesIntoAccount :
    Bool) : Bool :=
  takesEachCommitteeUnder82ResponsibilitiesIntoAccount

end QuebecLaw.OccupationalHealthAndSafety
