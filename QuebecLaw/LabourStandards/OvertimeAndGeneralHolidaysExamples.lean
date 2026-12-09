import QuebecLaw.LabourStandards.OvertimeAndGeneralHolidays

namespace QuebecLaw.LabourStandards

example : leaveCountsForOvertime .annualLeave = true := by decide
example : periodDeemedWork (.employerGrantedBreak true) = false := by decide
example : reportingPayIndemnity true false false false 179 20 75 = some 75 := by decide
example : reportingPayIndemnity true false false false 180 20 40 = none := by decide
example : reportingPayIndemnity true false true false 30 20 0 = none := by decide
example : exceedsDailyWorkRefusalLimit false 120 840 = false := by decide
example : exceedsDailyWorkRefusalLimit false 120 841 = true := by decide
example : exceedsDailyWorkRefusalLimit true 300 720 = false := by decide
example : exceedsWeeklyWorkRefusalLimit true false 3601 = true := by decide
example : workRefusalForShortNotice false false true 1 = false := by decide
example : mayRefuseWorkUnder59_0_1 true false false true false false false = false := by decide
example : generalHolidaysDivisionExcluded false true 7 8 8 = true := by decide
example : generalHolidaysDivisionExcluded false true 7 8 7 = false := by decide
example : isStatutoryGeneralHoliday .goodFriday true .july2 = true := by decide
example : isStatutoryGeneralHoliday .goodFriday false .easterMonday = false := by decide
example : generalHolidayIndemnity true 2500 7200 = ⟨7200, 60⟩ := by decide
example : workedHolidayCompensatoryDayTimely 22 none = false := by decide
example : workedHolidayCompensatoryDayTimely 22 (some 28) = true := by decide
example : workedHolidayEntitlementMet false true false false = false := by decide
example : leaveOrOffScheduleHolidayEntitlementMet false true false true = true := by decide
example : satisfiesHolidayAttendanceCondition .absenceWithValidCause .present = true := by decide
example : satisfiesHolidayAttendanceCondition .present .absenceWithoutAuthorizationOrValidCause =
    false := by decide

end QuebecLaw.LabourStandards
