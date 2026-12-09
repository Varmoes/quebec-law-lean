namespace QuebecLaw.IndustrialAccidents.RecoveryCivilActionsAndBenefitCoordination

def section430OverpaymentToReimburse (blockedOrLimitedBySection129Or363 : Bool)
    (benefitReceived benefitEntitled : Nat) : Option Nat :=
  if blockedOrLimitedBySection129Or363 then none
  else some (benefitReceived - benefitEntitled)

def section431RecoveryWithinLimitation
    (badFaith withinThreeYearsOfUnduePayment withinOneYearOfKnowledgeOfBadFaith : Bool) : Bool :=
  if badFaith then withinOneYearOfKnowledgeOfBadFaith else withinThreeYearsOfUnduePayment

def section432FormalNoticeComplies
    (notifiedDebtor statesAmount statesGroundsForPayability statesReviewRight : Bool) : Bool :=
  notifiedDebtor && statesAmount && statesGroundsForPayability && statesReviewRight

def section432FormalNoticeInterruptsPrescription (validFormalNotice : Bool) : Bool :=
  validFormalNotice

def section433DebtPayable (reviewOrProceedingFiled
    filingDeadlineExpired finalDecisionConfirmedCommissionDecision : Bool) : Bool :=
  if reviewOrProceedingFiled then finalDecisionConfirmedCommissionDecision else filingDeadlineExpired

def section434OrdinaryDeductionLimitPercent : Nat → Nat
  | 0 => 25
  | 1 => 20
  | _ => 15

def section434DeductionPermitted
    (incomeReplacementIndemnityCreditor debtPayable debtorConsentCoversDeduction : Bool)
    (dependantCount amountOfIndemnity outstandingDebt proposedDeduction : Nat) : Bool :=
  incomeReplacementIndemnityCreditor && debtPayable &&
    decide (proposedDeduction ≤ amountOfIndemnity ∧ proposedDeduction ≤ outstandingDebt) &&
    (debtorConsentCoversDeduction ||
      decide (100 * proposedDeduction ≤ section434OrdinaryDeductionLimitPercent dependantCount *
        amountOfIndemnity))

def section435CertificateMayIssue (debtUnreimbursed commissionConsidersEvadingPayment : Bool)
    (daysAfterDueDate : Option Nat) : Bool :=
  debtUnreimbursed &&
    match daysAfterDueDate with
    | none => false
    | some days => commissionConsidersEvadingPayment || decide (30 ≤ days)

def section435CertificateContentsComply
    (statesDebtorNameAndAddress statesDebtAmount statesDateOfFinalDecisionEstablishingPayability :
      Bool) : Bool :=
  statesDebtorNameAndAddress && statesDebtAmount && statesDateOfFinalDecisionEstablishingPayability

def section436DecisionEnforceableAsFinalNonappealableJudgment
    (certificateFiledWithRegistryOfCompetentCourt : Bool) : Bool :=
  certificateFiledWithRegistryOfCompetentCourt

def section437CommissionMayRemitDebt
    (considersEquitable requiredRecoveryUnderSection60Paragraph4Or133 : Bool) : Bool :=
  considersEquitable && !requiredRecoveryUnderSection60Paragraph4Or133

def section438WorkerActionAgainstEmployerBarred
    (workerSufferedEmploymentInjury actionAgainstOwnEmployerByReasonOfInjury : Bool) : Bool :=
  workerSufferedEmploymentInjury && actionAgainstOwnEmployerByReasonOfInjury

def section439BeneficiaryActionAgainstEmployerBarred
    (workerDiedBecauseOfEmploymentInjury beneficiaryActionAgainstWorkersEmployerByReasonOfDeath :
      Bool) : Bool :=
  workerDiedBecauseOfEmploymentInjury && beneficiaryActionAgainstWorkersEmployerByReasonOfDeath

inductive PlacementHost
  | unpaidStudentTraining
  | qualifyingSection11_12_12_0_1Or12_1Activity
  | other
  deriving DecidableEq

def section440EmployerImmunitiesExtended (host : PlacementHost) : Bool :=
  decide (host ≠ .other)

inductive OtherEmployerActionGround where
  | criminalCodeFault (withinSixMonthsOfAdmissionOfGuiltOrFinalConviction : Bool)
  | lossExceedingBenefit
  | responsibleForSection31Injury
  | personallyLiableForBenefits
  | other

