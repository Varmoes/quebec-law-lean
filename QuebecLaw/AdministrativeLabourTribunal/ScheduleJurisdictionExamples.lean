import QuebecLaw.AdministrativeLabourTribunal.ScheduleJurisdiction

namespace QuebecLaw.AdministrativeLabourTribunal.ScheduleJurisdiction

example : scheduleProceedings.length = 31 := by decide
example : 15 ∉ scheduleProceedings.map Prod.fst := by decide
example : 25 ∉ scheduleProceedings.map Prod.fst := by decide
example : 27 ∉ scheduleProceedings.map Prod.fst := by decide
example : inSchedule ⟨"N-1.1", "123.4", []⟩ = true := by decide
example : inSchedule ⟨"C-35", "48", ["g", "4"]⟩ = true := by decide
example : inSchedule ⟨"C-35", "48", ["g", "3"]⟩ = false := by decide
example : inSchedule ⟨"C-27.1", "678.0.2.6", []⟩ = false := by decide
example : inSchedule ⟨"E-12.001", "104", ["1"]⟩ = true := by decide
example : proceedingUnderScheduleText true true ⟨"C-27", "111.33", []⟩ = false := by decide
example : proceedingUnderScheduleText true false ⟨"C-27", "20", []⟩ = true := by decide

end QuebecLaw.AdministrativeLabourTribunal.ScheduleJurisdiction
