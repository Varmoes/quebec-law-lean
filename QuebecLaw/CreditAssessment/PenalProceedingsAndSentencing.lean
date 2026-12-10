namespace QuebecLaw.CreditAssessment.PenalProceedingsAndSentencing

/-- Sections 91–93 classify the conduct against the applicable request or order. -/
inductive Offence where
  | failureToComply | knowingMisstatementOrAccess | obstructionOrAttempt | orderContravention

def establishesOffence : Offence → Prop → Prop → Prop → Prop
  | .failureToComply, section40Default, _, _ => section40Default
  | .knowingMisstatementOrAccess, knowingProvisionToQualifiedRecipient, _, _ =>
      knowingProvisionToQualifiedRecipient
  | .obstructionOrAttempt, _, hindersProtectedFunction, _ => hindersProtectedFunction
  | .orderContravention, _, _, violatesOrder => violatesOrder

structure FineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq

def baseFine (naturalPerson : Bool) : Offence → FineRange
  | .failureToComply => if naturalPerson then ⟨2500, 25000⟩ else ⟨7500, 75000⟩
  | .knowingMisstatementOrAccess | .obstructionOrAttempt =>
      if naturalPerson then ⟨5000, 50000⟩ else ⟨15000, 150000⟩
  | .orderContravention => if naturalPerson then ⟨5000, 100000⟩ else ⟨30000, 2000000⟩

/-- Section 93 permits a fine, imprisonment up to 18 months, or both for a natural person. -/
def orderPenaltyAllowed (naturalPerson : Bool) (fine : Option Nat) (prisonMonths : Option Nat) :
    Prop :=
  (fine.isSome = true ∨ prisonMonths.isSome = true) ∧
  (∀ dollars, fine = some dollars →
    (baseFine naturalPerson .orderContravention).minimum ≤ dollars ∧
    dollars ≤ (baseFine naturalPerson .orderContravention).maximum) ∧
  (∀ months, prisonMonths = some months → naturalPerson = true ∧ 0 < months ∧ months ≤ 18)

/-- Section 94 permits designation by the maker of the regulation within the statutory cap. -/
def regulationDesignationAllowed (madeByDesignatingAuthorityUnderAct : Prop)
    (naturalPerson : Bool) (range : FineRange) : Prop :=
  madeByDesignatingAuthorityUnderAct ∧ range.minimum ≤ range.maximum ∧
    range.maximum ≤ (baseFine naturalPerson .orderContravention).maximum

/-- Section 95 prior findings are classified against the applicable calendar window. -/
def priorFindingWithinWindow (section93Minimum withinTwoYears withinFiveYears : Prop) : Prop :=
  withinTwoYears ∨ (section93Minimum ∧ withinFiveYears)

def crossOffenceRecidivism (prosecutorRequests qualifyingPriorFinding : Prop)
    (priorBaseMinimum subsequentBaseMinimum : Nat) : Prop :=
  prosecutorRequests ∧ qualifyingPriorFinding ∧ subsequentBaseMinimum ≤ priorBaseMinimum

inductive Recidivism where
  | firstOffence | firstRepeat | furtherRepeat

def repeatClass (priorWasPenalizedAsRepeat : Bool) : Recidivism :=
  if priorWasPenalizedAsRepeat then .furtherRepeat else .firstRepeat

def scaleFine (factor : Nat) (range : FineRange) : FineRange :=
  ⟨factor * range.minimum, factor * range.maximum⟩

def repeatFine (range : FineRange) : Recidivism → FineRange
  | .firstOffence => range
  | .firstRepeat => scaleFine 2 range
  | .furtherRepeat => scaleFine 3 range

inductive PrisonMaximum where
  | eighteenMonths
  | fiveYearsLessOneDay

def repeatPrisonMaximum (base : Option PrisonMaximum) : Recidivism → Option PrisonMaximum
  | .firstOffence => base
  | .firstRepeat | .furtherRepeat => base.map (fun _ => .fiveYearsLessOneDay)