def section441ImmunityExceptionApplies
    (otherEmployerGovernedByAct actionByBeneficiaryByReasonOfEmploymentInjury : Bool)
    (ground : OtherEmployerActionGround) : Bool :=
  otherEmployerGovernedByAct && actionByBeneficiaryByReasonOfEmploymentInjury &&
    match ground with
    | .criminalCodeFault timely => timely
    | .lossExceedingBenefit | .responsibleForSection31Injury | .personallyLiableForBenefits => true
    | .other => false

def section442AdministratorDeemedMandatary (administratorOfLegalPersonEmployer : Bool) : Bool :=
  administratorOfLegalPersonEmployer

def section442ActionBarred
    (beneficiaryActionByReasonOfEmploymentInjury defendantWorkerOrMandataryOfCoveredEmployer
      faultInPerformanceOfDuties healthProfessionalResponsibleForSection31Injury : Bool) : Bool :=
  beneficiaryActionByReasonOfEmploymentInjury && defendantWorkerOrMandataryOfCoveredEmployer &&
    faultInPerformanceOfDuties && !healthProfessionalResponsibleForSection31Injury

inductive BenefitElectionTrigger where
  | industrialAccident
  | occupationalDiseaseMedicallyEstablishedAndCommunicated
  | deathFromEmploymentInjury
  | admissionOfGuiltOrFinalConvictionForSection441Paragraph1Subparagraph1
  deriving DecidableEq

def section443ElectionPeriodMonths (workerClaimForInjuryResultingFromSexualViolence : Bool) : Nat :=
  if workerClaimForInjuryResultingFromSexualViolence then 24 else 6

def section443ElectionTimely (_trigger : BenefitElectionTrigger)
    (mayBringCivilLiabilityAction electedAndNotifiedCommission : Bool)
    (workerClaimForInjuryResultingFromSexualViolence : Bool) (calendarMonthsRoundedUpFromTrigger : Nat) : Bool :=
  mayBringCivilLiabilityAction && electedAndNotifiedCommission &&
    decide (calendarMonthsRoundedUpFromTrigger ≤
      section443ElectionPeriodMonths workerClaimForInjuryResultingFromSexualViolence)

def section443DeemedRenunciationApplies
    (beneficiaryMayBringCivilAction failedToElectAsRequired : Bool) : Bool :=
  beneficiaryMayBringCivilAction && failedToElectAsRequired

def section444DifferenceBenefit
    (electedAndCollectedOnCivilLiabilityAction claimedWithinSixMonthsOfFinalJudgment : Bool)
    (actBenefit civilRecovery : Nat) : Nat :=
  if electedAndCollectedOnCivilLiabilityAction && claimedWithinSixMonthsOfFinalJudgment then
    actBenefit - civilRecovery
  else 0

def section445ExcessRecoverable (electedToClaimBenefitUnderAct : Bool)
    (loss benefit : Nat) : Nat :=
  if electedToClaimBenefitUnderAct then loss - benefit else 0

def section446SubrogationLimit (beneficiaryClaimedFromCommission : Bool)
    (benefitsPaid capitalOfFutureBenefits : Nat) : Option Nat :=
  if beneficiaryClaimedFromCommission then some (benefitsPaid + capitalOfFutureBenefits)
  else none

def section446AgreementOpposableToCommission
    (deprivesCommissionOfSubrogatedRecourse commissionRatified : Bool) : Bool :=
  !deprivesCommissionOfSubrogatedRecourse || commissionRatified

def section447PrescriptionInterruptedForCommission
    (beneficiarySuedPersonResponsibleForEmploymentInjury : Bool) : Bool :=
  beneficiarySuedPersonResponsibleForEmploymentInjury

inductive NewEventBenefitRoute where
  | automobileInsuranceAct
  | goodCitizenshipAct
  | criminalOffenceVictimAssistanceAct
  | otherCommissionAdministeredActWithEquivalentIndemnity
  | other
  deriving DecidableEq

def section448ConcurrentClaimCovered (route : NewEventBenefitRoute)
    (receivesIncomeReplacementOrTotalDisabilityFromCommission claimDueToNewEvent : Bool) : Bool :=
  receivesIncomeReplacementOrTotalDisabilityFromCommission && claimDueToNewEvent &&
    decide (route ≠ .other)

