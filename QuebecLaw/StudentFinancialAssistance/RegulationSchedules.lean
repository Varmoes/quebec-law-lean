namespace QuebecLaw.StudentFinancialAssistance.RegulationSchedules

/-- Categories in Schedule I. The constructors follow the order of the archived list. -/
inductive EmploymentIncomeCategory where
  | grossEmployment
  | statutoryIncomeReplacement
  | salaryInsuranceIndemnity
  | unemploymentEmploymentOrSimilarGovernmentBenefit
  | federalOfficialLanguageMonitorProgram
  | statutoryLanguageInstructionAssistance
  | pensionPlanAmount
  | collectiveAgreementLeaveRefund
  | enterpriseOrSelfEmployment
  | statutoryRetirementOrDisabilityPayment
  deriving DecidableEq, Repr

/-- Historical employment-income windows in Schedule I. The date is a verified YYYYMMDD value. -/
def coveredHealthEmploymentWindow (allocationYearBeginning earnedOn : Nat) : Prop :=
  (allocationYearBeginning = 2020 ∧ 20200313 ≤ earnedOn ∧ earnedOn ≤ 20200831) ∨
    (allocationYearBeginning = 2021 ∧ 20210101 ≤ earnedOn ∧ earnedOn ≤ 20210531)

/-- The election and historical health-employment exclusions apply specifically to item 1. -/
def isEmploymentIncome (category : EmploymentIncomeCategory)
    (allocationYearBeginning earnedOn : Nat)
    (inCalendarYearEndingInAllocationYear earnedAsEnumeratorOrPollingOfficer
      earnedAsCandidateRepresentativeWithPowerOfAttorney employedByListedHealthBody
      verifiedArchivedRegulationApplies : Prop) : Prop :=
  verifiedArchivedRegulationApplies ∧ inCalendarYearEndingInAllocationYear ∧
    (category = .grossEmployment →
      ¬ earnedAsEnumeratorOrPollingOfficer ∧
      ¬ earnedAsCandidateRepresentativeWithPowerOfAttorney ∧
      ¬ (employedByListedHealthBody ∧ coveredHealthEmploymentWindow allocationYearBeginning earnedOn))

/-- Schedule II excludes these four kinds of public allowance. -/
inductive GovernmentAllowanceKind where
  | individualAndFamilyAssistance
  | quebecFamilyAllowance
  | canadaDisabilityBenefit
  | canadaChildBenefit
  | other
  deriving DecidableEq, Repr

/-- Active Schedule II categories. Support is evaluated separately in cents. -/
inductive OtherIncomeCategory where
  | statutoryDeathPension
  | listedStatutoryChildOrSurvivorBenefit
  | successionTrustOrGiftIncome
  | governmentAllowance (kind : GovernmentAllowanceKind)
  | qualifyingMonetaryOrMonetizableSeparationBenefit
  | investmentIncome
  | mandatoryTuitionExemption
  deriving DecidableEq, Repr

def isOtherIncome (category : OtherIncomeCategory)
    (inCalendarYearEndingInAllocationYear verifiedArchivedRegulationApplies : Prop) : Prop :=
  verifiedArchivedRegulationApplies ∧ inCalendarYearEndingInAllocationYear ∧
    (∀ kind, category = .governmentAllowance kind → kind = .other)

/-- Schedule II item 6. The exemption is $6,000 multiplied by at least one child unit. -/
def supportExemptionCents (numberOfChildren : Nat) : Nat :=
  600000 * max 1 numberOfChildren

/-- An exact amount in cents, where the support payment is verified as covered by item 6. -/
def countedSupportAmount (amountReceivedCents numberOfChildren countedCents : Nat)
    (coveredSupportForStudentOrChild verifiedArchivedRegulationApplies : Prop) : Prop :=
  verifiedArchivedRegulationApplies ∧ coveredSupportForStudentOrChild ∧
    countedCents = amountReceivedCents - supportExemptionCents numberOfChildren

inductive ContributorKind where
  | parentsLivingTogether
  | parentWithoutSpouseOrSponsor
  | spouse
  deriving DecidableEq, Repr

/-- Schedule III uses the same offsets, base amounts and marginal rates for all three tables. -/
def zeroContributionIncomeCeiling : ContributorKind → Nat
  | .parentsLivingTogether => 75000
  | .parentWithoutSpouseOrSponsor => 65000
  | .spouse => 63000

/-- Input is assessed whole-dollar income. Output is the exact contribution in cents. -/
def contributionCents (kind : ContributorKind) (assessedIncomeDollars : Nat) : Nat :=
  let excess := assessedIncomeDollars - zeroContributionIncomeCeiling kind
  if excess ≤ 27000 then
    19 * excess
  else if excess ≤ 37000 then
    513000 + 29 * (excess - 27000)
  else if excess ≤ 50000 then
    803000 + 39 * (excess - 37000)
  else
    1310000 + 49 * (excess - 50000)

def contributionMatchesSchedule (kind : ContributorKind)
    (assessedIncomeDollars proposedContributionCents : Nat)
    (verifiedArchivedRegulationApplies : Prop) : Prop :=
  verifiedArchivedRegulationApplies ∧
    proposedContributionCents = contributionCents kind assessedIncomeDollars

end QuebecLaw.StudentFinancialAssistance.RegulationSchedules
