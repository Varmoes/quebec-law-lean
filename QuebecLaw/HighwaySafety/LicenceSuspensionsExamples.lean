import QuebecLaw.HighwaySafety.LicenceSuspensions

namespace QuebecLaw.HighwaySafety.LicenceSuspensions

example : ¬ recyclerInspectionLegalGate False True True True False := by
  simp [recyclerInspectionLegalGate]

example : unattendedPropertyOrAnimalReport 25 False False True False := by
  simp [unattendedPropertyOrAnimalReport]

example : ¬ unattendedPropertyOrAnimalReport 26 False False True False := by
  simp [unattendedPropertyOrAnimalReport]

example : officerAccidentReport 8 True False True := by simp [officerAccidentReport]

example : ¬ officerAccidentReport 9 True False True := by simp [officerAccidentReport]

example : officerAccidentReport 9 True True True := by simp [officerAccidentReport]

end QuebecLaw.HighwaySafety.LicenceSuspensions
