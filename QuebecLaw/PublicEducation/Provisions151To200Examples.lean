import QuebecLaw.PublicEducation.Provisions151To200

namespace QuebecLaw.PublicEducation.Provisions151To200

example : ¬ appointVicePrincipal True True False True True := by
  simp [appointVicePrincipal]

example : appointVicePrincipal True False False True True := by
  simp [appointVicePrincipal]

example : ¬ principalConflictForfeiture True True True True := by
  simp [principalConflictForfeiture]

example : principalConflictForfeiture True True True False := by
  simp [principalConflictForfeiture]

example : schoolReligiousLeaveAccommodation True True True 2 2 := by
  simp [schoolReligiousLeaveAccommodation]

example : ¬ schoolReligiousLeaveAccommodation True True True 3 2 := by
  simp [schoolReligiousLeaveAccommodation]

example : ¬ centreBoardQuorum True 12 6 := by
  simp [centreBoardQuorum]

example : centreBoardQuorum True 12 7 := by
  simp [centreBoardQuorum]

example : centreBoardAdviceToPrincipal True True False 8 12 := by
  simp [centreBoardAdviceToPrincipal]

example : ¬ centreBoardAdviceToPrincipal True True False 7 12 := by
  simp [centreBoardAdviceToPrincipal]

example : ¬ centreProjectPublication True True True 31 := by
  simp [centreProjectPublication]

end QuebecLaw.PublicEducation.Provisions151To200
