import Std.Internal.Rat

namespace QuebecLaw.DepositProtection.PenalAndFundAdministration

open Std.Internal (Rat)

inductive OffenderKind where
  | naturalPerson | other
  deriving DecidableEq

structure FineRange where
  minimumCAD : Nat
  maximumCAD : Nat
  deriving DecidableEq

def section46_2Fine : OffenderKind → FineRange
  | .naturalPerson => ⟨5000, 150000⟩
  | .other => ⟨15000, 200000⟩

inductive Section46_2Ground where
  | contravenes45_2Or45_3 | unauthorizedPublicDeposits
  | knowinglyFalseInformationToListedRecipient | hindersOrAttemptsToHinder

def section46_3Fine : OffenderKind → FineRange
  | .naturalPerson => ⟨5000, 1500000⟩
  | .other => ⟨30000, 2000000⟩

inductive Section46_3Ground where
  | contravenesOrder | refusedOrRevokedAuthorization | exceedsSuspendedAuthorization
  | falseOrMisleadingClientInformation | knewOrReasonablyShouldKnowOfFraud
  | unauthorizedDissolutionOrLiquidation | directorAssentOrLiquidatorAgreement

def section46_3ImprisonmentLimitMonths : OffenderKind → Option Nat
  | .naturalPerson => some 18
  | .other => none

def regulatoryPenaltyWithinMaximum (kind : OffenderKind) (proposed : FineRange)
    (imprisonmentMonths : Option Nat) : Prop :=
  proposed.minimumCAD ≤ proposed.maximumCAD ∧
    proposed.maximumCAD ≤ (section46_3Fine kind).maximumCAD ∧
    match imprisonmentMonths, section46_3ImprisonmentLimitMonths kind with
    | none, _ => True
    | some proposedMonths, some limit => proposedMonths ≤ limit
    | some _, none => False

inductive OffenceOrder where
  | first | second | subsequent
  deriving DecidableEq

def fineMultiplier : OffenceOrder → Nat
  | .first => 1
  | .second => 2
  | .subsequent => 3

def scaledFine (base : FineRange) (multiplier : Nat) : FineRange :=
  ⟨base.minimumCAD * multiplier, base.maximumCAD * multiplier⟩

def recidivismLookbackYears (priorMinimumIsSection46_3Minimum : Bool) : Nat :=
  if priorMinimumIsSection46_3Minimum then 5 else 2

def recidivismEscalationAvailable (priorMinimum newMinimum : Nat)
    (qualifyingPriorFinding withinApplicablePeriod prosecutorRequests : Prop) : Prop :=
  qualifyingPriorFinding ∧ withinApplicablePeriod ∧ prosecutorRequests ∧ newMinimum ≤ priorMinimum

def directorOrOfficerFine (naturalPersonFine : FineRange) : FineRange :=
  scaledFine naturalPersonFine 2

def continuingOffenceCount (numberOfDays : Nat) : Nat := numberOfDays

def incursSamePenaltyForAssistance (offenceCommitted helpedOrInduced : Prop) : Prop :=
  offenceCommitted ∧ helpedOrInduced

def agentOffenceAttribution (agentMandataryOrEmployeeCommittedOffence dueDiligenceEstablished : Prop) :
    Prop :=
  agentMandataryOrEmployeeCommittedOffence ∧ ¬ dueDiligenceEstablished

def directorPresumedToHaveCommittedOffence (coveredGroupOrAgentCommittedOffence director
    dueDiligenceEstablished : Prop) : Prop :=
  coveredGroupOrAgentCommittedOffence ∧ director ∧ ¬ dueDiligenceEstablished

def partnerPresumedDirector (partner specialPartner evidenceOfAlternativeManagement : Prop) : Prop :=
  partner ∧ ¬ specialPartner ∧ ¬ evidenceOfAlternativeManagement

inductive AggravatingFactor where
  | intentionalNegligentOrReckless | foreseeableOrWarningsIgnored
  | concealmentOrFailureToMitigate | intendedFinancialAdvantage
  | capableButFailedToPreventOrMitigate

