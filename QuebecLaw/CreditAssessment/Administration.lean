namespace QuebecLaw.CreditAssessment.Administration

inductive PublicActor where
  | government | authority | ministerOfFinance
  deriving DecidableEq

def determinesCostsAnnually : PublicActor := .government

def bearsGovernmentAdministrationCosts (actor : PublicActor)
    (incurredInAdministeringAct includedInAnnualGovernmentDetermination : Prop) : Prop :=
  actor = .authority ∧ incurredInAdministeringAct ∧ includedInAnnualGovernmentDetermination

def responsibleForAdministration : PublicActor := .authority

def responsibleForCarryingOutAct : PublicActor := .ministerOfFinance

end QuebecLaw.CreditAssessment.Administration
