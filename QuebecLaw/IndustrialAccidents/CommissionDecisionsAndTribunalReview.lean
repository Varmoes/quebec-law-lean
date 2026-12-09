namespace QuebecLaw.IndustrialAccidents

def section349CommissionHasExclusiveJurisdiction
    (questionContemplatedByAct specialProvisionAssignsAuthorityElsewhere : Bool) : Bool :=
  questionContemplatedByAct && !specialProvisionAssignsAuthorityElsewhere

inductive CommissionCourtIntervention where
  | judicialReviewUnderCodeOfCivilProcedure
  | provisionalRemedy

def section350InterventionBarred (_kind : CommissionCourtIntervention)
    (commissionActOrDecisionUnderStatuteItAdministers questionOfJurisdiction : Bool) : Bool :=
  commissionActOrDecisionUnderStatuteItAdministers && !questionOfJurisdiction

def section351DecisionStandardSatisfied
    (accordingToEquity basedOnRealMeritsAndJusticeOfCase : Bool) : Bool :=
  accordingToEquity && basedOnRealMeritsAndJusticeOfCase

def section351InquiryMeansPermitted (matterWithinAuthority meansLegal commissionConsidersFit :
    Bool) : Bool :=
  matterWithinAuthority && meansLegal && commissionConsidersFit

def section352CommissionMustExtendOrRelieve
    (statutoryTimeLimitToExerciseRight personProvedReasonableGroundForDelay : Bool) : Bool :=
  statutoryTimeLimitToExerciseRight && personProvedReasonableGroundForDelay

def section353DismissalForDefectBarred
    (proceedingUnderAct dismissalGroundIsFormDefectOrIrregularity : Bool) : Bool :=
  proceedingUnderAct && dismissalGroundIsFormDefectOrIrregularity

def section354CommissionDecisionRequirements
    (written substantiated interestedPartiesNotifiedAsSoonAsPossible : Bool) : Bool :=
  written && substantiated && interestedPartiesNotifiedAsSoonAsPossible

def section354EmployerDeemedToHaveReceivedDecision
    (employerExpresslyDesignatedRecipient commissionTransmittedDecisionToThatPerson : Bool) :
    Bool :=
  employerExpresslyDesignatedRecipient && commissionTransmittedDecisionToThatPerson

def section355DecisionIdentificationComplies
    (nameOfDecisionMakerAppears _decisionSigned : Bool) : Bool :=
  nameOfDecisionMakerAppears

def section357_1ExtinguishedRightsRemainExtinguished
    (transactionUnderSection314_3 rightsOtherwiseExtinguished : Bool) : Bool :=
  transactionUnderSection314_3 && rightsOtherwiseExtinguished

def section357_1OtherGroupEmployerMayNotSeekReviewOrContest
    (employerMemberOfGroupUnderSection284_2 decisionConcernsWorkerOfAnotherEmployerInGroup : Bool) :
    Bool :=
  employerMemberOfGroupUnderSection284_2 && decisionConcernsWorkerOfAnotherEmployerInGroup

inductive CommissionReviewDecisionCategory where
  | medicalMatterBindingUnderSection224
  | chapterSevenDivisionThree
  | refusalToReconsiderUnderSection365FirstParagraph
  | acceptanceOrRefusalOfSection284_2Agreement
  | refusalOfWaiverOrCancellationUnderSection323_1
  | provisionalRateUnderSection315_2
  | other

def section358DecisionReviewable : CommissionReviewDecisionCategory → Bool
  | .other => true
  | _ => false

def section358ReviewApplicationAvailable (category : CommissionReviewDecisionCategory)
    (personBelievesWrongedByCommissionDecisionUnderAct : Bool) (daysSinceNotification : Nat) :
    Bool :=
  section358DecisionReviewable category && personBelievesWrongedByCommissionDecisionUnderAct &&
    decide (daysSinceNotification ≤ 30)

def section358_1ReviewApplicationFormComplies
    (written brieflyStatesMainGrounds identifiesSubjectOfDecision : Bool) : Bool :=
  written && brieflyStatesMainGrounds && identifiesSubjectOfDecision

def section358_2CommissionMayExtendOrRelieve
    (provedApplicationCouldNotReasonablyBeFiledInSection358Period : Bool) : Bool :=
  provedApplicationCouldNotReasonablyBeFiledInSection358Period