def section448SamePeriodCumulationProhibited
    (coveredConcurrentClaim benefitsForSamePeriod : Bool) : Bool :=
  coveredConcurrentClaim && benefitsForSamePeriod

def section448ExistingPaymentContinues
    (coveredConcurrentClaim entitlementOrAmountsStillUndetermined paymentContinuationRequired :
      Bool) : Bool :=
  coveredConcurrentClaim && entitlementOrAmountsStillUndetermined && paymentContinuationRequired

def section449CoordinationAgreementRequired (route : NewEventBenefitRoute)
    (claimantCoveredBySection448 : Bool) : Bool :=
  claimantCoveredBySection448 &&
    match route with
    | .automobileInsuranceAct | .goodCitizenshipAct | .criminalOffenceVictimAssistanceAct => true
    | _ => false

def section449AgreementComplies
    (commissionMinisterAndSAAQAgreed distinguishesDamageByEvent
      assignsEntitlementAndAmounts assignsAgencyPaymentsAndInteragencyReimbursement : Bool) : Bool :=
  commissionMinisterAndSAAQAgreed && distinguishesDamageByEvent && assignsEntitlementAndAmounts &&
    assignsAgencyPaymentsAndInteragencyReimbursement

inductive Section450Text where
  | french
  | english
  deriving DecidableEq

def section450JointDecisionRequired (route : NewEventBenefitRoute) (coveredSection448Claim : Bool) :
    Bool :=
  section449CoordinationAgreementRequired route coveredSection448Claim

def section450JointDecisionComplies (version : Section450Text)
    (madeJointlyUnderAgreement distinguishesEachEventsDamage determinesEntitlement determinesAmounts :
      Bool) : Bool :=
  madeJointlyUnderAgreement && distinguishesEachEventsDamage && determinesEntitlement &&
    (decide (version = .french) || determinesAmounts)

inductive JointDecisionContestRoute where
  | industrialAccidentsAct
  | goodCitizenshipAct
  | criminalOffenceVictimAssistanceAct
  | automobileInsuranceAct
  | other
  deriving DecidableEq

def section450ContestAvailable (route : JointDecisionContestRoute)
    (believesWrongedByJointDecision alreadyFiledInDifferentListedRoute : Bool) : Bool :=
  believesWrongedByJointDecision && !alreadyFiledInDifferentListedRoute && decide (route ≠ .other)

def section450ContestDecisionAppliesAcrossPlans (decisionOnAuthorizedContest : Bool) : Bool :=
  decisionOnAuthorizedContest

def section451CommissionDecisionRequired
    (paidUnderWorkersCompensationAct claimsIncomeReplacementOrTotalDisabilityUnderThisActForNewEvent :
      Bool) : Bool :=
  paidUnderWorkersCompensationAct && claimsIncomeReplacementOrTotalDisabilityUnderThisActForNewEvent

def section451DecisionComplies (distinguishesDamage determinesEntitlement determinesAmounts :
    Bool) : Bool :=
  distinguishesDamage && determinesEntitlement && determinesAmounts

def section451ContestUnderThisActOnly (believesWrongedBySection451Decision : Bool) : Bool :=
  believesWrongedBySection451Decision

def section451ContestDecisionBindsAcrossActs (decisionOnContestUnderThisAct : Bool) : Bool :=
  decisionOnContestUnderThisAct

def section452ElectionRequired
    (sameEmploymentInjury benefitUnderThisAct benefitUnderLawOtherThanQuebecAct : Bool) : Bool :=
  sameEmploymentInjury && benefitUnderThisAct && benefitUnderLawOtherThanQuebecAct

def section452ElectionPeriodMonths (workerClaimForInjuryResultingFromSexualViolence : Bool) : Nat :=
  section443ElectionPeriodMonths workerClaimForInjuryResultingFromSexualViolence

def section452ElectionTimely (electedAndNotifiedCommission
    workerClaimForInjuryResultingFromSexualViolence : Bool) (calendarMonthsRoundedUpFromTrigger : Nat) : Bool :=
  electedAndNotifiedCommission &&
    decide (calendarMonthsRoundedUpFromTrigger ≤
      section452ElectionPeriodMonths workerClaimForInjuryResultingFromSexualViolence)

def section452PresumedWaiverApplies (electionRequired failedToElect : Bool) : Bool :=
  electionRequired && failedToElect

end QuebecLaw.IndustrialAccidents.RecoveryCivilActionsAndBenefitCoordination