def reasonsRequiredForMinimumFine (aggravatingFactorPresent minimumFineImposed : Prop) : Prop :=
  aggravatingFactorPresent ∧ minimumFineImposed

def supplementaryFineAuthorized (financialBenefit fineCAD : Nat)
    (prosecutorApplicationAccompaniesStatement : Prop) : Prop :=
  prosecutorApplicationAccompaniesStatement ∧ fineCAD ≤ financialBenefit

def inabilityToPayMayBeConsidered (aboveMinimumFineOrPaymentTime assetsAndLiabilitiesProved : Prop) :
    Prop :=
  aboveMinimumFineOrPaymentTime ∧ assetsAndLiabilitiesProved

def authorityMayProsecute (offenceUnderAct : Prop) : Prop := offenceUnderAct

def fineRemittedToAuthority (authorityTookChargeOfProsecution : Prop) : Prop :=
  authorityTookChargeOfProsecution

def penalProceedingTimely (withinThreeYearsOfInvestigationOpening withinFiveYearsOfOffence : Prop) :
    Prop :=
  withinThreeYearsOfInvestigationOpening ∧ withinFiveYearsOfOffence

def investigationCertificateConclusive (secretaryCertificateProduced contraryEvidence : Prop) :
    Prop :=
  secretaryCertificateProduced ∧ ¬ contraryEvidence

inductive FinancialObligation where
  | titleIII | section45_2 | titleVI | section56_1 | other

def obligationPaidFromDepositInsuranceFund : FinancialObligation → Prop
  | .titleIII | .section45_2 | .titleVI => True
  | .section56_1 | .other => False

def paymentCreditedToFund (qualifyingPremium ministerPayment governmentAuthorizes
    conditionsSatisfied : Prop) : Prop :=
  qualifyingPremium ∨ (ministerPayment ∧ governmentAuthorizes ∧ conditionsSatisfied)

def netIncomeAccountBalance (incomeIncludingRealizedGains expensesLossesAndReserves : Int) : Int :=
  incomeIncludingRealizedGains - expensesLossesAndReserves

def advancesAuthorized (insufficientResources governmentAuthorizes termsSatisfied
    advanceNeededForObligationsOrSection40_5 : Prop) : Prop :=
  insufficientResources ∧ governmentAuthorizes ∧ termsSatisfied ∧
    advanceNeededForObligationsOrSection40_5

def commitmentGuaranteeAuthorized (commitmentOfAuthority governmentAuthorizes termsSatisfied : Prop) :
    Prop :=
  commitmentOfAuthority ∧ governmentAuthorizes ∧ termsSatisfied

def fundInvestmentComplies (compliesWithFinancialSectorActSection38_6 : Prop) : Prop :=
  compliesWithFinancialSectorActSection38_6

def ordinaryAdministrationCostShare (minimum allocableCosts institutionIncome aggregateIncome : Rat) :
    Rat :=
  minimum + allocableCosts * (institutionIncome / aggregateIncome)

def externalCooperativeAgreementAuthorized (governmentApproval equivalentStatusForQuebecCooperatives
    quebecDepositsCoveredByEquivalentScheme : Prop) : Prop :=
  governmentApproval ∧ equivalentStatusForQuebecCooperatives ∧ quebecDepositsCoveredByEquivalentScheme

def coordinationAgreementAuthorized (governmentApproval governmentInCanadaOrEligibleBody
    authorityConsidersSchemeEquivalent : Prop) : Prop :=
  governmentApproval ∧ governmentInCanadaOrEligibleBody ∧ authorityConsidersSchemeEquivalent

def coordinationCapCAD : Nat := 100000

inductive ResponsibleMinister where
  | finance
  deriving DecidableEq

def responsibleMinister : ResponsibleMinister := .finance

def historicalRepealScheduleApplies (sectionNumber : Nat)
    (inForceOnDecember31_1977 chapterA_26Commenced : Prop) : Prop :=
  sectionNumber ≠ 54 ∧ sectionNumber ≠ 57 ∧ inForceOnDecember31_1977 ∧ chapterA_26Commenced

end QuebecLaw.DepositProtection.PenalAndFundAdministration
