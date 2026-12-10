import QuebecLaw.MunicipalCode.Provisions1216To1260

open QuebecLaw.MunicipalCode.Provisions1216To1260

example : councilMemberContractingRemediesAvailable True False True := by
  simp [councilMemberContractingRemediesAvailable]

example : ¬ councilMemberContractingRemediesAvailable True False False := by
  simp [councilMemberContractingRemediesAvailable]

example : ¬ councilMemberMayBePersonallyLiable True False := by
  simp [councilMemberMayBePersonallyLiable]

example : disqualificationYears = 2 := rfl

example : otherPersonWithinSolidaryLiabilityScope False True := by
  simp [otherPersonWithinSolidaryLiabilityScope]
