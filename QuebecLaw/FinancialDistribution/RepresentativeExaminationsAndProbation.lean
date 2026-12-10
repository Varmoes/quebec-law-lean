namespace QuebecLaw.FinancialDistribution.RepresentativeExaminationsAndProbation

inductive ExamSector where
  | damageOrClaims | insuranceOfPersons | mortgage

def supplementalExamAvailable (sector : ExamSector) (attemptNumber : Nat)
    (initialFailed qualificationsStillValid withinTwoYearsOfFailure
    completedRecognizedThirdAttemptCourse : Prop) : Prop :=
  initialFailed ∧ 1 ≤ attemptNumber ∧ attemptNumber ≤ 3 ∧
    match sector with
    | .damageOrClaims => withinTwoYearsOfFailure ∧ (attemptNumber = 3 → completedRecognizedThirdAttemptCourse)
    | _ => qualificationsStillValid

def yearsAfterThirdFailureBeforeInitialRegistration : ExamSector → Nat
  | .damageOrClaims => 2
  | _ => 1

def mortgageInitialReapplicationCompliant (oneYearSinceThirdFailure
    minimumQualificationsCompletedAgain : Prop) : Prop :=
  oneYearSinceThirdFailure ∧ minimumQualificationsCompletedAgain

def instructionsFailureApplies (didNotFollowInstructions authorityCancelledFailure : Prop) :
    Prop := didNotFollowInstructions ∧ ¬ authorityCancelledFailure

def failureCancellationAvailable (exceptionalCircumstancesWarrant : Prop) : Prop :=
  exceptionalCircumstancesWarrant

def examinationReviewRequestTimely (daysAfterResultsCommunicated : Nat)
    (exceptionalCircumstancesPreventedTimelyActing : Prop) : Prop :=
  daysAfterResultsCommunicated ≤ 30 ∨ exceptionalCircumstancesPreventedTimelyActing

def probationEligible (passedAllExams examsStillValid exceptionalCircumstances
    noSection219Or220Disqualification foreignNational holdsQualifyingWorkPermit feesPaid :
    Prop) : Prop :=
  passedAllExams ∧ (examsStillValid ∨ exceptionalCircumstances) ∧
    noSection219Or220Disqualification ∧ (foreignNational → holdsQualifyingWorkPermit) ∧ feesPaid

def repeatProbationEligible (writtenCorrectiveMeansSubmitted signedByCandidateAndSupervisor
    differentSupervisor : Prop) (failedPeriods : Nat) : Prop :=
  writtenCorrectiveMeansSubmitted ∧ signedByCandidateAndSupervisor ∧
    (2 ≤ failedPeriods → differentSupervisor)

def publicTraineeIdentificationRequired (undertakingProbation : Prop) : Prop :=
  undertakingProbation

def probationCertificateRequired (sections29AndApplicable29_1Satisfied : Prop) : Prop :=
  sections29AndApplicable29_1Satisfied

def probationCertificateContentsCompliant (candidateIdentification validityPeriod : Prop) :
    Prop := candidateIdentification ∧ validityPeriod

inductive TraineeSector where
  | insuranceOfPersons | personalDamage | commercialDamage | claimsAdjustment | mortgage

structure TraineeActivities where
  assessedNeeds : Prop
  supervisorReceivesProposalBeforeClient : Prop
  proposedAndSoldSuitableProducts : Prop
  gatheredClaimInformationAndProposedComponents : Prop
  presentedApprovedComponentsAndAssistedNegotiation : Prop
  clientReceivesSuitableLoanOrRecommendation : Prop
  forwardedOnlyApprovedLoanApplication : Prop

def traineeActivitiesCompliant (sector : TraineeSector) (supervisedAsRequired : Prop)
    (f : TraineeActivities) : Prop :=
  supervisedAsRequired ∧
    match sector with
    | .insuranceOfPersons | .commercialDamage =>
        f.assessedNeeds ∧ f.supervisorReceivesProposalBeforeClient ∧ f.proposedAndSoldSuitableProducts
    | .personalDamage => f.assessedNeeds ∧ f.proposedAndSoldSuitableProducts
    | .claimsAdjustment => f.gatheredClaimInformationAndProposedComponents ∧
        f.presentedApprovedComponentsAndAssistedNegotiation
    | .mortgage => f.assessedNeeds ∧ f.supervisorReceivesProposalBeforeClient ∧
        f.clientReceivesSuitableLoanOrRecommendation ∧ f.forwardedOnlyApprovedLoanApplication

def firstContactCompliant (inPerson : Bool) (fullDocumentDelivered
    nameAffiliationAndTraineeTitle givenDocumentRequested documentSentWithInitialDocuments :
    Prop) : Prop :=
  if inPerson then fullDocumentDelivered else
    nameAffiliationAndTraineeTitle ∧ (givenDocumentRequested → documentSentWithInitialDocuments)

inductive ProbationScope where
  | sector | sectorClass

def minimumCompletedWeeks : ProbationScope → Nat
  | .sector => 12
  | .sectorClass => 6

def maximumElapsedWeeks : ProbationScope → Nat
  | .sector => 14
  | .sectorClass => 7

def probationDurationCompliant (scope : ProbationScope)
    (completedWeeks elapsedWeeks minimumHoursWorkedPerWeek : Nat) : Prop :=
  completedWeeks = minimumCompletedWeeks scope ∧ completedWeeks ≤ elapsedWeeks ∧
    elapsedWeeks ≤ maximumElapsedWeeks scope ∧ 28 ≤ minimumHoursWorkedPerWeek

