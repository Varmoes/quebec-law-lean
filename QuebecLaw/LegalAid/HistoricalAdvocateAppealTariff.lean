namespace QuebecLaw.LegalAid.HistoricalAdvocateAppealTariff

structure HistoricalContext where
  verifiedApplicableVersion : Bool

inductive AppealStage where
  | preliminarySteps
  | leaveHearing
  | extensionMotion
  | argumentPreparation
  | appealHearing

inductive AppealRoute where
  | juryVerdict
  | judgeAloneJudgment
  | sentenceOnly
  | juryVerdictAndSentence
  | judgeAloneJudgmentAndSentence

/-- Sections 40–43. Each amount covers the specified stage. On a combined appeal,
the verdict or judgment tariff is added to the sentence tariff. -/
def appealFee (history : HistoricalContext) (route : AppealRoute) (stage : AppealStage) :
    Option Nat := do
  if !history.verifiedApplicableVersion then none else
    let jury := match stage with
      | .preliminarySteps => 600
      | .leaveHearing => 220
      | .extensionMotion => 200
      | .argumentPreparation | .appealHearing => 800
    let judgeAlone := match stage with
      | .preliminarySteps | .leaveHearing => 220
      | .extensionMotion => 200
      | .argumentPreparation | .appealHearing => 335
    let sentence := match stage with
      | .preliminarySteps | .leaveHearing | .appealHearing => 220
      | .extensionMotion | .argumentPreparation => 200
    some (match route with
      | .juryVerdict => jury
      | .judgeAloneJudgment => judgeAlone
      | .sentenceOnly => sentence
      | .juryVerdictAndSentence => jury + sentence
      | .judgeAloneJudgmentAndSentence => judgeAlone + sentence)

/-- Section 44. Whole-dollar fee for all services on an application for bail pending appeal. -/
def bailApplicationFee (history : HistoricalContext) : Option Nat :=
  if history.verifiedApplicableVersion then some 270 else none

/-- Section 45. Whole-dollar fees, with additional periods counted only when the hearing
lasts more than one day. -/
def reviewBoardFee (history : HistoricalContext) (moreThanOneDay : Bool)
    (additionalHearingPeriods : Nat) : Option Nat :=
  if history.verifiedApplicableVersion then
    some (500 + if moreThanOneDay then 165 * additionalHearingPeriods else 0)
  else none

/-- Section 46. The Commission must designate these special fees under section 83.12. -/
def specialFeeDivisionApplies (history : HistoricalContext)
    (commissionDeterminedApplicability : Bool) : Bool :=
  history.verifiedApplicableVersion && commissionDeterminedApplicability

inductive PretrialService where
  | appearanceAndSameDayProceedings
  | hearingPeriods (count : Nat)

/-- Sections 47–49. Whole-dollar pretrial fees for identified services. -/
def pretrialFee (history : HistoricalContext) (commissionDeterminedApplicability : Bool)
    (service : PretrialService) : Option Nat :=
  if specialFeeDivisionApplies history commissionDeterminedApplicability then
    some (match service with
      | .appearanceAndSameDayProceedings => 75
      | .hearingPeriods count => 250 * count)
  else none

/-- Section 50. Whole-dollar fee per qualifying preparation period in the special division. -/
def preparationPeriodFee (history : HistoricalContext)
    (commissionDeterminedApplicability : Bool) : Option Nat :=
  if specialFeeDivisionApplies history commissionDeterminedApplicability then some 250 else none

/-- Sections 51–53. These are separate statutory limits for general preparation,
preparation on hearing days and preparation during a qualifying interruption. -/
inductive PreparationBank where
  | general (prosecutionEvidenceDaysScheduled : Nat)
  | duringTrial (hearingDays : Nat)
  | duringInterruption (consecutiveWeeks : Nat)

def preparationLimit (history : HistoricalContext) (commissionDeterminedApplicability : Bool)
    (bank : PreparationBank) : Option Nat :=
  if specialFeeDivisionApplies history commissionDeterminedApplicability then
    match bank with
    | .general days => some (3 * days)
    | .duringTrial days => some days
    | .duringInterruption weeks => if 3 < weeks then some 8 else none
  else none

/-- Section 54. A request at trial end can lead to reconsideration only above the threshold. -/
def reconsiderationGate (history : HistoricalContext) (commissionDeterminedApplicability : Bool)
    (trialEnded requestMade : Prop) (actualHearingDays scheduledProsecutionDays : Nat) : Prop :=
  specialFeeDivisionApplies history commissionDeterminedApplicability = true ∧
    trialEnded ∧ requestMade ∧ 3 * scheduledProsecutionDays < 2 * actualHearingDays

/-- Section 55. Situations requiring the advocate's detailed preparation estimate. -/
def detailedEstimateRequired (history : HistoricalContext)
    (commissionDeterminedApplicability : Bool)
    (replacesAdvocateInDivision remunerationBecameGovernedDuringProceedings : Prop) : Prop :=
  specialFeeDivisionApplies history commissionDeterminedApplicability = true ∧
    (replacesAdvocateInDivision ∨ remunerationBecameGovernedDuringProceedings)

/-- Section 56. Whole-dollar rate per hearing period. The applicable procedural
starting point must have been reached. -/
def trialHearingFee (history : HistoricalContext) (commissionDeterminedApplicability : Bool)
    (juryTrial applicableStartReached : Bool) : Option Nat :=
  if specialFeeDivisionApplies history commissionDeterminedApplicability && applicableStartReached
  then some (if juryTrial then 400 else 250)
  else none

/-- Section 57. Eight-period ceiling and whole-dollar fee per period for written argument. -/
def writtenArgumentTerms (history : HistoricalContext) (commissionDeterminedApplicability : Bool)
    (requestedOrAuthorizedByCourt : Bool) : Option (Nat × Nat) :=
  if specialFeeDivisionApplies history commissionDeterminedApplicability &&
      requestedOrAuthorizedByCourt then some (8, 250)
  else none

/-- Section 58. Full remuneration is attributable to one information when there are several. -/
def fullRemunerationInformationLimit (history : HistoricalContext)
    (informations : Nat) : Option Nat :=
  if history.verifiedApplicableVersion && 1 < informations then some 1 else none

/-- Section 59. Percentage above the single-client amount in a single trial. -/
def jointRepresentationIncrease (history : HistoricalContext) (singleTrial : Bool)
    (clients : Nat) : Option Nat :=
  if history.verifiedApplicableVersion && singleTrial then
    match clients with
    | 0 | 1 => none
    | 2 => some 25
    | 3 => some 35
    | 4 => some 45
    | _ => some 50
  else none

end QuebecLaw.LegalAid.HistoricalAdvocateAppealTariff
