import QuebecLaw.NationalHoliday.EnforcementAndTransition

namespace QuebecLaw.NationalHoliday

example : nationalHolidayFineRange false true = none := rfl
example : nationalHolidayFineRange true true = some (1000, 10000) := rfl
example : nationalHolidayFineRange true false = some (2000, 20000) := rfl
example : nationalHolidayPenalLabourStandardsSections.contains "141.1" = false := by decide
example : nationalHolidayPenalLabourStandardsSections.contains "141.2" = true := by decide
example : nationalHolidayTransitionPreservesJune24Rule .labourCodeCollectiveAgreement
    true true false = true := rfl
example : nationalHolidayTransitionPreservesJune24Rule .collectiveAgreementDecree
    true true true = false := rfl
example : nationalHolidayTransitionPreservesJune24Rule .constructionLabourDecree
    true false false = false := rfl
example : nationalHolidayActAppliesToGovernmentEntity .governmentAgency = true := rfl
example : nationalHolidayAdministrationLabourStandardsReference 5 = true := by decide
example : nationalHolidayAdministrationLabourStandardsReference 123 = true := by decide
example : nationalHolidayAdministrationLabourStandardsReference 124 = false := by decide
example : ministerOfLabourAdministersNationalHolidayAct = true := rfl

end QuebecLaw.NationalHoliday
