import QuebecLaw.PublicInfrastructure.Provisions061To120

namespace QuebecLaw.PublicInfrastructure.Provisions061To120

example : acknowledgedDebtPaidTimely 180 := by simp [acknowledgedDebtPaidTimely]
example : ¬ acknowledgedDebtPaidTimely 181 := by simp [acknowledgedDebtPaidTimely]
example : ¬ schoolTaxReplacementDue True True False := by simp [schoolTaxReplacementDue]
example : ¬ boardQuorum 10 5 True := by simp [boardQuorum]
example : boardQuorum 10 6 True := by simp [boardQuorum]
example : ¬ boardQuorum 10 6 False := by simp [boardQuorum]
example : ¬ societeMustDefend True True True := by simp [societeMustDefend]
example : ¬ bargainingUnitLimitsSatisfied 2 1 1 := by simp [bargainingUnitLimitsSatisfied]
example : authorizedCapitalDollars = 300000000 := by rfl
example : assemblyTablingTimely false 80 15 := by simp [assemblyTablingTimely]
example : ¬ assemblyTablingTimely false 80 16 := by simp [assemblyTablingTimely]

end QuebecLaw.PublicInfrastructure.Provisions061To120
