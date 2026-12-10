import QuebecLaw.PublicEducation.SchoolTaxYield2009

namespace QuebecLaw.PublicEducation.SchoolTaxYield2009

open Std.Internal (Rat mkRat)

example : historicalRegulationApplies 2009 20100625 True :=
  ⟨True.intro, rfl, by decide⟩

example : ¬ historicalRegulationApplies 2009 20100626 True :=
  fun h => (by decide : ¬ 20100626 < 20100626) h.2.2

example : perStudentAmountCents (mkRat 9999 10) = 98923 := by decide

example : perStudentAmountCents 1000 = 76097 := by decide

example : baseAmountCents = 22828400 := rfl

example : archivedAdultEducationRows.length = 69 := rfl

example : adultEducationTenthsOfFTE .french 811000 = some 82 := by decide
example : adultEducationTenthsOfFTE .english 811000 = some 482 := by decide

example : weightedAdultEducationCount .french 811000 = some (mkRat 1968 100) := by decide

example : weightedAdultEducationCount .english 811000 = some (mkRat 11568 100) := by decide

example : enrolmentDecline ⟨100, 110⟩ = 0 := by decide

example : declineAdjustment ⟨100, 90⟩ ⟨50, 39⟩ ⟨50, 50⟩ = mkRat 9555 1000 := by decide

example : ¬ dayCareStudentEligible 2 3 True True True :=
  fun h => (by decide : ¬ 3 ≤ 2) h.2.2.2.1

end QuebecLaw.PublicEducation.SchoolTaxYield2009
