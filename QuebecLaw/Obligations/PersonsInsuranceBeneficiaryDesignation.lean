namespace QuebecLaw.Obligations

inductive Article2445ProceedsPayee where
  | policyholder
  | participant
  | specifiedBeneficiary
  | bearer
  deriving Repr, DecidableEq

def Article2445ProceedsPayee.allowedUnderArticle2445 (payee : Article2445ProceedsPayee) : Bool :=
  payee != .bearer

/-- Eligible policyholders can designate one or more successors and their order. -/
def article2445MayDesignateSubrogatedPolicyholder (individualInsurance insuredLifeIsThirdPersons :
    Bool) : Bool :=
  individualInsurance && insuredLifeIsThirdPersons

inductive Article2446DesignationForm where
  | inPolicy
  | inOtherWriting
  | inWill
  | unwritten
  deriving Repr, DecidableEq

def Article2446DesignationForm.sufficientForm (form : Article2446DesignationForm) : Bool :=
  form != .unwritten

inductive Article2447PersonAtExigibility where
  | exists
  | conceivedButUnborn (bornAlive viable qualityRecognized : Bool)
  | neither
  deriving Repr

def Article2447PersonAtExigibility.satisfiesExistenceRule
    (person : Article2447PersonAtExigibility) : Bool :=
  match person with
  | .exists => true
  | .conceivedButUnborn alive viable quality => alive && viable && quality
  | .neither => false

inductive Article2447DesignatedRole where
  | beneficiary
  | subrogatedPolicyholder
  deriving Repr, DecidableEq

inductive Article2447PresumedExistenceAnchor where
  | insuredSumBecomesPayable
  | precedingPolicyholderDies
  deriving Repr, DecidableEq

def Article2447DesignatedRole.presumedExistenceAnchor (role : Article2447DesignatedRole) :
    Article2447PresumedExistenceAnchor :=
  match role with
  | .beneficiary => .insuredSumBecomesPayable
  | .subrogatedPolicyholder => .precedingPolicyholderDies

inductive Article2448Survivorship where
  | insuredSurvivedBeneficiary
  | beneficiarySurvivedInsured
  | precedingPolicyholderSurvivedSuccessor
  | noPresumptionUnderModelledBranch
  deriving Repr, DecidableEq

/-- Applies to simultaneous or unorderable deaths of the insured and beneficiary. -/
def article2448InsuredAndBeneficiary (simultaneousOrUnorderableDeaths
    insuredIntestateWithNoHeirWithinDegrees : Bool) : Article2448Survivorship :=
  if simultaneousOrUnorderableDeaths then
    if insuredIntestateWithNoHeirWithinDegrees then .beneficiarySurvivedInsured
    else .insuredSurvivedBeneficiary
  else .noPresumptionUnderModelledBranch

def article2448SuccessivePolicyholders (simultaneousOrUnorderableDeaths : Bool) :
    Article2448Survivorship :=
  if simultaneousOrUnorderableDeaths then .precedingPolicyholderSurvivedSuccessor
  else .noPresumptionUnderModelledBranch

inductive Article2449DesignationClass where
  | marriedOrCivilUnionSpouseByNonTestamentaryWriting
  | otherBeneficiary
  | subrogatedPolicyholder
  deriving Repr, DecidableEq

/-- The contrary stipulation must already be valid in the applicable instrument. -/
def Article2449DesignationClass.revocableAfterInsurerReceipt
    (designation : Article2449DesignationClass) (validContraryStipulation : Bool) : Bool :=
  match designation with
  | .marriedOrCivilUnionSpouseByNonTestamentaryWriting => validContraryStipulation
  | .otherBeneficiary => !validContraryStipulation
  | .subrogatedPolicyholder => true

/-- Where permitted, an express or implicit revocation must result from writing. -/
def article2449RevocationFormSufficient (revocationPermitted resultsFromWriting : Bool) :
    Bool :=
  revocationPermitted && resultsFromWriting

/-- A defect of will form alone does not invalidate the clause; revocation of the will does. -/
def article2450ClauseSurvivesWillIssue (willRevoked : Bool) : Bool :=
  !willRevoked

inductive Article2450CompetingAct where
  | subsequentDesignationOrRevocation
  | earlierDesignation
  | none
  deriving Repr, DecidableEq

/-- The priority issue assumes the clause and competed acts are otherwise valid. -/
def article2450TestamentaryClausePrevails (competing : Article2450CompetingAct)
    (willRefersToPolicyOrIntentManifest : Bool) : Bool :=
  match competing with
  | .subsequentDesignationOrRevocation => false
  | .earlierDesignation => willRefersToPolicyOrIntentManifest
  | .none => true

/-- Article 2451 overrides the wording of a beneficiary designation before insurer receipt. -/
def article2451BeneficiaryDesignationStillRevocable (insurerReceivedDesignation
    otherwiseRevocable : Bool) : Bool :=
  !insurerReceivedDesignation || otherwiseRevocable

def article2452DesignationOrRevocationOpposable (receivedByInsurer : Bool) : Bool :=
  receivedByInsurer

/-- Applies to separate, nonsimultaneous irrevocable beneficiary designations. -/
def article2452ReceivedEarlierHasPriority (firstReceiptDay secondReceiptDay : Int) : Bool :=
  decide (firstReceiptDay < secondReceiptDay)

def article2452InsurerDischargedByPayment (goodFaith paidLastKnownEntitledPerson
    paymentCompliedWithReceiptAndPriorityRules : Bool) : Bool :=
  goodFaith && paidLastKnownEntitledPerson && paymentCompliedWithReceiptAndPriorityRules

/-- Beneficiaries and subrogated policyholders are creditors of the insurer. -/
def article2453InsurerMayAssertNullityOrForfeiture
    (groundAvailableAgainstPolicyholderOrParticipant : Bool) : Bool :=
  groundAvailableAgainstPolicyholderOrParticipant

/-- Irrevocable beneficiary status does not change the default entitlement. -/
def article2454PolicyholderEntitledToBenefits (contractProvidesOtherwise : Bool) : Bool :=
  !contractProvidesOtherwise

/-- Allocates benefits to a due premium under the default rule, using a common unit. -/
def article2454DefaultBenefitsAppliedToDuePremium (benefits premiumDue : Nat)
    (contractProvidesOtherwise : Bool) : Nat :=
  if contractProvidesOtherwise then 0 else min benefits premiumDue

theorem article2454_allocationLeDuePremium (benefits premium : Nat) (contrary : Bool) :
    article2454DefaultBenefitsAppliedToDuePremium benefits premium contrary ≤ premium := by
  unfold article2454DefaultBenefitsAppliedToDuePremium
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

end QuebecLaw.Obligations
