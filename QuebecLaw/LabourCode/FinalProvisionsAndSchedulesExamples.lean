import QuebecLaw.LabourCode.FinalProvisionsAndSchedules

namespace QuebecLaw.LabourCode

example : section151_1IsHoliday { month := 7, dayOfMonth := 2, weekday := .monday } = true := rfl
example : section151_1IsHoliday { month := 7, dayOfMonth := 2, weekday := .tuesday } = false := rfl
example : section151_1IsHoliday { month := 10, dayOfMonth := 8, weekday := .monday } = true := rfl
example : section151_1IsHoliday { month := 9, dayOfMonth := 8, weekday := .monday } = false := rfl
example : section151_2Deadline 5 true (some 7) = some 7 := rfl
example : section151_3PeriodDayIsHoliday { month := 5, dayOfMonth := 24, weekday := .saturday } =
    true := rfl

private def sampleCalendar : List Section151_1CalendarDay :=
  [{ month := 5, dayOfMonth := 24, weekday := .saturday },
   { month := 5, dayOfMonth := 25, weekday := .sunday },
   { month := 5, dayOfMonth := 26, weekday := .monday },
   { month := 5, dayOfMonth := 27, weekday := .tuesday }]

example : section151_3And4DeadlineOffset 2 false sampleCalendar = some 3 := rfl
example : section151_3And4DeadlineOffset 2 true sampleCalendar = some 4 := rfl
example : section151_3And4DeadlineOffset 3 true sampleCalendar = none := rfl
example : section151_4ExcludesHolidays true 10 = true := rfl
example : section151_4ExcludesHolidays true 11 = false := rfl
example : section152EvidenceBarApplies true .discoverInformerIdentity = true := rfl
example : section152EvidenceBarApplies false
    .showInvestigationOrProsecutionBasedOnInformerInformation = false := rfl
example : section152_1CodeAdministrator = .ministerOfLabour := rfl
example : repealScheduleRepealApplies true true 136 none = true := rfl
example : repealScheduleRepealApplies true true 136 (some 'a') = false := rfl
example : repealScheduleRepealApplies true true 140 none = false := rfl
example : repealScheduleRepealApplies true true 140 (some 'c') = false := rfl
example : repealScheduleRepealApplies true true 140 (some 'd') = true := rfl

end QuebecLaw.LabourCode
