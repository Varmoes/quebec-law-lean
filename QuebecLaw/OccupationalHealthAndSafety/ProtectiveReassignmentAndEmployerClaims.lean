namespace QuebecLaw.OccupationalHealthAndSafety

def section32ContaminantReassignmentMayBeRequested
    (prescribedCertificateFurnished attestsExposureDangerGivenHealthDeterioration
      proposedDutiesAvoidExposure workerReasonablyCapable : Bool) : Bool :=
  prescribedCertificateFurnished && attestsExposureDangerGivenHealthDeterioration &&
    proposedDutiesAvoidExposure && workerReasonablyCapable

def section32ReturnConditionsMet (healthAllowsFormerDuties conditionsMeetContaminantStandards :
    Bool) : Bool :=
  healthAllowsFormerDuties && conditionsMeetContaminantStandards

inductive ContaminantCertificateIssuer where
  | physicianInChargeOfOccupationalHealth
  | otherPhysician
  | specializedNursePractitioner

def section33ConsultationRequirementMet (issuer : ContaminantCertificateIssuer)
    (occupationalHealthPhysicianAvailable consultedThatPhysicianBeforeIssue
      consultedRegionalDirectorOrQualifiedDesigneeBeforeIssue : Bool) : Bool :=
  match issuer with
  | .physicianInChargeOfOccupationalHealth => true
  | .otherPhysician | .specializedNursePractitioner =>
    if occupationalHealthPhysicianAvailable then consultedThatPhysicianBeforeIssue
    else consultedRegionalDirectorOrQualifiedDesigneeBeforeIssue

def section33NoticeToWorkersDesignatedProfessionalRequired
    (issuedByOccupationalHealthPhysician workerRequestedNotice : Bool) : Bool :=
  issuedByOccupationalHealthPhysician && workerRequestedNotice

inductive ContaminantReassignmentRegulationTopic where
  | identifyContaminants
  | criteriaForAssociatedHealthDeterioration
  | reassignmentOrWithdrawalAndReturnCriteria

def section34CommissionRegulationTopicRecognized
    (_topic : ContaminantReassignmentRegulationTopic) : Bool := true

def section35ContaminantStoppageMayContinue
    (requestedReassignmentNotImmediate reassigned section32ReturnConditionsMet : Bool) : Bool :=
  requestedReassignmentNotImmediate && !reassigned && !section32ReturnConditionsMet

inductive ContaminantStoppagePayRoute where
  | regularWage
  | regularWageAndEligibleTips
  | incomeReplacementIndemnity
  deriving DecidableEq

def section36PayRoute (workingDayOfStoppage : Nat) (eligibleUnderTaxActTipProvision : Bool) :
    ContaminantStoppagePayRoute :=
  if workingDayOfStoppage ≤ 5 then
    if eligibleUnderTaxActTipProvision then .regularWageAndEligibleTips else .regularWage
  else .incomeReplacementIndemnity

def section36IncomeReplacementUsesEmploymentInjuryRules
    (afterInitialPeriod applicableInjuryRuleCompatible : Bool) : Bool :=
  afterInitialPeriod && applicableInjuryRuleCompatible

def section36DecisionSubjectToReviewAndTribunalContestation
    (commissionDecisionUnderSection36 : Bool) : Bool :=
  commissionDecisionUnderSection36

inductive ReassignmentCapacityReviewRoute where
  | healthAndSafetyCommittee
  | representativeAndEmployer
  | directToCommission
  deriving DecidableEq

def section37ReviewRoute (committeeExists representativeExists : Bool) :
    ReassignmentCapacityReviewRoute :=
  if committeeExists then .healthAndSafetyCommittee
  else if representativeExists then .representativeAndEmployer
  else .directToCommission

def section37ReviewMayBeRequested (workerBelievesNotReasonablyCapableOfReassignedDuties : Bool) :
    Bool :=
  workerBelievesNotReasonablyCapableOfReassignedDuties

