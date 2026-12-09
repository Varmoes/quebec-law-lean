import QuebecLaw.GeneralLease.GeneralLeaseFormation

namespace QuebecLaw.GeneralLease

inductive ImmovableLeaseTermForVisits where
  | fixedUnderOneYear
  | fixedAtLeastOneYear
  | indeterminate
  deriving Repr, DecidableEq

inductive LeasingVisitPeriod where
  | monthBeforeExpiry
  | threeMonthsBeforeExpiry
  | fromResiliationNotice
  deriving Repr, DecidableEq

/-- The general lease period for visits and posting signs for leasing purposes. -/
def article1885VisitPeriod (term : ImmovableLeaseTermForVisits) : LeasingVisitPeriod :=
  match term with
  | .fixedUnderOneYear => .monthBeforeExpiry
  | .fixedAtLeastOneYear => .threeMonthsBeforeExpiry
  | .indeterminate => .fromResiliationNotice

inductive LessorTitleEvent where
  | voluntaryAlienation
  | forcedAlienation
  | extinctionOfTitle
  deriving Repr, DecidableEq

def article1886TerminatesByOperationOfLaw (_event : LessorTitleEvent) : Bool := false

inductive AcquiredLeaseCategory where
  | indeterminate
  | fixedImmovable (moreThanTwelveMonthsRemain : Bool) (leaseRegisteredBeforeTitleActRegistration : Bool)
  | fixedMovable
  deriving Repr, DecidableEq

inductive AcquirerResiliationRoute where
  | ordinaryResiliationRules
  | atTwelveMonthsAfterTitleEventWithSixMonthsWrittenNotice
  | oneMonthNotice
  | unavailableUnderArticle1887
  deriving Repr, DecidableEq

/--
The general rule for an acquirer or beneficiary of a change of title.
For dwelling leases, assess the special rule in article 1937 instead.
-/
def article1887Route (category : AcquiredLeaseCategory) : AcquirerResiliationRoute :=
  match category with
  | .indeterminate => .ordinaryResiliationRules
  | .fixedImmovable true false => .atTwelveMonthsAfterTitleEventWithSixMonthsWrittenNotice
  | .fixedImmovable _ _ => .unavailableUnderArticle1887
  | .fixedMovable => .oneMonthNotice

theorem article1887_registrationBarsFixedImmovableResiliation (moreThanTwelveMonths : Bool) :
    article1887Route (.fixedImmovable moreThanTwelveMonths true) =
      .unavailableUnderArticle1887 := by
  cases moreThanTwelveMonths <;> rfl

inductive ExpropriationExtent where
  | total
  | partialTaking
  deriving Repr, DecidableEq

inductive Article1888Effect where
  | endsWhenExpropriatorMayTakePossession
  | rentReductionOrResiliationDependingOnCircumstances
  deriving Repr, DecidableEq

def article1888Effect (extent : ExpropriationExtent) : Article1888Effect :=
  match extent with
  | .total => .endsWhenExpropriatorMayTakePossession
  | .partialTaking => .rentReductionOrResiliationDependingOnCircumstances

inductive Article1889Remedy where
  | eviction
  | returnOfProperty
  deriving Repr, DecidableEq

def article1889Remedy (kind : LeasedPropertyKind)
    (lesseeHasRetainedPropertyBeyondApplicableDate : Bool) : Option Article1889Remedy :=
  if lesseeHasRetainedPropertyBeyondApplicableDate then
    match kind with
    | .immovable => some .eviction
    | .movable => some .returnOfProperty
  else
    none

inductive ReturnedPropertyChange where
  | aging
  | fairWearAndTear
  | superiorForce
  | other
  deriving Repr, DecidableEq

def ReturnedPropertyChange.excusedUnderArticle1890 (change : ReturnedPropertyChange) : Bool :=
  match change with
  | .aging | .fairWearAndTear | .superiorForce => true
  | .other => false

/-- Assumes the lease ended and the list contains all deviations from the initial condition. -/
def article1890ReturnDutySatisfied (returnedProperty : Bool)
    (changes : List ReturnedPropertyChange) : Bool :=
  returnedProperty && changes.all ReturnedPropertyChange.excusedUnderArticle1890

def article1890PresumesGoodInitialCondition (initialConditionEstablished : Bool) : Bool :=
  !initialConditionEstablished

inductive LesseeAdditionRemovalFacts where
  | removableWithoutDeterioration
  | removalDeterioratesButRestorationPossible
  | removalDeterioratesAndRestorationImpossible
  deriving Repr, DecidableEq

inductive Article1891RemovalEffect where
  | lesseeMustRemove
  | lessorMayPayValueToRetainOrRequireRemovalAndRestoration
  | lessorMayRetainWithoutIndemnity
  deriving Repr, DecidableEq

/-- The applicable rule for constructions, works or plantations made by the lessee. -/
def article1891RemovalEffect (facts : LesseeAdditionRemovalFacts) : Article1891RemovalEffect :=
  match facts with
  | .removableWithoutDeterioration => .lesseeMustRemove
  | .removalDeterioratesButRestorationPossible =>
    .lessorMayPayValueToRetainOrRequireRemovalAndRestoration
  | .removalDeterioratesAndRestorationImpossible => .lessorMayRetainWithoutIndemnity

end QuebecLaw.GeneralLease
