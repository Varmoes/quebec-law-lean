import QuebecLaw.Obligations.InsuranceClassification

namespace QuebecLaw.Obligations

inductive Article2415Particular where
  | insuredNameOrMeansOfIdentification
  | premiumPaymentTimeLimits
  | profitParticipationRights
  | surrenderValueMethod
  | surrenderValueTable
  | surrenderValueRights
  | policyAdvanceRights
  | reinstatementConditions
  | conversionRights
  | paymentTermsForSumsDue
  | benefitPaymentPeriod
  deriving Repr, DecidableEq

structure Article2415PolicyFacts where
  generalPolicyParticularsMet : Bool
  applicableParticulars : List Article2415Particular
  particularsStated : List Article2415Particular
  deriving Repr

/-- Applicability of particular disclosures and the general policy rule are supplied facts. -/
def Article2415PolicyFacts.checkParticulars (facts : Article2415PolicyFacts) : Bool :=
  facts.generalPolicyParticularsMet &&
    facts.applicableParticulars.all (fun particular => facts.particularsStated.contains particular)

structure Article2416PolicyFacts where
  natureOfCoverageExpressAndClearlyLegible : Bool
  coversDisability : Bool
  disabilityPaymentTermsExpressAndClearlyLegible : Bool
  disabilityNatureAndExtentExpressAndClearlyLegible : Bool
  disabilityNatureAndExtentClearlyIndicated : Bool
  deriving Repr

def Article2416PolicyFacts.checkParticulars (facts : Article2416PolicyFacts) : Bool :=
  facts.natureOfCoverageExpressAndClearlyLegible &&
    (!facts.coversDisability || (facts.disabilityPaymentTermsExpressAndClearlyLegible &&
      facts.disabilityNatureAndExtentExpressAndClearlyLegible &&
      facts.disabilityNatureAndExtentClearlyIndicated))

def Article2416PolicyFacts.usualOccupationDisabilityStandardApplies
    (facts : Article2416PolicyFacts) : Bool :=
  facts.coversDisability && !facts.disabilityNatureAndExtentClearlyIndicated

inductive Article2417Disclosure where
  | ailmentDisclosedInApplication
  | ailmentNotDisclosedInApplication
  deriving Repr, DecidableEq

inductive Article2417Clause where
  | refersToAilmentByName
  | generalClause
  | other
  deriving Repr, DecidableEq

/-- Checks the bar specific to a disease or ailment under accident or sickness insurance. -/
def article2417BarsRestriction (disclosure : Article2417Disclosure) (clause : Article2417Clause)
    (fraud ailmentManifestedInFirstTwoYears : Bool) : Bool :=
  !fraud &&
    match disclosure with
    | .ailmentDisclosedInApplication => clause != .refersToAilmentByName
    | .ailmentNotDisclosedInApplication =>
      clause == .generalClause && !ailmentManifestedInFirstTwoYears

/-- The required interest is assessed at formation for the client and at assignment for the assignee. -/
def article2418ContractOrAssignmentNull (kind : PersonsInsuranceKind)
    (hasRequiredInsurableInterestAtRelevantTime insuredConsentedInWriting : Bool) : Bool :=
  kind == .individual && !hasRequiredInsurableInterestAtRelevantTime && !insuredConsentedInWriting

inductive Article2419InsurableInterestSubject where
  | self
  | spouse
  | ownDescendant
  | spousesDescendant
  | contributesToSupportOrEducation
  | subordinateOrStaff
  | lifeAndHealthOfPecuniaryOrMoralInterest
  | outsideListedCategories
  deriving Repr, DecidableEq

def Article2419InsurableInterestSubject.hasInsurableInterest
    (subject : Article2419InsurableInterestSubject) : Bool :=
  subject != .outsideListedCategories

inductive Article2420Adjustment where
  | sumInsuredAdjusted (numerator denominator : Nat)
  | premiumAdjustedToTrueAgeRates (premium : Nat)
  deriving Repr, DecidableEq

