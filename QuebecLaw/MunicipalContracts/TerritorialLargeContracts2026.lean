namespace QuebecLaw.MunicipalContracts.TerritorialLargeContracts2026

/-- Section 2. The numeric date uses YYYYMMDD. -/
def commencementDate : Nat := 20260401

def inForceFromCommencement (date : Nat) : Prop := commencementDate ≤ date

/-- Section 1. Classification under the Minister's January 27, 2026
    regulation is an input. The section 7 route has the express limitation
    that the contract is one described by section 6, paragraph 2(b). -/
inductive TerritorialMeasureRoute
  | section7ForSection6Paragraph2b | section9 | section10 | section11
  deriving DecidableEq

def authorizationThresholdCents : Nat := 2000000000

def governmentAuthorizationRequired (date expenditureCents : Nat)
    (applicableMeasureRoute : Option TerritorialMeasureRoute)
    (publishedTenderDocumentsIncludePrescribedMeasures : Prop) : Prop :=
  inForceFromCommencement date ∧ authorizationThresholdCents ≤ expenditureCents ∧
    applicableMeasureRoute.isSome = true ∧ ¬ publishedTenderDocumentsIncludePrescribedMeasures

def governmentAuthorizationShowingMet (seriousAnalysis demonstratesRestrictionCreatingRealRiskOfNoTender :
    Prop) : Prop :=
  seriousAnalysis ∧ demonstratesRestrictionCreatingRealRiskOfNoTender

def awardCompliesWithOrder (authorizationRequired governmentAuthorized statutoryShowingMet :
    Prop) : Prop :=
  authorizationRequired → governmentAuthorized ∧ statutoryShowingMet

end QuebecLaw.MunicipalContracts.TerritorialLargeContracts2026
