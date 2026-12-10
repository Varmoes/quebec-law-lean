namespace QuebecLaw.EnvironmentQuality.BiomedicalWasteRecordkeeping

/-- §39. Vehicle compliance uses a classified result under the applicable standards. -/
def vehicleComplianceRequired (coveredOperator vehicleCompliesWithSection39 : Prop) : Prop :=
  coveredOperator → vehicleCompliesWithSection39

/-- §40, first paragraph. Refusal is required if a listed prerequisite fails. -/
def transportMustBeRefused (allListedPrerequisitesSatisfied : Prop) : Prop :=
  ¬ allListedPrerequisitesSatisfied

/-- §43. Transfer during carriage is prohibited in ordinary cases and required
if the statutory exception applies. -/
def transferDutySatisfied (qualifyingBreakdown transferOccurred : Prop) : Prop :=
  qualifyingBreakdown ↔ transferOccurred

/-- §44(3). Notify the Minister without delay on a release during transport. -/
def releaseNotificationComplies (transportRelease ministerNotifiedWithoutDelay : Prop) : Prop :=
  transportRelease → ministerNotifiedWithoutDelay

/-- §45. After unloading, the prescribed compliance duty applies. -/
def unloadingDutySatisfied (unloadingOccurred prescribedDutySatisfied : Prop) : Prop :=
  unloadingOccurred → prescribedDutySatisfied

/-- §56. The guarantee applies to the statutory class unless an alternate
regulatory guarantee is required. -/
def guaranteeRequired (coveredFacility requiredAlternateGuarantee : Prop) : Prop :=
  coveredFacility ∧ ¬ requiredAlternateGuarantee

/-- §57. Scope of the guarantee. The referenced reimbursement cases are classified. -/
def guaranteeCoverageComplies (operatorComplianceCommitment reimbursementSecured : Prop) : Prop :=
  operatorComplianceCommitment ∧ reimbursementSecured

inductive GuaranteeForm where
  | cash
  | certifiedCheque
  | bearerBonds
  | solidarySecurity
  | guaranteePolicy
  | irrevocableCredit
  deriving DecidableEq, Repr

/-- §58. The provider must be the operator or act on its behalf, and the
instrument must meet the requirements applicable to its form. -/
def guaranteeProviderAndInstrumentComply
    (operatorProvided thirdPartyOnBehalf : Prop) (formComplies : GuaranteeForm → Prop)
    (form : GuaranteeForm) : Prop :=
  (operatorProvided ∨ thirdPartyOnBehalf) ∧ formComplies form

/-- §59. A covered deposit stays on deposit through operation; its post-closure
retention does not exceed 12 months. -/
def cashOrBondDepositComplies (throughoutOperation : Prop) (postClosureMonths : Nat) : Prop :=
  throughoutOperation ∧ postClosureMonths ≤ 12

/-- §60. Minimum term and minimum post-expiry claims period. -/
def guaranteeTermAndClaimPeriodComply (termMonths claimPeriodMonths : Nat) : Prop :=
  12 ≤ termMonths ∧ 6 ≤ claimPeriodMonths

/-- §60. Timely renewed guarantee for at least 12 months, or equivalent replacement
in the absence of a renewed guarantee. -/
def renewalOrReplacementComplies (renewed equivalentReplacement : Prop)
    (advanceDays renewalTermMonths : Nat) : Prop :=
  (renewed ∧ 15 ≤ advanceDays ∧ 12 ≤ renewalTermMonths) ∨
    (¬ renewed ∧ equivalentReplacement)

/-- §61. A cancellation or revocation clause requires a notice provision for
the guarantor to inform the Minister at least two months in advance. -/
def cancellationClauseComplies (containsCancellation requiresMinisterNotice : Prop)
    (advanceMonths : Nat) : Prop :=
  containsCancellation → requiresMinisterNotice ∧ 2 ≤ advanceMonths

/-- §64. Notice of a guarantee change must be in writing within 30 days. -/
def guaranteeChangeNoticeComplies (writtenToMinister : Prop) (daysAfterChange : Nat) : Prop :=
  writtenToMinister ∧ daysAfterChange ≤ 30

inductive AdministrativePenaltySection where
  | section64_1 | section64_2 | section64_3 | section64_4
  | section64_5 | section64_6 | section64_7
  deriving DecidableEq, Repr

/-- §§64.1–64.7. Amount in dollars, conditional on independently classified
grounds and exercise of administrative discretion. -/
def administrativePenaltyDollars
    (provision : AdministrativePenaltySection) (naturalPerson : Bool) : Nat :=
  let amounts := match provision with
    | .section64_1 => (250, 1000)
    | .section64_2 => (350, 1500)
    | .section64_3 => (500, 2500)
    | .section64_4 => (750, 3500)
    | .section64_5 => (1000, 5000)
    | .section64_6 => (1500, 7500)
    | .section64_7 => (2000, 10000)
  if naturalPerson then amounts.1 else amounts.2

inductive OffenceSection where
  | section65 | section66 | section66_1 | section66_2
  | section66_3 | section66_4 | section66_5 | section66_6
  deriving DecidableEq, Repr

/-- §§65–66.6. Fine bounds in dollars upon conviction on otherwise established
grounds; for §66.6 the statutory fallback condition must first be met. -/
def offenceFineBounds (provision : OffenceSection) (naturalPerson : Bool) : Nat × Nat :=
  let bounds := match provision with
    | .section65 | .section66_6 => ((1000, 100000), (3000, 600000))
    | .section66 => ((2000, 100000), (6000, 600000))
    | .section66_1 => ((2500, 250000), (7500, 1500000))
    | .section66_2 => ((4000, 250000), (12000, 1500000))
    | .section66_3 => ((5000, 500000), (15000, 3000000))
    | .section66_4 => ((8000, 500000), (24000, 3000000))
    | .section66_5 => ((10000, 1000000), (30000, 6000000))
  if naturalPerson then bounds.1 else bounds.2

/-- §§66.3–66.5. Maximum imprisonment in months where the sentence is available. -/
def maximumImprisonmentMonths (provision : OffenceSection) (naturalPerson : Bool) : Option Nat :=
  if naturalPerson then
    match provision with
    | .section66_3 | .section66_4 => some 18
    | .section66_5 => some 36
    | _ => none
  else none

/-- §66.6. The catch-all penalty applies only to a qualifying other requirement
without another penalty under the Division or Act. -/
def fallbackPenaltyAvailable (otherRequirementContravened otherPenaltyProvided : Prop) : Prop :=
  otherRequirementContravened ∧ ¬ otherPenaltyProvided

end QuebecLaw.EnvironmentQuality.BiomedicalWasteRecordkeeping
