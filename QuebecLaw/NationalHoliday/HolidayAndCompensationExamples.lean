import QuebecLaw.NationalHoliday.HolidayAndCompensation

namespace QuebecLaw.NationalHoliday

example : employeeHolidayJuneDay true false = 25 := rfl
example : employeeHolidayJuneDay true true = 24 := rfl

example : HolidayPayBasis.indemnity ⟨1000, 5000, 100, 300, false, true⟩ = ⟨1100, 20⟩ := rfl
example : HolidayPayBasis.indemnity ⟨1000, 5000, 100, 300, true, false⟩ = ⟨5000, 60⟩ := rfl

example : ¬ workOnHolidayRequirements True True False True False := by
  simp [workOnHolidayRequirements]

example : nonWorkingHolidayRequirements True False True True := by
  simp [nonWorkingHolidayRequirements]

example : nonWorkingHolidayLeaveTiming True False True := by
  simp [nonWorkingHolidayLeaveTiming]

example : moreFavourableHolidayAgreementProtected False True := by
  simp [moreFavourableHolidayAgreementProtected]

end QuebecLaw.NationalHoliday
