namespace QuebecLaw.Police.PoliceServiceLevels

/-- Schedule G lists six cumulative levels. -/
inductive ServiceLevel where
  | one | two | three | four | five | six
  deriving DecidableEq

def ServiceLevel.number : ServiceLevel → Nat
  | .one => 1
  | .two => 2
  | .three => 3
  | .four => 4
  | .five => 5
  | .six => 6

def includesEarlierLevel (assigned listedAt : ServiceLevel) : Bool :=
  listedAt.number ≤ assigned.number

inductive ServiceCategory where
  | policing | investigations | emergencyMeasures | supportServices
  deriving DecidableEq

/-- Categories with new entries at each level. Earlier levels' entries still apply. -/
def additionalServiceCategories : ServiceLevel → List ServiceCategory
  | .one | .five => [.policing, .investigations, .emergencyMeasures, .supportServices]
  | .two | .four | .six => [.investigations, .emergencyMeasures, .supportServices]
  | .three => [.investigations, .supportServices]

/-- Selected entries with clearly identified level and category. -/
inductive ListedService where
  | roundTheClockPatrol | roadPatrolling | crimeAnalysis | collisionReconstruction
  | forensicAccounting | witnessProtection | saintLawrenceRecreationalBoatingSafety
  | coordinationOfRecoveryDuringProvincialEmergencies
  deriving DecidableEq

def listedServiceClassification : ListedService → ServiceLevel × ServiceCategory
  | .roundTheClockPatrol | .roadPatrolling => (.one, .policing)
  | .crimeAnalysis => (.one, .supportServices)
  | .collisionReconstruction => (.two, .supportServices)
  | .forensicAccounting => (.three, .supportServices)
  | .witnessProtection => (.four, .supportServices)
  | .saintLawrenceRecreationalBoatingSafety => (.five, .policing)
  | .coordinationOfRecoveryDuringProvincialEmergencies => (.six, .emergencyMeasures)

def levelIncludesService (assigned : ServiceLevel) (service : ListedService) : Bool :=
  includesEarlierLevel assigned (listedServiceClassification service).1

/-- Level 1's catch-all concerns offences under the force's jurisdiction,
subject to the obligations assigned to higher levels. -/
def levelOneGeneralInvestigationCovered (offenceWithinJurisdiction
    obligationAssignedToHigherLevel : Bool) : Bool :=
  offenceWithinJurisdiction && !obligationAssignedToHigherLevel

end QuebecLaw.Police.PoliceServiceLevels