/--
Computes the adjustment for a classified age misrepresentation, which alone
does not nullify the insurance. The sum route returns an exact fraction in the original unit. A zero required premium
leaves that route unevaluated. Article 2421's separate life insurance rule is
assessed independently.
-/
def article2420Adjustment (kind : PersonsInsurancePrincipalContract)
    (ageMisrepresented insurerElectsPremiumAdjustment : Bool)
    (sumInsured premiumCollected premiumRequiredAtTrueAge : Nat) : Option Article2420Adjustment :=
  if !ageMisrepresented then none
  else if kind == .accidentOrSickness && insurerElectsPremiumAdjustment then
    some (.premiumAdjustedToTrueAgeRates premiumRequiredAtTrueAge)
  else if premiumRequiredAtTrueAge == 0 then none
  else some (.sumInsuredAdjusted (sumInsured * premiumCollected) premiumRequiredAtTrueAge)

inductive Article2421AgePosition where
  | belowMinimum
  | withinRateBounds
  | aboveMaximum
  deriving Repr, DecidableEq

inductive Article2421RateWording where
  | outOfBounds
  | exceedsUpperLimit
  deriving Repr, DecidableEq

/--
Whether the life insurer may seek annulment under the supplied interpretation
of the rate-limit wording. Position is at formation. The three-year period
and continued lifetime are supplied calendar and fact classifications.
-/
def article2421MaySeekLifeInsuranceAnnulment (wording : Article2421RateWording)
    (agePosition : Article2421AgePosition)
    (appliesWithinThreeYearsOfFormation insuredStillAlive : Bool)
    (daysSinceInsurerLearnedOfError : Nat) : Bool :=
  let qualifyingPosition := match wording, agePosition with
    | _, .aboveMaximum | .outOfBounds, .belowMinimum => true
    | _, _ => false
  qualifyingPosition && appliesWithinThreeYearsOfFormation && insuredStillAlive &&
    decide (daysSinceInsurerLearnedOfError ≤ 60)

inductive Article2422Boundary where
  | commencement
  | termination
  deriving Repr, DecidableEq

def article2422TrueAgeDeterminesBoundary (kind : PersonsInsurancePrincipalContract)
    (boundary : Article2422Boundary)
    (dependsOnSpecifiedAge misrepresentationDiscoveredBeforeDeath : Bool) : Bool :=
  dependsOnSpecifiedAge &&
    match kind, boundary with
    | .accidentOrSickness, _ => true
    | .life, .termination => misrepresentationDiscoveredBeforeDeath
    | _, _ => false

inductive Article2423MisstatementSubject where
  | age
  | risk
  | other
  deriving Repr, DecidableEq

/-- Limits the effect of a participant's group insurance misstatement to its subject. -/
def article2423WithinPermittedEffectScope (misrepresentationOrConcealmentByParticipant
    personIsSubjectOfMisrepresentationOrConcealment : Bool)
    (subject : Article2423MisstatementSubject) : Bool :=
  misrepresentationOrConcealmentByParticipant && personIsSubjectOfMisrepresentationOrConcealment &&
    (subject != .other)

/-- Tests the statutory bar only; failure of the bar does not establish annulment or reduction. -/
def article2424BarsAnnulmentOrReduction (misrepresentedOrConcealedRisk fraud
    insuranceInForceAtLeastTwoYears disabilityInsurance
    disabilityBeganInFirstTwoYears : Bool) : Bool :=
  misrepresentedOrConcealedRisk && !fraud && insuranceInForceAtLeastTwoYears &&
    !(disabilityInsurance && disabilityBeganInFirstTwoYears)

theorem article2424_noBarForDisabilityBeginningInFirstTwoYears (misstatement fraud duration : Bool) :
    article2424BarsAnnulmentOrReduction misstatement fraud duration true true = false := by
  simp [article2424BarsAnnulmentOrReduction]

end QuebecLaw.Obligations
