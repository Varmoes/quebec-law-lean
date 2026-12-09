import QuebecLaw.ResidentialLease.DepartureAfterLease

namespace QuebecLaw.ResidentialLease

open Std.Time

example : article1978ClearanceRequired true false = true := rfl
example : article1978ClearanceRequired false true = true := rfl
example : article1978ClearanceRequired false false = false := rfl

example : article1978IsCleared [] = true := by decide
example : article1978IsCleared [.lessor, .lessor] = true := by decide
example : article1978IsCleared [.lessor, .other] = false := by decide

example : article1978RoutesToForgottenPropertyRules true false true = true := rfl
example : article1978RoutesToForgottenPropertyRules false true true = true := rfl
example : article1978RoutesToForgottenPropertyRules false false true = false := rfl
example : article1978RoutesToForgottenPropertyRules true true false = false := rfl

private def proposedDate : PlainDate := .ofYearMonthDayClip 2026 11 30
private def differentDate : PlainDate := .ofYearMonthDayClip 2026 12 1

example : article1978_1CheckAssignmentDate true proposedDate (some proposedDate) =
    .statesDateFixedByLessee := by decide

example : article1978_1CheckAssignmentDate true proposedDate (some differentDate) =
    .missingOrDifferentDate := by decide

example : article1978_1CheckAssignmentDate true proposedDate none =
    .missingOrDifferentDate := by decide

example : article1978_1CheckAssignmentDate false proposedDate none =
    .outsideDwellingLease := by decide

end QuebecLaw.ResidentialLease