def traineeStatusCompliant (section56SituationExists : Prop) : Prop :=
  ¬ section56SituationExists

def changeNotificationTimely (concernsOutsideActivity : Bool) (daysAfterChange : Nat) :
    Prop :=
  daysAfterChange ≤ (if concernsOutsideActivity then 30 else 5)

def probationCertificateWithdrawn (traineeNoLongerEligibleBecauseOfChange : Prop) : Prop :=
  traineeNoLongerEligibleBecauseOfChange

def probationInterrupted (noAuthorizedSupervisor cannotContinueForListedGround :
    Prop) : Prop := noAuthorizedSupervisor ∨ cannotContinueForListedGround

def probationDiscontinued (probationCeases statutoryInterruptionGround : Prop) : Prop :=
  probationCeases ∧ ¬ statutoryInterruptionGround

def interruptionCompliant (immediatelyCeasedSection32Acts : Prop) (interruptionWeeks : Nat) :
    Prop := immediatelyCeasedSection32Acts ∧ interruptionWeeks ≤ 4

def extensionApplicationCompliant (submittedByAuthorizedApplicant documentedReason
    extendsOnlyRemainingDuration : Prop) : Prop :=
  submittedByAuthorizedApplicant ∧ documentedReason ∧ extendsOnlyRemainingDuration

def supervisorChangeWithoutAffectingDuration (sameFirmOrIndependentPartnership : Prop)
    (daysAdvanceNotice : Nat) : Prop :=
  sameFirmOrIndependentPartnership ∧ 10 ≤ daysAdvanceNotice

def oneYearProbationExemption (authorityReceivesApplicationWithinYearOfSurrenderOrNonrenewal
    sameSectorOrClass : Prop) : Prop :=
  authorityReceivesApplicationWithinYearOfSurrenderOrNonrenewal ∧ sameSectorOrClass

def threeYearProbationExemption (authorityReceivesApplicationWithinThreeYearsOfSurrenderOrNonrenewal
    representativeForAtLeastOneYearInSameSectorOrClass : Prop) : Prop :=
  authorityReceivesApplicationWithinThreeYearsOfSurrenderOrNonrenewal ∧
    representativeForAtLeastOneYearInSameSectorOrClass

def trainingProbationExemption (divisionFiveTrainingCompletedSuccessfully : Prop) : Prop :=
  divisionFiveTrainingCompletedSuccessfully

def supervisorExperienceCompliant (authorizedWhenProbationOccurs : Prop)
    (qualifyingMonthsInLast36 : Nat) : Prop :=
  authorizedWhenProbationOccurs ∧ 24 ≤ qualifyingMonthsInLast36 ∧ qualifyingMonthsInLast36 ≤ 36

def supervisorFitnessCompliant (noApplicableSanctionInPriorFiveYears
    noProfessionalRollRemovalInPriorFiveYears noImpedingCertificateRestriction : Prop) :
    Prop :=
  noApplicableSanctionInPriorFiveYears ∧ noProfessionalRollRemovalInPriorFiveYears ∧
    noImpedingCertificateRestriction

def supervisorMustCeaseImmediately (lostRequiredCondition : Prop) : Prop := lostRequiredCondition

def noticeBasedSupervisorBar (noticesForSections46To50 : Nat)
    (withinOneYearOfLastNotice : Prop) : Prop :=
  2 ≤ noticesForSections46To50 ∧ withinOneYearOfLastNotice

def supervisorTraineeCountCompliant (trainees : Nat) : Prop := trainees ≤ 5

def replacementSupervisorCompliant (sameQualificationsAndObligations applicationCompliant
    supervisorIsIndependentRepresentative authorityWrittenConsent : Prop) : Prop :=
  sameQualificationsAndObligations ∧ applicationCompliant ∧
    (supervisorIsIndependentRepresentative → authorityWrittenConsent)

structure SupervisorActions where
  approvalBeforeRecommendationAndRecorded : Prop
  countersignedWhereApplicable : Prop
  nextWorkingDayReviewRecorded : Prop
  claimsInformationVerifiedAndComponentsApprovedRecorded : Prop
  accompaniedAndAssistedClaimsPresentation : Prop
  loanAndRecommendationApprovedBeforeClientAndRecorded : Prop
  applicationApprovedBeforeForwardingAndRecorded : Prop

def supervisorActionsCompliant (sector : TraineeSector) (s : SupervisorActions) : Prop :=
  match sector with
  | .insuranceOfPersons | .commercialDamage =>
      s.approvalBeforeRecommendationAndRecorded ∧ s.countersignedWhereApplicable
  | .personalDamage => s.nextWorkingDayReviewRecorded
  | .claimsAdjustment =>
      s.claimsInformationVerifiedAndComponentsApprovedRecorded ∧
        s.accompaniedAndAssistedClaimsPresentation
  | .mortgage =>
      s.loanAndRecommendationApprovedBeforeClientAndRecorded ∧
        s.applicationApprovedBeforeForwardingAndRecorded

def guidanceCompliant (supportsLegalAndEthicalCompliance verifiesNecessaryCompetencies
    conduciveLearningEnvironment gradualReservedActivity : Prop) : Prop :=
  supportsLegalAndEthicalCompliance ∧ verifiesNecessaryCompetencies ∧
    conduciveLearningEnvironment ∧ gradualReservedActivity

def probationOpeningCompliant (supervisorPresentsObjectivesAndBothSetsOfTasksAtStart :
    Prop) : Prop := supervisorPresentsObjectivesAndBothSetsOfTasksAtStart

end QuebecLaw.FinancialDistribution.RepresentativeExaminationsAndProbation
