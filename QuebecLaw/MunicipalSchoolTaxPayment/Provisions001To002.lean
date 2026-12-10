namespace QuebecLaw.MunicipalSchoolTaxPayment.Provisions001To002

structure HistoricalContext where
  versionApplies : Prop
  beforeRepeal : Prop

inductive CorporationKind
  | municipal
  | school

/-- Section 1. A municipal corporation could be incorporated or governed under either kind of Act. -/
def municipalCorporationCovered (incorporatedOrGovernedUnderGeneralOrSpecialAct : Prop) :
    Prop :=
  incorporatedOrGovernedUnderGeneralOrSpecialAct

/-- Section 1. The final branch covers school administration commissions and boards. -/
def schoolCorporationCovered (schoolCommissionerCorporation schoolTrusteeCorporation
    commissionOrBoardIncorporatedForSchoolAdministration : Prop) : Prop :=
  schoolCommissionerCorporation ∨ schoolTrusteeCorporation ∨
    commissionOrBoardIncorporatedForSchoolAdministration

inductive InstalmentFrequency
  | semiAnnual
  | quarterly

def InstalmentFrequency.count : InstalmentFrequency → Nat
  | .semiAnnual => 2
  | .quarterly => 4

/-- Section 2. A valid resolution could replace the annual due date with equal instalments
    within the tax year. The classification under section 1 is an input. -/
def mayRequireInstalments (context : HistoricalContext) (_kind : CorporationKind)
    (coveredCorporation resolutionAdopted equalInstalments allDueWithinTaxYear : Prop)
    (frequency : InstalmentFrequency) (numberOfInstalments : Nat) : Prop :=
  context.versionApplies ∧ context.beforeRepeal ∧ coveredCorporation ∧
    resolutionAdopted ∧ equalInstalments ∧ allDueWithinTaxYear ∧
    numberOfInstalments = frequency.count

end QuebecLaw.MunicipalSchoolTaxPayment.Provisions001To002
