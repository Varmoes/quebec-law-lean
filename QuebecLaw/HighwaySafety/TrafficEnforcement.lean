namespace QuebecLaw.HighwaySafety.TrafficEnforcement

abbrev FineBounds := Nat × Nat

inductive Fine509Ground where
  | section474 | section417_2 | ownerMotorcycleOrMopedSection484_1
  | driverSection443_1 | section434_0_1 | driverSection359_0_1
  deriving DecidableEq

/-- Sections 509.1–509.4. Only the section 443.1 branch changes the minimum upon repetition. -/
def section509Fine (repeatOffence : Bool) : Fine509Ground → FineBounds
  | .section474 => (90, 270)
  | .section417_2 => (150, 250)
  | .ownerMotorcycleOrMopedSection484_1 => (200, 300)
  | .driverSection443_1 => (if repeatOffence then 600 else 300, 600)
  | .section434_0_1 => (300, 500)
  | .driverSection359_0_1 => (300, 600)

inductive Fine510Ground where
  | ordinaryQualifiedContravention
  | schoolBusOrMinibusDriverSection426
  | heavyVehicleDriverSection472Paragraph2
  | motorcycleOrMopedDriverWithPassengerUnder16Section484Paragraph1

/-- Section 510. The ground includes any required classification of a cyclist or driver. -/
def section510Fine (repeatOffence : Bool) : Fine510Ground → FineBounds
  | .ordinaryQualifiedContravention
  | .motorcycleOrMopedDriverWithPassengerUnder16Section484Paragraph1 => (200, 300)
  | .schoolBusOrMinibusDriverSection426 =>
    if repeatOffence then (250, 750) else (200, 375)
  | .heavyVehicleDriverSection472Paragraph2 => (350, 1050)

inductive RegulatorySeriousness where
  | least | middle | greatest

inductive Section471Ground where
  | paragraphOneOrThree
  | paragraphTwo
  | paragraphFour (seriousness : RegulatorySeriousness)

/-- Section 510.1. Paragraph 4 severity is determined by regulation. -/
def section510_1Fine : Section471Ground → FineBounds
  | .paragraphOneOrThree | .paragraphFour .greatest => (350, 1050)
  | .paragraphTwo | .paragraphFour .middle => (175, 525)
  | .paragraphFour .least => (90, 270)

/-- Sections 511, 511.0.1, 511.1 and 511.2. -/
def section511Fine (driver : Bool) : FineBounds :=
  if driver then (300, 600) else (200, 300)

def section511_0_1Fine : FineBounds := (300, 600)

def section511_1Fine (repeatOffence : Bool) : FineBounds :=
  if repeatOffence then (3000, 6000) else (300, 600)

def section511_2Fine : FineBounds := (350, 1050)

/-- Sections 511.1 and 512.0.1. The judge may confiscate following conviction and
qualifying seizure with notice to both recipients, subject to the presence exception. -/
def confiscationOrderAuthorized (convictionForRelevantOffence seizedUnderRelevantSecondParagraph
    prosecutorGaveNoticeToBoth partiesBeforeJudge : Prop) : Prop :=
  convictionForRelevantOffence ∧ seizedUnderRelevantSecondParagraph ∧
    (prosecutorGaveNoticeToBoth ∨ partiesBeforeJudge)

/-- Section 512. The section 468(2) branch uses a distinct penalty. -/
def section512Fine (driverSection468Paragraph2 : Bool) : FineBounds :=
  if driverSection468Paragraph2 then (700, 2100) else (1000, 3000)

/-- Section 512.0.1. Organizing role and repetition independently affect the fine range. -/
def section512_0_1Fine (plannedOrganizedOrDirected repeatOffence : Bool) : FineBounds :=
  match plannedOrganizedOrDirected, repeatOffence with
  | false, false => (350, 1050)
  | false, true => (3500, 10500)
  | true, false => (3000, 9000)
  | true, true => (9000, 27000)

def section512_1Fine : FineBounds := (500, 1000)

/-- Section 513. Ranges by regulated seriousness and role. -/
def section513RegulatoryFine (specialPermitHolder : Bool) :
    RegulatorySeriousness → FineBounds
  | .least => if specialPermitHolder then (175, 525) else (90, 270)
  | .middle => if specialPermitHolder then (350, 1050) else (175, 525)
  | .greatest => if specialPermitHolder then (700, 2100) else (350, 1050)

def section513OrdinaryConditionFine (specialPermitHolder : Bool) : FineBounds :=
  if specialPermitHolder then (350, 1050) else (175, 525)

def dimensionalExcessFine (countedExcessUnits : Nat) : Nat := 175 + 75 * countedExcessUnits

def section513SpecialPermitWeightFine (countedExcessThousandKgUnits : Nat) : Nat :=
  600 + 100 * (countedExcessThousandKgUnits - 1)

