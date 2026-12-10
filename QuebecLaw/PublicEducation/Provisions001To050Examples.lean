import QuebecLaw.PublicEducation.Provisions001To050

namespace QuebecLaw.PublicEducation.Provisions001To050

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ¬ immigrationStatusInformationRestriction verified True True False := by
  simp [immigrationStatusInformationRestriction, verified]

example : educationEntitlementAge verified True False True True := by
  simp [educationEntitlementAge, verified]

example : ¬ homeschoolAttendanceExemption verified True True True False True := by
  simp [homeschoolAttendanceExemption, verified]

example : teacherContinuingEducation verified 30 2025 := by
  simp [teacherContinuingEducation, verified]

example : ¬ teacherContinuingEducation verified 30 2026 := by
  simp [teacherContinuingEducation, verified]

example : recordChangeNotice verified True True True 10 := by
  simp [recordChangeNotice, verified]

example : ¬ recordChangeNotice verified True True True 11 := by
  simp [recordChangeNotice, verified]

example : paidReliefOfTeachingFunctions verified True False True := by
  simp [paidReliefOfTeachingFunctions, verified]

example : ¬ committeeMaySit unverified True := by
  simp [committeeMaySit, unverified]

end QuebecLaw.PublicEducation.Provisions001To050
