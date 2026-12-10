import QuebecLaw.PublicProsecutions.Schedules

namespace QuebecLaw.PublicProsecutions.Schedules

private def deputyOath : Oath := ⟨.deputyDirector, true, true, true, true, true, true, true, true⟩

example : matchesSchedule deputyOath 1 = true := by decide
example : matchesSchedule deputyOath 2 = false := by decide
example : matchesSchedule { deputyOath with office := .prosecutingAttorney } 2 = true := by decide
example : matchesSchedule { deputyOath with signed := false } 1 = false := by decide
example : firstConsolidationRepeal true true (.paragraph 95 2) = false := by decide
example : firstConsolidationRepeal true false (.sectionNumber 94) = false := by decide
example : january2007Selection (.sectionNumber 3) = true := by decide
example : august2008Selection (.sectionNumber 90) = false := by decide
example : august2008Selection (.paragraph 90 3) = true := by decide
example : updateRepeal (august2008Selection (.schedule 2)) true false = false := by decide

end QuebecLaw.PublicProsecutions.Schedules
