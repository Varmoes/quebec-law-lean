import QuebecLaw.Insurers.AdministrativePenaltiesAndOffences

namespace QuebecLaw.Insurers.AdministrativePenaltiesAndOffences

example : monetaryPenaltyAmount .section493PrudentialGovernanceNoticesOrAuthorization
    .naturalPerson = 1000 := by decide
example : ¬ priorOffenceStatementBarsPenalty True True True False := by
  simp [priorOffenceStatementBarsPenalty]
example : ¬ tribunalContestationTimely 61 True True := by simp [tribunalContestationTimely]
example : ¬ mayIssueRecoveryCertificate .finalTribunalConfirmation 29 True True False := by
  simp [mayIssueRecoveryCertificate]
example : section516MaximumPrisonMonths .naturalPerson
    .unlawfulInsurerDissolutionOrLiquidation = none := by decide
example : section516MaximumPrisonMonths .naturalPerson
    .directorAssentOrLiquidatorAgreement = some 18 := by decide
example : repeatFineBounds (2500, 150000) true = (7500, 450000) := by decide
example : ¬ recidivismIncreaseApplies True True 2000 2500 := by simp [recidivismIncreaseApplies]

end QuebecLaw.Insurers.AdministrativePenaltiesAndOffences
