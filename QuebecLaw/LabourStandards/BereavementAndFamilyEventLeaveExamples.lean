import QuebecLaw.LabourStandards.BereavementAndFamilyEventLeave

namespace QuebecLaw.LabourStandards

example : bereavementLeaveDays .spouse true = some ⟨2, 3⟩ := rfl
example : bereavementLeaveDays .spousesSiblingOrParent true = some ⟨0, 1⟩ := rfl
example : bereavementLeaveDays .childOrSpousesChild false = none := rfl
example : bereavementLeaveNoticeMeetsSection80_2 false = false := rfl
example : marriageOrCivilUnionLeaveDays .employee true 7 = some ⟨1, 0⟩ := by decide
example : marriageOrCivilUnionLeaveDays .parent true 6 = none := by decide
example : shortBirthOrAdoptionLeaveWithinWindow (.pregnancyTermination 19 100) 105 true =
    false := by decide
example : shortBirthOrAdoptionLeaveWithinWindow (.surrogacyBirth 100) 115 true = true := by decide
example : shortBirthOrAdoptionLeaveWithinWindow (.surrogacyEntrustment 105) 121 true =
    false := by decide
example : shortBirthOrAdoptionLeaveRemuneration 4 = some ⟨2, 2⟩ := by decide
example : unpaidExtendedNonBirthingOrAdoptionLeaveMeetsSection81_2
    (.adoption 10 (some 8)) 8 12 5 = true := by decide
example : unpaidExtendedNonBirthingOrAdoptionLeaveMeetsSection81_2
    (.nonBirthingParentInSurrogacy 10 (some 8)) 85 89 5 = false := by decide
example : extendedLeaveNoticeMeetsSection81_2_1 true true true 8 = true := by decide
example : extendedLeaveNoticeMeetsSection81_2_1 false true true 8 = false := rfl
example : pregnancyExaminationQualifiesForUnpaidLeave true false true = true := rfl

end QuebecLaw.LabourStandards