/-- Section 96 doubles the natural-person bounds for a director's or officer's offence. -/
def directorOrOfficerFine (naturalPersonRange : FineRange) : FineRange :=
  scaleFine 2 naturalPersonRange

/-- Section 97 treats each continuing day as a separate offence. -/
def separateContinuingOffences (days : Nat) : Option Nat :=
  if 1 < days then some days else none

/-- Section 98 subjects aid or inducement to the same prescribed penalty. -/
def participationOffence (otherPersonCommitsOffence aidsByActOrOmission inducesByListedMeans :
    Prop) : Prop :=
  otherPersonCommitsOffence ∧ (aidsByActOrOmission ∨ inducesByListedMeans)

def participationFine (underlyingFine : FineRange) : FineRange := underlyingFine

/-- Sections 99 and 100 encode the evidentiary effect subject to proven due diligence. -/
def attributedInPenalProceeding (provedAgentMandataryOrEmployeeOffence dueDiligenceProved :
    Prop) : Prop :=
  provedAgentMandataryOrEmployeeOffence ∧ ¬ dueDiligenceProved

def directorPresumedOffender (director coveredOrganizationOrRepresentativeOffence
    dueDiligenceProved : Prop) : Prop :=
  director ∧ coveredOrganizationOrRepresentativeOffence ∧ ¬ dueDiligenceProved

def partnershipDirectorPresumed (partner specialPartner contraryManagementEvidence : Prop) :
    Prop :=
  partner ∧ ¬ specialPartner ∧ ¬ contraryManagementEvidence

/-- Section 101 lists non-exhaustive factors. The archive editions differ on consideration. -/
structure AggravatingFacts where
  intentionalNegligentOrReckless : Prop
  foreseeableOrWarningsDisregarded : Prop
  concealmentOrNoMitigationAttempt : Prop
  intendedRevenueIncreaseOrExpenseReduction : Prop
  omittedReasonablePreventionOrMitigationDespiteAbility : Prop
  otherFactor : Prop

def aggravatingFactorPresent (facts : AggravatingFacts) : Prop :=
  facts.intentionalNegligentOrReckless ∨ facts.foreseeableOrWarningsDisregarded ∨
    facts.concealmentOrNoMitigationAttempt ∨ facts.intendedRevenueIncreaseOrExpenseReduction ∨
    facts.omittedReasonablePreventionOrMitigationDespiteAbility ∨ facts.otherFactor

def reasonsRequired (facts : AggravatingFacts) (imposesMinimum : Prop) : Prop :=
  aggravatingFactorPresent facts ∧ imposesMinimum

/-- Section 102 allows an additional fine capped by the benefit realized. -/
def benefitFineAllowed (prosecutorApplicationWithStatement : Prop) (fine benefit : Nat) :
    Prop :=
  prosecutorApplicationWithStatement ∧ fine ≤ benefit

/-- Section 103 allows consideration of proven inability for two sentencing decisions. -/
def inabilityMayBeConsidered (inabilityProvedByAssetsAndLiabilities aboveMinimum paymentTime :
    Prop) : Prop :=
  inabilityProvedByAssetsAndLiabilities ∧ (aboveMinimum ∨ paymentTime)

/-- Section 104 combines the short limitation and long stop, with classified calendar facts. -/
def prosecutionWithinTime (prescriptionPeriodStillOpen moreThanFiveYearsSinceOffence : Prop) :
    Prop :=
  prescriptionPeriodStillOpen ∧ ¬ moreThanFiveYearsSinceOffence

def secretaryCertificateConclusive (certifiesRecordOpeningDate contraryEvidence : Prop) : Prop :=
  certifiesRecordOpeningDate ∧ ¬ contraryEvidence

/-- Section 105 authorizes the Authority to institute proceedings under the Act. -/
def authorityMayProsecute (offenceUnderAct : Prop) : Prop := offenceUnderAct

/-- Section 106 makes remittance depend on who took charge of the prosecution. -/
def remitFineToAuthority (courtImposedFine authorityTookCharge : Prop) : Prop :=
  courtImposedFine ∧ authorityTookCharge

end QuebecLaw.CreditAssessment.PenalProceedingsAndSentencing
