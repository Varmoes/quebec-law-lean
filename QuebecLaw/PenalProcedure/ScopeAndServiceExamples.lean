import QuebecLaw.PenalProcedure.ScopeAndService

namespace QuebecLaw.PenalProcedure.ScopeAndService

example : ¬ codeApplies True True True := by
  unfold codeApplies
  decide

example : ¬ prosecutionNotBarredByMinimumAge 13 := by
  unfold prosecutionNotBarredByMinimumAge
  decide

example : youthFacilityRuleSatisfied True False 17 20 := by
  unfold youthFacilityRuleSatisfied
  decide

example : contributionDollars true false 50000 = some 75 := rfl
example : contributionDollars true false 50200 = some 126 := rfl
example : contributionDollars true true 50200 = none := rfl

example : ¬ publicInterestActionAvailable True True True (.stay False) := by
  unfold publicInterestActionAvailable
  decide

example : ¬ countWithdrawalAllowed False True False := by
  unfold countWithdrawalAllowed
  decide

example : ¬ technologyServiceAvailable True True False False False := by
  unfold technologyServiceAvailable
  decide

example : technologyServiceNextWorkingDay False True False := by
  unfold technologyServiceNextWorkingDay
  decide

end QuebecLaw.PenalProcedure.ScopeAndService
