namespace QuebecLaw.HighwaySafety.DetectionSystemAdministration

/-- The provision and paragraph distinctions needed by sections 1 and 2. -/
inductive MonitoredRule where
  | section299SecondParagraph
  | section303point2
  | section328
  | section329ThirdParagraph
  | section496point4
  | section496point7
  | section359
  | other
  deriving DecidableEq

inductive MonitoringPurpose where
  | speed
  | redLightStop
  deriving DecidableEq

/-- Section 1. Regulatory scope of detection monitoring. -/
def monitoringPurpose : MonitoredRule → Option MonitoringPurpose
  | .section299SecondParagraph | .section303point2 | .section328 | .section329ThirdParagraph
  | .section496point4 | .section496point7 => some .speed
  | .section359 => some .redLightStop
  | .other => none

/-- Section 1.1. The Minister must consider all six criteria, without prescribed weights. -/
structure DesignationCriteria where
  accidentCountComparisonConsidered : Prop
  severityComparisonConsidered : Prop
  annualDailyFlowComparisonConsidered : Prop
  vulnerableUsersConsidered : Prop
  speedComplianceIssueConsidered : Prop
  practicalOfficerMonitoringConsidered : Prop

def designationCriteriaConsidered (criteria : DesignationCriteria) : Prop :=
  criteria.accidentCountComparisonConsidered ∧ criteria.severityComparisonConsidered ∧
    criteria.annualDailyFlowComparisonConsidered ∧ criteria.vulnerableUsersConsidered ∧
    criteria.speedComplianceIssueConsidered ∧ criteria.practicalOfficerMonitoringConsidered

/-- Section 1.2. Similar accident-relevant characteristics ground a reference family. -/
def referenceFamilyCriterion (groupedPublicHighwaysOrParts similarAccidentRelevantFeatures : Prop) :
    Prop :=
  groupedPublicHighwaysOrParts ∧ similarAccidentRelevantFeatures

/-- Section 1.2(2). Exact index as numerator and denominator, undefined for zero accidents. -/
def severityIndex
    (fatal serious minor damageOnly total : Nat) : Option (Nat × Nat) :=
  if total = 0 then none
  else some (19 * (fatal + serious) + 7 * minor + 2 * damageOnly, 2 * total)

/-- Section 1.2(3). Exact annual daily flow as numerator and denominator. -/
def averageAnnualDailyFlow (vehicles daysInYear : Nat) : Option (Nat × Nat) :=
  if daysInYear = 0 then none else some (vehicles, daysInYear)

/-- Section 2. The administrative penalty list is narrower than the monitoring list. -/
def penaltyRuleListed : MonitoredRule → Bool
  | .section299SecondParagraph | .section328 | .section329ThirdParagraph
  | .section496point4 | .section496point7 => true
  | _ => false

/-- Section 2. Archived section is not in force. Model future eligibility only after commencement. -/
def administrativeSpeedPenaltyMayApply
    (verifiedCommencement detectedFailure vehicleOwner schoolZoneDuringSchoolPeriod
      section303point1WorkZone : Prop)
    (rule : MonitoredRule) (postedLimit excessKph : Nat) : Prop :=
  verifiedCommencement ∧ detectedFailure ∧ vehicleOwner ∧ penaltyRuleListed rule = true ∧
    0 < excessKph ∧
    excessKph < (if postedLimit ≤ 60 then 40 else if postedLimit ≤ 90 then 50 else 60) ∧
    ¬ schoolZoneDuringSchoolPeriod ∧ ¬ section303point1WorkZone

/--
Section 2 schedule in dollars, using complete 5 km/h increments as specified in French.
Apply only when the separate commencement and eligibility gate holds.
-/
def scheduledAmount (excessKph : Nat) : Option Nat :=
  if excessKph = 0 ∨ 59 < excessKph then none
  else
    let rate := if excessKph ≤ 20 then 10 else if excessKph ≤ 30 then 15
      else if excessKph ≤ 45 then 20 else 25
    some (30 + rate * (excessKph / 5))

/-- Sections 3 and 4. Evidentiary categories for visible or affixed photograph elements. -/
inductive PhotoElement where
  | location
  | dateAndTime
  | vehicle
  | plateNumber
  | authorizedSpeedLimit
  | recordedSpeed
  | trafficLight
  deriving DecidableEq

def photographSupportsAccuracy
    (detectionPhotograph visibleOrAffixed speedMonitoring redLightMonitoring
      limitSetUnder299Or303point1Or329 : Prop) (element : PhotoElement) : Prop :=
  detectionPhotograph ∧ visibleOrAffixed ∧
    match element with
    | .location | .dateAndTime | .vehicle | .plateNumber => True
    | .authorizedSpeedLimit => speedMonitoring ∧ ¬ limitSetUnder299Or303point1Or329
    | .recordedSpeed => speedMonitoring
    | .trafficLight => redLightMonitoring

end QuebecLaw.HighwaySafety.DetectionSystemAdministration
