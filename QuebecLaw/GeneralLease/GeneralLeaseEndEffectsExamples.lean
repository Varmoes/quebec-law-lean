import QuebecLaw.GeneralLease.GeneralLeaseEndEffects

namespace QuebecLaw.GeneralLease

example : article1885VisitPeriod .fixedUnderOneYear = .monthBeforeExpiry := rfl
example : article1885VisitPeriod .fixedAtLeastOneYear = .threeMonthsBeforeExpiry := rfl
example : article1885VisitPeriod .indeterminate = .fromResiliationNotice := rfl

example : article1886TerminatesByOperationOfLaw .forcedAlienation = false := rfl

example : article1887Route .indeterminate = .ordinaryResiliationRules := rfl
example : article1887Route (.fixedImmovable true false) =
    .atTwelveMonthsAfterTitleEventWithSixMonthsWrittenNotice := rfl
example : article1887Route (.fixedImmovable false false) = .unavailableUnderArticle1887 := rfl
example : article1887Route (.fixedImmovable true true) = .unavailableUnderArticle1887 := rfl
example : article1887Route .fixedMovable = .oneMonthNotice := rfl

example : article1888Effect .total = .endsWhenExpropriatorMayTakePossession := rfl
example : article1888Effect .partialTaking = .rentReductionOrResiliationDependingOnCircumstances := rfl

example : article1889Remedy .immovable true = some .eviction := rfl
example : article1889Remedy .movable true = some .returnOfProperty := rfl
example : article1889Remedy .immovable false = none := rfl

example : ReturnedPropertyChange.fairWearAndTear.excusedUnderArticle1890 = true := rfl
example : ReturnedPropertyChange.other.excusedUnderArticle1890 = false := rfl
example : article1890ReturnDutySatisfied true [.aging, .superiorForce] = true := rfl
example : article1890ReturnDutySatisfied true [.aging, .other] = false := rfl
example : article1890ReturnDutySatisfied false [] = false := rfl
example : article1890PresumesGoodInitialCondition false = true := rfl
example : article1890PresumesGoodInitialCondition true = false := rfl

example : article1891RemovalEffect .removableWithoutDeterioration = .lesseeMustRemove := rfl
example : article1891RemovalEffect .removalDeterioratesButRestorationPossible =
    .lessorMayPayValueToRetainOrRequireRemovalAndRestoration := rfl
example : article1891RemovalEffect .removalDeterioratesAndRestorationImpossible = .lessorMayRetainWithoutIndemnity := rfl

end QuebecLaw.GeneralLease
