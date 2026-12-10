namespace QuebecLaw.WildlifeConservation.HistoricalAquacultureLicenceClasses

/-- Establish the historical applicability of the archived version independently. -/
structure HistoricalScope where
  applicable : Prop

inductive LicenceClass where
  | breedingPond | baitfishTank | stocking | transport | roeMiltAndTransport
  deriving DecidableEq

def licenceClasses1 : List LicenceClass :=
  [.breedingPond, .baitfishTank, .stocking, .transport, .roeMiltAndTransport]

def application3 (scope : HistoricalScope) (submittedToMinister nameAddress authorizedClassDetails
    locationAndFacilities : Prop) : Prop :=
  scope.applicable ∧ submittedToMinister ∧ nameAddress ∧ authorizedClassDetails ∧ locationAndFacilities

def breedingPondRestrictions31 (scope : HistoricalScope) (onlyStockingPurpose nonCommercial
    authorizedSpecies facilitiesAndLocation : Prop) : Prop :=
  scope.applicable ∧ onlyStockingPurpose ∧ nonCommercial ∧ authorizedSpecies ∧ facilitiesAndLocation

def application4 (scope : HistoricalScope) (submittedToMinister nameAddress locationAndFacilities :
    Prop) : Prop :=
  scope.applicable ∧ submittedToMinister ∧ nameAddress ∧ locationAndFacilities

def tankAuthorization41 (scope : HistoricalScope) (baitfishCommercialKeeping atAuthorizedSite : Prop) :
    Prop :=
  scope.applicable ∧ baitfishCommercialKeeping ∧ atAuthorizedSite

def operationReport42 (nameAddress dataForBreedingPond dataForBaitfishTank : Prop) :
    LicenceClass → Prop
  | .breedingPond => nameAddress ∧ dataForBreedingPond
  | .baitfishTank => nameAddress ∧ dataForBaitfishTank
  | _ => False

def renewal42 (scope : HistoricalScope) (licenceClass : LicenceClass)
    (filedWithMinister precedingYearReport applicableFeePaid nameAddress dataForBreedingPond
      dataForBaitfishTank : Prop) : Prop :=
  scope.applicable ∧ filedWithMinister ∧ precedingYearReport ∧ applicableFeePaid ∧
    operationReport42 nameAddress dataForBreedingPond dataForBaitfishTank licenceClass

def display43 (scope : HistoricalScope) (originalOrCopy alwaysReadableFromEveryEntrance : Prop) :
    Prop :=
  scope.applicable ∧ originalOrCopy ∧ alwaysReadableFromEveryEntrance

def application5 (scope : HistoricalScope) (submittedToMinister identityAndAddress
    regulatedClassDetails originAndDestination qualifyingFederalLicence : Prop) : Prop :=
  scope.applicable ∧ submittedToMinister ∧ identityAndAddress ∧ regulatedClassDetails ∧
    originAndDestination ∧ qualifyingFederalLicence

def licenceLimits51 (scope : HistoricalScope) (authorizedClassLimits authorizedTransportEndpoints :
    Prop) : Prop :=
  scope.applicable ∧ authorizedClassLimits ∧ authorizedTransportEndpoints

def carryLicence52 (scope : HistoricalScope) (holderCarriesLicence : Prop) : Prop :=
  scope.applicable ∧ holderCarriesLicence

def inventoryReportRequired6 (scope : HistoricalScope) (stockingApplication
    presenceRequiredForListedClass exceptedByRegulation7Section14 : Prop) : Prop :=
  scope.applicable ∧ stockingApplication ∧ presenceRequiredForListedClass ∧
    ¬ exceptedByRegulation7Section14

def application6 (scope : HistoricalScope) (sentToMinister nameAddress authorizedClassDetails
    originAndDestination activityDates inventoryRequired compliantReportAtApplicantExpense : Prop) :
    Prop :=
  scope.applicable ∧ sentToMinister ∧ nameAddress ∧ authorizedClassDetails ∧
    originAndDestination ∧ activityDates ∧ (inventoryRequired → compliantReportAtApplicantExpense)

def complianceWithLicence61 (scope : HistoricalScope) (meetsClassAndQuantityLimits usesSpecifiedRouteEndpoints
    stockingActivity stocksAtSpecifiedDestination : Prop) : Prop :=
  scope.applicable ∧ meetsClassAndQuantityLimits ∧ usesSpecifiedRouteEndpoints ∧
    (stockingActivity → stocksAtSpecifiedDestination)

def faxServesAsLicence62 (scope : HistoricalScope) (stockingOrTransport issuedByFax : Prop) : Prop :=
  scope.applicable ∧ stockingOrTransport ∧ issuedByFax

def carriageAndReturn63 (scope : HistoricalScope) (holderCarriesDuringActivity
    actsThroughAgent agentCarriesCopy returnedCopyOnExpiry statesWhetherActivityDone : Prop) : Prop :=
  scope.applicable ∧ holderCarriesDuringActivity ∧ (actsThroughAgent → agentCarriesCopy) ∧
    returnedCopyOnExpiry ∧ statesWhetherActivityDone

def annualLicenceCycleStartMonthDay7 : Nat × Nat := (4, 1)

def annualLicenceCycleEndMonthDay7 : Nat × Nat := (3, 31)

def maximumRoeMiltLicenceMonths7 : Nat := 3

def stockingOrTransportExpiryOffsetDays7 (multipleDatesOnLicence : Bool) : Nat :=
  if multipleDatesOnLicence then 90 else 15

def offenceReferences10 : List String := ["4.1", "4.3", "5.1", "5.2", "6(3)", "6.1", "6.2", "6.3"]

def offence10 (scope : HistoricalScope) (contravention : Prop) (reference : String) : Prop :=
  scope.applicable ∧ contravention ∧ reference ∈ offenceReferences10

end QuebecLaw.WildlifeConservation.HistoricalAquacultureLicenceClasses