def section37LocalReviewConsultation
    (occupationalHealthPhysicianAvailable occupationalHealthPhysicianConsulted
      regionalPublicHealthDirectorConsulted : Bool) : Bool :=
  if occupationalHealthPhysicianAvailable then occupationalHealthPhysicianConsulted
  else regionalPublicHealthDirectorConsulted

def section37CommissionDecisionTimely (daysSinceRequest : Nat) : Bool :=
  decide (daysSinceRequest ≤ 20)

def section37CommissionDecisionEffectiveDespiteReview (commissionDecisionIssued : Bool) : Bool :=
  commissionDecisionIssued

def section37_1CommissionReviewAvailable
    (personBelievesWrongedBySection37Decision : Bool) (daysSinceNotification : Nat) : Bool :=
  personBelievesWrongedBySection37Decision && decide (daysSinceNotification ≤ 10)

def section37_2CommissionReviewHasPriority (applicationUnderSection37_1 : Bool) : Bool :=
  applicationUnderSection37_1

def section37_2ReviewDecisionEffectiveDespiteContestation
    (commissionReviewDecisionIssued : Bool) : Bool :=
  commissionReviewDecisionIssued

def section37_3TribunalContestationAvailable
    (personBelievesWrongedBySection37_1ReviewDecision : Bool) (daysSinceNotification : Nat) :
    Bool :=
  personBelievesWrongedBySection37_1ReviewDecision && decide (daysSinceNotification ≤ 10)

def section37_3TribunalProceedingHasPriority (proceedingUnderSection37_3 : Bool) : Bool :=
  proceedingUnderSection37_3

def section38PriorEmploymentBenefitsRetained (reassigned : Bool) : Bool :=
  reassigned

def section38RegularEmploymentMustBeRestored (reassignmentEnded : Bool) : Bool :=
  reassignmentEnded

def section38WorkplaceSocialBenefitsContinue
    (applicableWorkplaceBenefits exigibleContributionsPaid : Bool) : Bool :=
  applicableWorkplaceBenefits && exigibleContributionsPaid

def section39EmploymentBenefitsRetainedSubjectToSection36
    (stoppedWork withinOneYearOfStoppage contaminantConditionsStillNonconforming : Bool) : Bool :=
  stoppedWork && (withinOneYearOfStoppage || contaminantConditionsStillNonconforming)

def section39Section38ReturnAndSocialBenefitRulesApply (workerStoppedWork : Bool) : Bool :=
  workerStoppedWork

def section40PregnancyReassignmentMayBeRequested
    (pregnantWorker prescribedCertificateFurnishedToEmployer
      certifiesPhysicalDangerRelatedToPregnancy proposedDutiesAvoidDanger
      workerReasonablyCapable : Bool) : Bool :=
  pregnantWorker && prescribedCertificateFurnishedToEmployer &&
    certifiesPhysicalDangerRelatedToPregnancy && proposedDutiesAvoidDanger && workerReasonablyCapable

inductive ProtectiveCareProfessional where
  | pregnancyCare
  | postnatalCare

def section40_1ProtectiveCertificateIssuanceRequirements (_professional : ProtectiveCareProfessional)
    (dangerEvaluated identifiedByProtocol occupationalHealthPhysicianAvailable
      consultedOccupationalHealthPhysicianBeforeIssue
      consultedRegionalDirectorOrDesigneeBeforeIssue : Bool) : Bool :=
  dangerEvaluated &&
    (identifiedByProtocol ||
      (if occupationalHealthPhysicianAvailable then consultedOccupationalHealthPhysicianBeforeIssue
       else consultedRegionalDirectorOrDesigneeBeforeIssue))

def section41PregnancyStoppageMayContinue
    (requestedReassignmentNotImmediate reassigned deliveryOccurred : Bool) : Bool :=
  requestedReassignmentNotImmediate && !reassigned && !deliveryOccurred

def section41DeliveryQualifies (pregnancyEndedByNaturalOrLawfullyInducedChildbirth
    _childViable : Bool) : Bool :=
  pregnancyEndedByNaturalOrLawfullyInducedChildbirth

