import QuebecLaw.PublicEducation.Provisions701To750

namespace QuebecLaw.PublicEducation.Provisions701To750

private def applicable : Applicability := ⟨True⟩

example : comiteImportedRule applicable 286 1 := by
  simp [comiteImportedRule, applicable]

example : ¬ comiteImportedRule applicable 287 1 := by
  simp [comiteImportedRule, applicable]

example : ¬ vocationalAndAdultRegulations applicable True False True True := by
  simp [vocationalAndAdultRegulations, applicable]

example : distanceEducationRegulationScope applicable False False True := by
  simp [distanceEducationRegulationScope, applicable]

example : ¬ staffRegulationAuthorization applicable True True True False := by
  simp [staffRegulationAuthorization, applicable]

example : ¬ organizationPolicyPower applicable True True False := by
  simp [organizationPolicyPower, applicable]

example : organizationPolicyPower applicable True False False := by
  simp [organizationPolicyPower, applicable]

example : ¬ ministerAttendanceDisclosureToCentre applicable True True False := by
  simp [ministerAttendanceDisclosureToCentre, applicable]

example : distancePilotMaximum applicable 3 2 True := by
  simp [distancePilotMaximum, applicable]

example : ¬ educationPilotMaximum applicable 3 2 False := by
  simp [educationPilotMaximum, applicable]

example : ¬ directiveBindingGate applicable True True False := by
  simp [directiveBindingGate, applicable]

example : ¬ directiveBindingGate ⟨False⟩ True True True := by
  simp [directiveBindingGate]

end QuebecLaw.PublicEducation.Provisions701To750
