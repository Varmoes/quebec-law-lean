import QuebecLaw.ResidentialLease.LowRentalContinuation

namespace QuebecLaw.ResidentialLease

example : article1988MayApply true true .differentConditions = true := rfl
example : article1988MayApply true true .wouldNotAllocate = true := rfl
example : article1988MayApply true true .sameConditions = false := rfl
example : article1988MayApply false true .wouldNotAllocate = false := rfl
example : article1988MayApply true false .wouldNotAllocate = false := rfl

example : article1989MayRequestReentry true = true := rfl
example : article1989MayRequestReentry false = false := rfl
example : ReentryDecision.refused.article1989ContestAnchor = some .noticeOfRefusalReceived := rfl
example : ReentryDecision.enteredForWrongCategory.article1989ContestAnchor =
    some .allocationOfDwelling := rfl
example : ReentryDecision.enteredForEntitledCategory.article1989ContestAnchor = none := rfl

example : article1990MayRelocate true true true = true := rfl
example : article1990MayRelocate false true true = false := rfl
example : article1990MayRelocate true false true = false := rfl
example : article1990MayRelocate true true false = false := rfl
example : article1990MaySeekReviewWithinMonth true true = true := rfl
example : article1990MaySeekReviewWithinMonth true false = false := rfl
example : article1990MaySeekReviewWithinMonth false true = false := rfl

end QuebecLaw.ResidentialLease