def section42Or48Sections36Through37_3Apply
    (exercisesRightsUnderRelevantProtectiveReassignmentAndStoppageSections : Bool) : Bool :=
  exercisesRightsUnderRelevantProtectiveReassignmentAndStoppageSections

def section42_1ParentalInsuranceEligibilityPresumed
    (atOrAfterFourthWeekPrecedingExpectedDeliveryWeek : Bool) : Bool :=
  atOrAfterFourthWeekPrecedingExpectedDeliveryWeek

def section42_1ProtectiveIndemnityExcluded
    (atOrAfterFourthWeekPrecedingExpectedDeliveryWeek parentalInsuranceEligible : Bool) : Bool :=
  atOrAfterFourthWeekPrecedingExpectedDeliveryWeek && parentalInsuranceEligible

def section42_1ExpectedDateMayBeUpdated
    (pregnancyCareProfessionalInformedCommission atLeastFourWeeksBeforeOriginalCertifiedDate :
      Bool) : Bool :=
  pregnancyCareProfessionalInformedCommission && atLeastFourWeeksBeforeOriginalCertifiedDate

def section43PriorEmploymentBenefitsRetained (protectiveRightsExercised : Bool) : Bool :=
  protectiveRightsExercised

def section43RegularEmploymentMustBeRestored (reassignmentOrStoppageEnded : Bool) : Bool :=
  reassignmentOrStoppageEnded

def section43WorkplaceSocialBenefitsContinue
    (applicableWorkplaceBenefits exigibleContributionsPaid : Bool) : Bool :=
  applicableWorkplaceBenefits && exigibleContributionsPaid

def section44TemporaryPaymentsAvailable
    (pregnantWorkerApplicationReceived commissionConsidersIndemnityLikely : Bool) : Bool :=
  pregnantWorkerApplicationReceived && commissionConsidersIndemnityLikely

def section44TemporaryPaymentsNonrecoverable (temporaryPaymentsMade applicationDenied : Bool) :
    Bool :=
  temporaryPaymentsMade && applicationDenied

def section45IndemnityCostChargedToAllEmployers : Bool := true

def section46BreastfeedingReassignmentMayBeRequested
    (prescribedCertificateFurnishedToEmployer certifiesRiskToBreastfedChild
      proposedDutiesAvoidRisk workerReasonablyCapable : Bool) : Bool :=
  prescribedCertificateFurnishedToEmployer && certifiesRiskToBreastfedChild &&
    proposedDutiesAvoidRisk && workerReasonablyCapable

def section46CertificateProfessional : ProtectiveCareProfessional := .postnatalCare

def section47BreastfeedingStoppageMayContinue
    (requestedReassignmentNotImmediate reassigned childWeaned : Bool) : Bool :=
  requestedReassignmentNotImmediate && !reassigned && !childWeaned

def section48Sections43Through45Apply (exercisesSection46And47Rights : Bool) : Bool :=
  exercisesSection46And47Rights

def section48_0_1EmployerClaimTimely
    (pregnantOrBreastfeedingReassignment endedWithinPrecedingYear : Bool) : Bool :=
  pregnantOrBreastfeedingReassignment && endedWithinPrecedingYear

/-- All amounts must be computed for the same reassignment period. -/
def section48_0_1ClaimMaximum (regularGross reassignedGross grossBasedOnMaximumInsurableEarnings
    replacementIndemnityWithoutReassignment : Nat) : Nat :=
  min (min regularGross grossBasedOnMaximumInsurableEarnings - reassignedGross)
    replacementIndemnityWithoutReassignment

def section48_0_1ConcurrentReassignmentAwardsWithinCap
    (totalForAllEmployers replacementIndemnityWithoutReassignments : Nat) : Bool :=
  decide (totalForAllEmployers ≤ replacementIndemnityWithoutReassignments)

def section48_0_1ConcurrentStoppageAndReassignmentWithinCap
    (employerPayment workerIndemnity replacementIndemnityHadWorkStoppedWithAllEmployers :
      Nat) : Bool :=
  decide (employerPayment + workerIndemnity ≤ replacementIndemnityHadWorkStoppedWithAllEmployers)