inductive CommissionReviewDisposition where
  | confirm
  | quash
  | amend
  | substituteAppropriateDecisionOrOrder

def section358_3ReviewDispositionRequirements (_disposition : CommissionReviewDisposition)
    (opportunityForPartiesToPresentObservations basedOnRecord compliesWithApplicableMedicalRules :
      Bool) : Bool :=
  opportunityForPartiesToPresentObservations && basedOnRecord && compliesWithApplicableMedicalRules

inductive CommissionReviewDecisionMaker where
  | presidentAndChiefExecutiveOfficer
  | personDesignatedByPresidentAndChiefExecutiveOfficer

def section358_4DecisionMakerAuthorized (_decisionMaker : CommissionReviewDecisionMaker) : Bool :=
  true

def section358_5ReviewDecisionRequirements
    (written reasonsGiven partiesNotified statesRightToContestInTribunal statesContestationDeadline :
      Bool) : Bool :=
  written && reasonsGiven && partiesNotified && statesRightToContestInTribunal &&
    statesContestationDeadline

def section359ReviewDecisionMayBeContested
    (personBelievesWrongedByDecisionFollowingSection358Application : Bool)
    (daysSinceNotification : Nat) : Bool :=
  personBelievesWrongedByDecisionFollowingSection358Application &&
    decide (daysSinceNotification ≤ 60)

def section359TribunalMayPreserveInitialIndemnity
    (contestationConcernsCancellationOfGrantedIncomeReplacementIndemnity
      beneficiaryDemonstratesUrgencyOrSeriousHarm : Bool) : Bool :=
  contestationConcernsCancellationOfGrantedIncomeReplacementIndemnity &&
    beneficiaryDemonstratesUrgencyOrSeriousHarm

inductive CommissionReviewClockTrigger where
  | receiptOfReviewApplication (day : Nat)
  | presentationOfObservationsOrProductionOfDocumentsAfterRequestedExtraTime (day : Nat)

def section359ReviewClockStart : CommissionReviewClockTrigger → Nat
  | .receiptOfReviewApplication day
  | .presentationOfObservationsOrProductionOfDocumentsAfterRequestedExtraTime day => day

def section359PendingReviewDecisionMayBeContested
    (reviewAppliedFor noReviewDecisionWithinNinetyDaysFromApplicableStart : Bool) : Bool :=
  reviewAppliedFor && noReviewDecisionWithinNinetyDaysFromApplicableStart

inductive TribunalContestationSubject where
  | cancellationOfIncomeReplacementIndemnityUnderSecondParagraph
  | reductionOrSuspensionUnderSection142Paragraph2SubparagraphE
  | existenceOfInjuryOtherThanRecurrenceRelapseOrAggravation
  | actualOrDeemedWorkerStatus
  | expectedConsolidationDateOrPeriod
  | existenceOrAssessmentOfFunctionalLimitations
  | other

inductive TribunalContestationPriority where
  | preferential
  | priority
  | ordinary
  deriving DecidableEq

def section359HearingAndDecisionPriority : TribunalContestationSubject → TribunalContestationPriority
  | .cancellationOfIncomeReplacementIndemnityUnderSecondParagraph
  | .reductionOrSuspensionUnderSection142Paragraph2SubparagraphE => .preferential
  | .existenceOfInjuryOtherThanRecurrenceRelapseOrAggravation | .actualOrDeemedWorkerStatus
  | .expectedConsolidationDateOrPeriod | .existenceOrAssessmentOfFunctionalLimitations => .priority
  | .other => .ordinary

def section359PriorityDecisionWithinBothLimits
    (daysSinceOriginatingPleadingFiled daysSinceTakenUnderAdvisement : Nat) : Bool :=
  decide (daysSinceOriginatingPleadingFiled ≤ 90 ∧ daysSinceTakenUnderAdvisement ≤ 60)

def section359TribunalMustReferConcurrentMatter
    (sameDecisionUnderReviewAndTribunalContestation : Bool) : Bool :=
  sameDecisionUnderReviewAndTribunalContestation

def section359_1ChapterSevenDivisionThreeDecisionMayBeContested
    (personBelievesWrongedByChapterSevenDivisionThreeDecision : Bool)
    (daysSinceNotification : Nat) : Bool :=
  personBelievesWrongedByChapterSevenDivisionThreeDecision && decide (daysSinceNotification ≤ 60)

end QuebecLaw.IndustrialAccidents
