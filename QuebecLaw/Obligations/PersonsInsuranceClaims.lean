namespace QuebecLaw.Obligations

structure Article2435AccidentOrSicknessNoticeFacts where
  writtenLossNoticeGivenToInsurer : Bool
  noticeDaysAfterAwarenessOfLoss : Nat
  reasonablyExpectedLossInformationSentToInsurer : Bool
  informationDaysFromApplicableStart : Nat
  impossibilityOfMeetingPrescribedTimeProven : Bool
  lossInformationSentWithinOneYearOfLoss : Bool
  deriving Repr

inductive Article2435DeadlineOutcome where
  | ordinaryDeadlinesMet
  | paymentPreservedDespiteDeadlineByProvenImpossibility
  | deadlinesUnmetWithoutEstablishedException
  deriving Repr, DecidableEq

/--
The 90-day information period is measured from a separately classified start
date. This provision assesses timing as distinct from substantive entitlement.
-/
def Article2435AccidentOrSicknessNoticeFacts.deadlineOutcome
    (facts : Article2435AccidentOrSicknessNoticeFacts) : Article2435DeadlineOutcome :=
  if facts.writtenLossNoticeGivenToInsurer && decide (facts.noticeDaysAfterAwarenessOfLoss ≤ 30) &&
      facts.reasonablyExpectedLossInformationSentToInsurer &&
      decide (facts.informationDaysFromApplicableStart ≤ 90) then
    .ordinaryDeadlinesMet
  else if facts.impossibilityOfMeetingPrescribedTimeProven &&
      facts.reasonablyExpectedLossInformationSentToInsurer &&
      facts.lossInformationSentWithinOneYearOfLoss then
    .paymentPreservedDespiteDeadlineByProvenImpossibility
  else .deadlinesUnmetWithoutEstablishedException

inductive PersonsInsurancePaymentType where
  | accidentOrSicknessOtherThanDisabilityIncome
  | disabilityIncome
  | other
  deriving Repr, DecidableEq

/-- The ordinary period from receipt of the required proof of loss. -/
def article2436PaymentDaysAfterRequiredProof (insurance : PersonsInsurancePaymentType) : Nat :=
  match insurance with
  | .accidentOrSicknessOtherThanDisabilityIncome => 60
  | .disabilityIncome | .other => 30

/-- In disability-income insurance with a stipulated waiting period, time starts at its expiry. -/
def article2437FirstPaymentDaysAfterWaitingPeriod (disabilityIncomeWaitingPeriodStipulated : Bool) :
    Option Nat :=
  if disabilityIncomeWaitingPeriodStipulated then some 30 else none

/-- The interval rule applies in the disability-income waiting-period case described in art. 2437. -/
def article2437SubsequentMaximumPaymentInterval (proofRequested proofProvided : Bool) :
    Option Nat :=
  if !proofRequested || proofProvided then some 30 else none

def article2438InsuredMustSubmitToMedicalExam (insurerEntitledToRequireExamDueToNatureOfDisability :
    Bool) : Bool :=
  insurerEntitledToRequireExamDueToNatureOfDisability

/-- The new-risk amount reflects the premium stipulated in the contract. -/
def article2439PermittedReducedIndemnityAfterRiskIncrease (increasedRiskCompletedMonths : Nat)
    (oldIndemnity newRiskAmountAtStipulatedPremium : Nat) : Option Nat :=
  if 6 ≤ increasedRiskCompletedMonths then some (min oldIndemnity newRiskAmountAtStipulatedPremium)
  else none

inductive Article2439RiskReductionElection where
  | reducePremiumRate
  | extendInsuranceUsingNewRiskRate
  deriving Repr, DecidableEq

/-- The claimant supplies the policyholder's election and that notice of the decrease was received. -/
def article2439RiskDecreaseRequiredAction (insurerReceivedNoticeOfRiskDecrease : Bool)
    (election : Article2439RiskReductionElection) : Option Article2439RiskReductionElection :=
  if insurerReceivedNoticeOfRiskDecrease then some election else none

/-- The provision entitles the beneficiary's heirs to a lump sum, subject to applicable discounting. -/
def article2440MayRequireLumpSum (claimantsAreBeneficiaryHeirs sumsPayableByInstalments : Bool) :
    Bool :=
  claimantsAreBeneficiaryHeirs && sumsPayableByInstalments

/-- The ordinary exclusion only concerns refusal by reason of the insured's suicide. -/
def article2441MayRefuseForSuicide (suicideByInsured expressSuicideExclusion
    suicideAfterTwoYearsOfUninterruptedInsurance : Bool) : Bool :=
  suicideByInsured && expressSuicideExclusion && !suicideAfterTwoYearsOfUninterruptedInsurance

theorem article2441_noRefusalAfterTwoUninterruptedYears (suicideByInsured expressExclusion : Bool) :
    article2441MayRefuseForSuicide suicideByInsured expressExclusion true = false := by
  simp [article2441MayRefuseForSuicide]

/-- For increased coverage, the classified period is measured from the effective date of the increase. -/
def article2441MayRefuseAdditionalCoverageForSuicide (suicideByInsured initialExpressExclusion
    withinTwoYearUninterruptedInsurancePeriodFromIncrease : Bool) : Bool :=
  suicideByInsured && initialExpressExclusion && withinTwoYearUninterruptedInsurancePeriodFromIncrease

inductive Article2442FuneralInsuranceUndertaking where
  | servicesOrGoodsUponAnotherPersonsDeath
  | paymentOfFuneralExpenses
  | settingAsideMoneyForFuneralExpenses
  deriving Repr, DecidableEq

/-- A statutory undertaking is one of the classified funeral-insurance categories. -/
def article2442QualifyingContractIsNull (premiumRequired : Bool)
    (undertaking : Option Article2442FuneralInsuranceUndertaking) : Bool :=
  premiumRequired && undertaking.isSome

inductive Article2442AnnulmentOrRecoveryClaimant where
  | paidPremiumOrInstalments
  | authorityActingOnPayersBehalf
  | other
  deriving Repr, DecidableEq

def Article2442AnnulmentOrRecoveryClaimant.mayApply
    (claimant : Article2442AnnulmentOrRecoveryClaimant) : Bool :=
  match claimant with
  | .paidPremiumOrInstalments | .authorityActingOnPayersBehalf => true
  | .other => false

inductive Article2443AttemptActor where
  | policyholder
  | otherPerson
  deriving Repr, DecidableEq

inductive Article2443AttemptEffect where
  | cancellationByLawAndSurrenderValuePayable
  | onlyActorsRightToCoverageForfeited
  deriving Repr, DecidableEq

def article2443AttemptEffect (attemptEstablished : Bool) (actor : Article2443AttemptActor) :
    Option Article2443AttemptEffect :=
  if attemptEstablished then
    some (match actor with
          | .policyholder => .cancellationByLawAndSurrenderValuePayable
          | .otherPerson => .onlyActorsRightToCoverageForfeited)
  else none

inductive Article2444AdvantagedPerson where
  | member
  | membersMarriedSpouse
  | membersCivilUnionSpouse
  | membersAscendant
  | membersDescendant
  deriving Repr, DecidableEq

inductive Article2444DebtBearer where
  | member
  | beneficiary
  | other
  deriving Repr, DecidableEq

/-- The classified advantages are those established by a mutual benefit association. -/
def article2444BenefitsUnseizable (advantagedPerson : Option Article2444AdvantagedPerson)
    (debtBearer : Article2444DebtBearer) : Bool :=
  advantagedPerson.isSome &&
    match debtBearer with
    | .member | .beneficiary => true
    | .other => false

end QuebecLaw.Obligations
