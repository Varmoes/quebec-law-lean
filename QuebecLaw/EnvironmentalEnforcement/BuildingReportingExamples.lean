import QuebecLaw.EnvironmentalEnforcement.BuildingReporting

open QuebecLaw.EnvironmentalEnforcement.BuildingReporting

example : mustReport True True .undividedCoOwnership (.undividedCoOwner true) := by
  simp [mustReport]
example : ¬ mustReport True True .undividedCoOwnership (.undividedCoOwner false) := by
  simp [mustReport]
example : mustReport True False .undividedCoOwnership (.undividedCoOwner false) := by
  simp [mustReport]
example : mayDesignateCoOwner True True := by simp [mayDesignateCoOwner]
example : mayFileCombinedDeclaration True False True := by simp [mayFileCombinedDeclaration]
example : ¬ mayFileCombinedDeclaration False True True := by simp [mayFileCombinedDeclaration]
example : retentionDurationYears = 7 := rfl
example : supportingDocumentsDueOnRequest True True := by simp [supportingDocumentsDueOnRequest]
