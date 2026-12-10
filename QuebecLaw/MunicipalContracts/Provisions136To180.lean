namespace QuebecLaw.MunicipalContracts.Provisions136To180

/-- Types of regulation authorized by s. 136, first paragraph. -/
inductive RegulatorySubject where
  | supplementaryAwardAuthorizationConditionOrRule
  | complianceDocuments
  | designationOfRegulatoryOffences
  deriving DecidableEq, Repr

/-- The Revenue Minister's responsibility requires a provision in the regulation. -/
def administeringMinisterIsRevenue
    (subject : RegulatorySubject) (regulationDesignatesRevenueMinister : Prop) : Prop :=
  match subject with
  | .supplementaryAwardAuthorizationConditionOrRule => False
  | .complianceDocuments | .designationOfRegulatoryOffences => regulationDesignatesRevenueMinister

inductive DelegatedEnforcementEmployer where
  | constructionCommission | labourStandardsCommission | buildingAuthority
  deriving DecidableEq, Repr

/-- Section 136 permits an authorized employee to exercise the specified Revenue functions. -/
def employeeMayExerciseRevenueFunctions (_ : DelegatedEnforcementEmployer)
    (subject : RegulatorySubject) (regulationDesignatesRevenueMinister ministerAuthorizedEmployee : Prop) :
    Prop :=
  administeringMinisterIsRevenue subject regulationDesignatesRevenueMinister ∧ ministerAuthorizedEmployee

end QuebecLaw.MunicipalContracts.Provisions136To180
