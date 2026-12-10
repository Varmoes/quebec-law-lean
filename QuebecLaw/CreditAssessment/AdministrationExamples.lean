import QuebecLaw.CreditAssessment.Administration

namespace QuebecLaw.CreditAssessment.Administration

example : bearsGovernmentAdministrationCosts .authority True True :=
  ⟨rfl, trivial, trivial⟩

example : ¬ bearsGovernmentAdministrationCosts .government True True := by
  simp [bearsGovernmentAdministrationCosts]

example : determinesCostsAnnually = .government := rfl

example : responsibleForAdministration = .authority := rfl

example : responsibleForCarryingOutAct = .ministerOfFinance := rfl

end QuebecLaw.CreditAssessment.Administration
