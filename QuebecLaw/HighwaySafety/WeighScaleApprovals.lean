namespace QuebecLaw.HighwaySafety.WeighScaleApprovals

structure HistoricalContext where
  verifiedApplicableVersion : Prop

inductive ApprovalSchedule where
  | doublePlatform
  | longPlatform
  | multiplePlatform
  | wheelLoadIV
  | wheelLoadV
  deriving DecidableEq

/-- Section 1. The former order approved listed equipment and scales certified
for commercial truck weighing under the federal Weights and Measures Act. -/
def approvedScale (history : HistoricalContext) (matchesApplicableScheduleEntry
    validCommercialTruckWeighingCertificate : Prop) : Prop :=
  history.verifiedApplicableVersion ∧
    (matchesApplicableScheduleEntry ∨ validCommercialTruckWeighingCertificate)

/-- Section 2. Verify a zero reading on each platform or wheel-load scale before weighing. -/
def zeroBeforeWeighing (history : HistoricalContext)
    (allIndicatorsZero verifiedByResetOrReading : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ allIndicatorsZero ∧ verifiedByResetOrReading

/-- Sections 3, 13 and 15.2. Select the applicable procedure for a listed scale. -/
def procedureSection (schedule : ApprovalSchedule)
    (platformCapacityInsufficient hasRetractableAxles : Bool) : String :=
  match schedule with
  | .doublePlatform => if platformCapacityInsufficient then "5" else "4"
  | .longPlatform => if platformCapacityInsufficient then "8" else "7"
  | .multiplePlatform => if platformCapacityInsufficient then "11" else "10"
  | .wheelLoadIV => if hasRetractableAxles then "15.1" else "14"
  | .wheelLoadV => "15.3"

/-- Sections 4, 5 and 10. A verified platform reading uses the prescribed axle
grouping and a stationary vehicle. -/
def platformReadingTakenProperly (history : HistoricalContext)
    (platformAllocationCompliant stationary readingRecorded : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ platformAllocationCompliant ∧ stationary ∧ readingRecorded

/-- Sections 7 and 9. The whole-vehicle procedure also applies to commercial scales. -/
def wholeVehicleReading (history : HistoricalContext)
    (allAxlesSupported stationary readingRecorded : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ allAxlesSupported ∧ stationary ∧ readingRecorded

/-- Sections 8 and 11. Both stages of the split measurement must be compliant. -/
def splitMeasurement (history : HistoricalContext)
    (requiredFirstAxleSetMeasured remainingAxlesMeasured : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ requiredFirstAxleSetMeasured ∧ remainingAxlesMeasured

/-- Sections 5, 6, 8, 10–12, 14, 15.1 and 15.3. Sum the readings or axle loads
identified by the applicable rule, expressed in a common unit. -/
def sumMeasuredLoads (readings : List Nat) : Nat := readings.sum

/-- Section 14. Standard wheel-load scale procedure under Schedule IV. -/
def standardWheelLoadMeasurement (history : HistoricalContext)
    (outsideWheelsProperlySupported stationary readingsRecorded : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ outsideWheelsProperlySupported ∧ stationary ∧ readingsRecorded

/-- Section 15.1. Wheel-load scale measurement with retractable axles excluded. -/
def retractableAxleMeasurement (history : HistoricalContext)
    (allRetractableAxlesRaised otherOutsideWheelsSupported stationary readingsRecorded : Prop) :
    Prop :=
  history.verifiedApplicableVersion ∧ allRetractableAxlesRaised ∧
    otherOutsideWheelsSupported ∧ stationary ∧ readingsRecorded

/-- Section 15.3. Schedule V allows the prescribed method or manufacturer's instructions. -/
def scheduleVMeasurement (history : HistoricalContext)
    (prescribedMethodFollowed manufacturerInstructionsFollowed : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (prescribedMethodFollowed ∨ manufacturerInstructionsFollowed)

/-- The location and identification entries in Schedules I.1, II and III. -/
def platformEntries : ApprovalSchedule → List (String × String)
  | .doublePlatform => [
      ("AMOS", "88055-111-SUD"),
      ("SAGUENAY", "94050-175-NORD"),
      ("VILLE-MARIE", "85025-101-NORD")]
  | .longPlatform => [
      ("TROIS-PISTOLES", "11040-132-EST")]
  | .multiplePlatform => [
      ("ASCOT", "43015-108-OUEST"),
      ("BOUCHERVILLE", "59005-020-OUEST"),
      ("BROSSARD", "58005-010-OUEST"),
      ("CHAMBORD", "91020-169-SUD"),
      ("CHARLESBOURG", "23030-073-SUD"),
      ("DEAUVILLE", "43035-112-EST"),
      ("LATERRIÈRE", "94068-175-SUD"),
      ("LAVAL", "65005-013-SUD"),
      ("LAVAL", "65005-025-SUD"),
      ("LES CÈDRES", "71050-020-EST"),
      ("L’ISLET", "17078-020-EST"),
      ("LITCHFIELD", "84040-148-EST"),
      ("LOCHABER", "80055-148-OUEST"),
      ("LOCHABER", "80060-050-EST"),
      ("LOUVICOURT", "89902-117-SUD"),
      ("NEW-RICHMOND", "05070-132-EST"),
      ("POINTE-LEBEL", "96025-138-EST"),
      ("ROUYN-NORANDA", "86042-101-NORD"),
      ("SAINT-AUGUSTIN-DE-DESMAURES", "23070-040-EST"),
      ("SAINT-AUGUSTIN-DE-DESMAURES", "23070-040-OUEST"),
      ("SAINT-BERNARD-DE-LACOLLE", "68005-015-NORD"),
      ("SAINT-CÉLESTIN", "50035-055-NORD"),
      ("SAINT-ÉTIENNE-DE-LAUZON", "25010-073-NORD"),
      ("SAINT-ÉTIENNE-DES-GRÈS", "37080-055-SUD"),
      ("SAINT-MATHIEU-DE-BELOEIL", "36015-020-EST"),
      ("SAINT-NICOLAS", "25213-020-OUEST"),
      ("SAINT-SULPICE", "60020-040-OUEST"),
      ("STONEHAM", "22035-175-NORD"),
      ("TÉMISCOUATA-SUR-LE-LAC", "13073-085-NORD"),
      ("TROIS-RIVIÈRES-OUEST", "37070-040-EST"),
      ("VAUDREUIL", "71083-040-EST")]
  | .wheelLoadIV | .wheelLoadV => []

/-- Each inclusive serial interval represents adjacent entries for the same
make and model. Gaps between listed serial numbers are preserved. -/
def wheelLoadSerialIntervals : ApprovalSchedule → List (String × String × Nat × Nat)
  | .wheelLoadIV => [
      ("General Electrodynamics", "MD-400", 12009, 12009),
      ("General Electrodynamics", "MD-400", 12027, 12027),
      ("General Electrodynamics", "MD-400", 12151, 12151),
      ("General Electrodynamics", "MD-400", 12164, 12164),
      ("General Electrodynamics", "MD-400", 12168, 12168),
      ("General Electrodynamics", "MD-400", 12175, 12175),
      ("General Electrodynamics", "MD-400", 12199, 12199),
      ("General Electrodynamics", "MD-400", 12215, 12215),
      ("General Electrodynamics", "MD-400", 12221, 12221),
      ("General Electrodynamics", "MD-400", 12440, 12440),
      ("General Electrodynamics", "MD-400", 12448, 12448),
      ("General Electrodynamics", "MD-400", 12452, 12452),
      ("General Electrodynamics", "MD-400", 12456, 12456),
      ("General Electrodynamics", "MD-400", 12464, 12465),
      ("General Electrodynamics", "MD-400", 12477, 12477),
      ("General Electrodynamics", "MD-400", 12486, 12486),
      ("General Electrodynamics", "MD-400", 12500, 12500),
      ("General Electrodynamics", "MD-400", 12502, 12502),
      ("General Electrodynamics", "MD-400", 12507, 12508),
      ("General Electrodynamics", "MD-400", 12512, 12512),
      ("General Electrodynamics", "MD-400", 12517, 12517),
      ("General Electrodynamics", "MD-400", 12521, 12521),
      ("General Electrodynamics", "MD-400", 12531, 12531),
      ("General Electrodynamics", "MD-400", 13166, 13166),
      ("General Electrodynamics", "MD-400", 13803, 13803),
      ("General Electrodynamics", "MD-400", 13806, 13806),
      ("General Electrodynamics", "MD-400", 310999, 310999),
      ("General Electrodynamics", "MD-400", 311022, 311022),
      ("General Electrodynamics", "MD-400", 311038, 311039),
      ("General Electrodynamics", "MD-400", 311074, 311074),
      ("General Electrodynamics", "MD-400", 311078, 311078),
      ("INTERCOMP", "LP-600", 111132, 111132)]
  | .wheelLoadV => [
      ("HAENNI", "WL-101", 15164, 15167),
      ("HAENNI", "WL-101", 15376, 15376),
      ("HAENNI", "WL-101", 15423, 15424),
      ("HAENNI", "WL-101", 16278, 16295),
      ("HAENNI", "WL-101", 16475, 16522),
      ("HAENNI", "WL-101", 16853, 16853),
      ("HAENNI", "WL-101", 17152, 17167),
      ("HAENNI", "WL-101", 17229, 17236),
      ("HAENNI", "WL-101", 18245, 18260),
      ("HAENNI", "WL-101", 19000, 19015),
      ("HAENNI", "WL-101", 19112, 19175),
      ("HAENNI", "WL-101", 21469, 21548),
      ("HAENNI", "WL-101", 22990, 23013),
      ("HAENNI", "WL-101", 24158, 24213),
      ("HAENNI", "WL-101", 25159, 25182),
      ("HAENNI", "WL-101", 25828, 25848),
      ("HAENNI", "WL-101", 25850, 25856),
      ("HAENNI", "WL-101", 25859, 25859),
      ("HAENNI", "WL-101", 25861, 25863),
      ("HAENNI", "WL-101", 25866, 25884),
      ("HAENNI", "WL-101", 27282, 27321),
      ("HAENNI", "WL-101", 28536, 28583),
      ("HAENNI", "WL-101", 29872, 29895),
      ("HAENNI", "WL-101", 30381, 30388),
      ("HAENNI", "WL-101", 31159, 31174),
      ("HAENNI", "WL-101", 31678, 31681),
      ("HAENNI", "WL-101", 31686, 31697),
      ("HAENNI", "WL-101", 32191, 32194),
      ("HAENNI", "WL-101", 32488, 32489),
      ("HAENNI", "WL-101", 32571, 32580),
      ("HAENNI", "WL-101", 32755, 32774),
      ("HAENNI", "WL-101", 35613, 35620),
      ("HAENNI", "WL-101", 35665, 35672)]
  | .doublePlatform | .longPlatform | .multiplePlatform => []

def listedWheelLoadScale (schedule : ApprovalSchedule) (make model : String)
    (serial : Nat) : Bool :=
  (wheelLoadSerialIntervals schedule).any fun (entryMake, entryModel, first, last) =>
    entryMake == make && entryModel == model && first ≤ serial && serial ≤ last

end QuebecLaw.HighwaySafety.WeighScaleApprovals
