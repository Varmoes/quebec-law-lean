namespace QuebecLaw.GeneralLease

inductive LeasedPropertyKind where
  | movable
  | immovable
  deriving Repr, DecidableEq

inductive LeaseTermKind where
  | fixed
  | indeterminate
  deriving Repr, DecidableEq

/-- Classified elements of a putative lease under the definition in article 1851. -/
structure Article1851ContractFacts where
  agreementExists : Bool
  propertyKind : LeasedPropertyKind
  termKind : LeaseTermKind
  lessorUndertakesToProvideEnjoymentForTerm : Bool
  enjoymentInReturnForRent : Bool
  deriving Repr

def Article1851ContractFacts.meetsLeaseDefinition (facts : Article1851ContractFacts) : Bool :=
  facts.agreementExists && facts.lessorUndertakesToProvideEnjoymentForTerm &&
    facts.enjoymentInReturnForRent

theorem Article1851ContractFacts.meetsLeaseDefinition_iff (facts : Article1851ContractFacts) :
    facts.meetsLeaseDefinition = true ↔
      facts.agreementExists = true ∧ facts.lessorUndertakesToProvideEnjoymentForTerm = true ∧
        facts.enjoymentInReturnForRent = true := by
  simp [meetsLeaseDefinition, and_assoc]

structure Article1852PropertyFacts where
  regulatedRoadVehicleOrOtherMovable : Bool
  enterpriseMovable : Bool
  enterpriseMovableExcludedByRegulation : Bool
  deriving Repr

inductive Article1852LeaseDuration where
  | overOneYear
  | atMostOneYear (canBeExtendedOverOneYearByRenewalOrEquivalentCovenant : Bool)
  | indeterminate
  deriving Repr, DecidableEq

inductive LeaseRightsPublicationRule where
  | required
  | permitted
  | indeterminateDurationNeedsAssessment
  deriving Repr, DecidableEq

/-- The same publication classification applies to the rights and their transfer. -/
def article1852PublicationRule (property : Article1852PropertyFacts)
    (duration : Article1852LeaseDuration) : LeaseRightsPublicationRule :=
  let eligibleMovable := property.regulatedRoadVehicleOrOtherMovable ||
    (property.enterpriseMovable && !property.enterpriseMovableExcludedByRegulation)
  if !eligibleMovable then .permitted
  else
    match duration with
    | .overOneYear | .atMostOneYear true => .required
    | .atMostOneYear false => .permitted
    | .indeterminate => .indeterminateDurationNeedsAssessment

/-- Tests the special rule that qualifying published rights are opposable from the lease date. -/
def article1852OpposableFromLeaseDateUnderSevenDayRule (rule : LeaseRightsPublicationRule)
    (publishedAfterDays : Option Nat) : Bool :=
  match rule, publishedAfterDays with
  | .required, some days => decide (days ≤ 7)
  | _, _ => false

inductive Article1853Presumption where
  | noPresumptionUnderArticle1853
  | loanForUse
  | indeterminateLeaseFromOccupancyAtRentalValue
  deriving Repr, DecidableEq

/-- Tolerated use of a movable and tolerated occupancy of an immovable are distinct. -/
def article1853Presumption (property : LeasedPropertyKind)
    (useOrOccupancyToleratedByOwner : Bool) : Article1853Presumption :=
  if useOrOccupancyToleratedByOwner then
    match property with
    | .movable => .loanForUse
    | .immovable => .indeterminateLeaseFromOccupancyAtRentalValue
  else
    .noPresumptionUnderArticle1853

structure Article1854LessorPerformance where
  deliveredInGoodRepairInAllRespects : Bool
  providedPeaceableEnjoymentThroughoutLease : Bool
  warrantedSuitabilityForLeasedPurpose : Bool
  maintainedForLeasedPurposeThroughoutLease : Bool
  deriving Repr

def Article1854LessorPerformance.checkArticle1854 (facts : Article1854LessorPerformance) : Bool :=
  facts.deliveredInGoodRepairInAllRespects && facts.providedPeaceableEnjoymentThroughoutLease &&
    facts.warrantedSuitabilityForLeasedPurpose && facts.maintainedForLeasedPurposeThroughoutLease

/-- The lessee's article 1855 obligations for the term being assessed. -/
def article1855LesseeComplies (paidAgreedRent usedPropertyWithPrudenceAndDiligence : Bool) :
    Bool :=
  paidAgreedRent && usedPropertyWithPrudenceAndDiligence

/-- Applies to either party's change during the term of the lease. -/
def article1856BarsChange (duringLease changesForm changesDestination : Bool) : Bool :=
  duringLease && (changesForm || changesDestination)

inductive Article1857Action where
  | ascertainCondition
  | carryOutWork
  | visitByProspectiveLesseeOrAcquirer
  deriving Repr, DecidableEq

/-- Checks the scope and reasonable exercise of the lessor's article 1857 right. -/
def article1857MayExercise (property : LeasedPropertyKind) (action : Article1857Action)
    (reasonableExercise : Bool) : Bool :=
  reasonableExercise &&
    match action with
    | .ascertainCondition | .carryOutWork => true
    | .visitByProspectiveLesseeOrAcquirer => property == .immovable

/-- The lessor's warranty in article 1858 concerns disturbances of a legal nature. -/
def article1858WarrantyApplies (disturbanceOfLegalNature : Bool) : Bool :=
  disturbanceOfLegalNature

/-- Whether the notice prerequisite is met for remedies concerning a legal disturbance. -/
def article1858NoticePrerequisiteMet (disturbanceOfLegalNature
    lesseeNotifiedLessorBeforePursuingRemedy : Bool) : Bool :=
  disturbanceOfLegalNature && lesseeNotifiedLessorBeforePursuingRemedy

inductive Article1859ThirdPerson where
  | alsoLesseeOfProperty
  | givenUseOrAccessByLessee
  | otherThirdPerson
  deriving Repr, DecidableEq

inductive Article1859ReparationRule where
  | notRequiredUnderArticle1859
  | mayBeRequired
  deriving Repr, DecidableEq

/-- The reparation rule for a factual disturbance caused by a third party's act or omission. -/
def article1859ReparationRule (thirdPerson : Article1859ThirdPerson) :
    Article1859ReparationRule :=
  match thirdPerson with
  | .alsoLesseeOfProperty | .givenUseOrAccessByLessee => .mayBeRequired
  | .otherThirdPerson => .notRequiredUnderArticle1859

/-- Records the statutory preservation of other remedies if enjoyment was diminished. -/
def article1859PreservesOtherRemedies (enjoymentDiminished : Bool) : Bool :=
  enjoymentDiminished

end QuebecLaw.GeneralLease