/-- Section 513.1. Both editions show it awaiting commencement. -/
def section513_1Fine (verifiedCommencement violationOf464_1 : Bool) : Option FineBounds :=
  if verifiedCommencement && violationOf464_1 then some (600, 2000) else none

def section514Fine : FineBounds := (600, 2000)

def section514_1Fine : FineBounds := (600, 2000)

/-- Section 516. Rate selected by excess speed; chargeable five-km/h units are supplied
after applying the legally applicable unit-count interpretation. -/
def speedingFineRate (excessKmh : Nat) : Nat :=
  if excessKmh ≤ 20 then 10
  else if excessKmh ≤ 30 then 15
  else if excessKmh ≤ 45 then 20
  else if excessKmh ≤ 60 then 25
  else 30

def section516BaseFine (excessKmh chargeableFiveKmhUnits : Nat) : Option Nat :=
  if excessKmh = 0 then none
  else some (30 + speedingFineRate excessKmh * chargeableFiveKmhUnits)

def schoolSpeed303_2DoublingThresholdMet (postedSpeedLimit excessKmh : Nat) : Prop :=
  0 < excessKmh ∧
    (if postedSpeedLimit ≤ 60 then excessKmh ≤ 39
    else if postedSpeedLimit ≤ 90 then excessKmh ≤ 49
    else excessKmh ≤ 59)

/-- Section 516.1. The high-limit band starts at 100 km/h in the archived text. -/
def excessiveSpeedCategory (postedSpeedLimit excessKmh : Nat) : Prop :=
  (postedSpeedLimit ≤ 60 ∧ 40 ≤ excessKmh) ∨
    (60 < postedSpeedLimit ∧ postedSpeedLimit ≤ 90 ∧ 50 ≤ excessKmh) ∨
    (100 ≤ postedSpeedLimit ∧ 60 ≤ excessKmh)

def section516_1Fine (baseFine qualifyingConvictionsInPriorTenYears : Nat) : Nat :=
  baseFine * (if 2 < qualifyingConvictionsInPriorTenYears then 3 else 2)

/-- Section 516.2. This separate school-zone doubling does not apply to a section 303.1 sign. -/
def schoolZoneDoublingApplies (inSchoolZone duringRegulatedSchoolPeriod
    speedSignUnder303_1 : Prop) (excessKmh : Nat) : Prop :=
  inSchoolZone ∧ duringRegulatedSchoolPeriod ∧ ¬ speedSignUnder303_1 ∧
    0 < excessKmh ∧ excessKmh ≤ 39

def section517Fine : FineBounds := (175, 525)

/-- Section 517.1. Axle-only range; loaded-mass formula using classified excess units and band. -/
def axleOnlyFineBounds : FineBounds := (150, 450)

inductive MassExcessBand where
  | upTo5000 | above5000UpTo10000 | above10000

def massExcessUnitRate : MassExcessBand → Nat
  | .upTo5000 => 50
  | .above5000UpTo10000 => 75
  | .above10000 => 100

def totalLoadedMassFine (band : MassExcessBand) (countedThousandsOfKg : Nat) : Nat :=
  300 + massExcessUnitRate band * countedThousandsOfKg

def doubledBridgeOrViaductFineApplies (axleOrTotalLoadedMassOffence signedBridgeOrViaduct
    exceedsNormallyAuthorizedLimit : Prop) : Prop :=
  axleOrTotalLoadedMassOffence ∧ signedBridgeOrViaduct ∧ exceedsNormallyAuthorizedLimit

/-- Section 517.2. Selected classified liability gates and calculation branches. -/
def transportationFullLoad (oneShipper oneDestination commonLoadingPlace
    noShippingDocuments : Prop) : Prop :=
  oneShipper ∨ oneDestination ∨ commonLoadingPlace ∨ noShippingDocuments

def failureToProvideLoadInformation (qualifyingPerson fullLoad exceedsApplicableMassLimit
    writtenInformationProvided : Prop) : Prop :=
  qualifyingPerson ∧ fullLoad ∧ exceedsApplicableMassLimit ∧ ¬ writtenInformationProvided

inductive InaccurateMassPenalty where
  | none | reduced | full
  deriving DecidableEq

def inaccurateMassPenalty (understatement overload : Nat) : InaccurateMassPenalty :=
  if understatement = 0 then .none
  else if overload ≤ understatement then .full
  else .reduced

def operatorFineAfterReduction (ordinaryMassFine informationProviderFine : Nat) : Nat :=
  ordinaryMassFine - informationProviderFine

/-- Section 518. The increased range requires a subsequent offence with the same vehicle
within twelve months after the first conviction. -/
def section518Fine (sameVehicle withinTwelveMonthsAfterFirstConviction : Bool) : FineBounds :=
  if sameVehicle && withinTwelveMonthsAfterFirstConviction then (600, 2000) else (300, 600)

def weighingCertificateResponseTimely (daysAfterRequest : Nat) : Prop := daysAfterRequest ≤ 10

end QuebecLaw.HighwaySafety.TrafficEnforcement