def section48_0_2EmployerApplicationAdmissible
    (prescribedForm submittedByReassigningEmployer dutiesPartTime priorBenefitsAllPreserved :
      Bool) (regularGross reassignedGross grossBasedOnMaximumInsurableEarnings : Nat) : Bool :=
  prescribedForm && submittedByReassigningEmployer &&
    (dutiesPartTime || decide (reassignedGross < regularGross)) && priorBenefitsAllPreserved &&
    decide (reassignedGross < grossBasedOnMaximumInsurableEarnings)

inductive RecoveryLimitationStartingEvent where
  | unduePayment
  | commissionAwarenessOfBadFaith
  deriving DecidableEq

def section48_0_3RecoveryLimitationStartsAt (badFaith : Bool) : RecoveryLimitationStartingEvent :=
  if badFaith then .commissionAwarenessOfBadFaith else .unduePayment

def section48_0_3RecoveryAvailable (employerReceivedUndueSum withinThreeYearsOfApplicableEvent :
    Bool) : Bool :=
  employerReceivedUndueSum && withinThreeYearsOfApplicableEvent

def section48_0_4RepaymentNoticeComplies
    (notifiesEmployer statesAmountAndReasons statesReviewRight grantsThirtyDaysToRepay : Bool) :
    Bool :=
  notifiesEmployer && statesAmountAndReasons && statesReviewRight && grantsThirtyDaysToRepay

inductive EmployerReviewableDecision where
  | reassignmentClaimUnderSection48_0_1
  | repaymentNoticeUnderSection48_0_4

def section48_0_5CommissionReviewAvailable (_decision : EmployerReviewableDecision)
    (employerBelievesWronged : Bool) (daysSinceNotification : Nat) : Bool :=
  employerBelievesWronged && decide (daysSinceNotification ≤ 30)

def section48_0_6TribunalContestationAvailable
    (employerBelievesWrongedBySection48_0_5ReviewDecision : Bool) (daysSinceNotification : Nat) :
    Bool :=
  employerBelievesWrongedBySection48_0_5ReviewDecision && decide (daysSinceNotification ≤ 60)

inductive RepaymentExigibilityRoute where
  | noReview (reviewDeadlineExpired : Bool)
  | reviewedButNotContested (tribunalDeadlineExpired : Bool)
  | reviewOrContestation (finalDecisionConfirmedCommissionDecision : Bool)

def section48_0_7DebtExigible : RepaymentExigibilityRoute → Bool
  | .noReview expired | .reviewedButNotContested expired => expired
  | .reviewOrContestation confirmed => confirmed

def section48_0_8AdaptedRecoveryRulesApply (debtExigible employerFailedToRepay : Bool) : Bool :=
  debtExigible && employerFailedToRepay

def section48_0_9EffectiveImmediatelyDespiteReviewOrContestation
    (originalOrReviewedDecisionConcernsReassignmentClaim : Bool) : Bool :=
  originalOrReviewedDecisionConcernsReassignmentClaim

def section48_0_10EmployerPaymentsChargedToAllEmployers : Bool := true

def section48_1ProtocolMandateSatisfied
    (nationalDirectorDevelopsAndUpdates identifiesDangersAndAssociatedConditions
      meetsCommunicatedCommissionNeeds agreementProvidesAnnualAccount : Bool) : Bool :=
  nationalDirectorDevelopsAndUpdates && identifiesDangersAndAssociatedConditions &&
    meetsCommunicatedCommissionNeeds && agreementProvidesAnnualAccount

def section48_1NationalDirectorMayConsult
    (expertOrPublicBody forProtocolDevelopmentOrUpdate : Bool) : Bool :=
  expertOrPublicBody && forProtocolDevelopmentOrUpdate

def section48_2ProtocolPublicationSatisfied
    (protocolSentToCommission commissionPostedOnWebsite : Bool) : Bool :=
  protocolSentToCommission && commissionPostedOnWebsite

end QuebecLaw.OccupationalHealthAndSafety
