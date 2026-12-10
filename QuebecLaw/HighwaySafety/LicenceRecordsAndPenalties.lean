/-! Partial Highway Safety Code licence penalties and recycler definition. -/
namespace QuebecLaw.HighwaySafety.LicenceRecordsAndPenalties

inductive FineBand where
  | thirtyToSixty | sixtyToHundred | hundredToTwoHundred | twoHundredToThreeHundred
  | threeHundredToSixHundred | sixHundredToTwoThousand | sevenHundredToTwentyOneHundred
  | fifteenHundredToThreeThousand
  deriving DecidableEq

/-- Inclusive bounds in dollars. -/
def FineBand.bounds : FineBand → Nat × Nat
  | .thirtyToSixty => (30, 60)
  | .sixtyToHundred => (60, 100)
  | .hundredToTwoHundred => (100, 200)
  | .twoHundredToThreeHundred => (200, 300)
  | .threeHundredToSixHundred => (300, 600)
  | .sixHundredToTwoThousand => (600, 2000)
  | .sevenHundredToTwentyOneHundred => (700, 2100)
  | .fifteenHundredToThreeThousand => (1500, 3000)

def FineBand.includes (band : FineBand) (dollars : Nat) : Prop :=
  band.bounds.1 ≤ dollars ∧ dollars ≤ band.bounds.2

inductive Section139Breach where
  | section102FirstParagraph | section98OtherCondition | alcoholInterlockRequirement
  | alcoholInterlockConditionsOfUse
  deriving DecidableEq

def Section139Breach.fineBand : Section139Breach → FineBand
  | .section102FirstParagraph | .section98OtherCondition => .hundredToTwoHundred
  | .alcoholInterlockRequirement | .alcoholInterlockConditionsOfUse => .fifteenHundredToThreeThousand

/-- These categories preserve the broad section 143 exclusions even where a
subparagraph does not fall within the narrower sections 143.1 and 144. -/
inductive SuspensionGround where
  | section180 | section185 | section1912 | section2024FirstParagraph1
  | section2024FirstParagraph2 | section2024FirstParagraph21 | section2024Other
  | section20241FirstParagraph1 | section20241Other | section2025 | anotherGround
  deriving DecidableEq

def SuspensionGround.intermediate : SuspensionGround → Prop
  | .section185 | .section1912 | .section2024FirstParagraph2 | .section2024FirstParagraph21 => True
  | _ => False

def SuspensionGround.aggravated : SuspensionGround → Prop
  | .section180 | .section2024FirstParagraph1 | .section20241FirstParagraph1 | .section2025 => True
  | _ => False

inductive DriverFineClass where
  | section143 | section1431 | section144
  deriving DecidableEq

def DriverFineClass.fineBand : DriverFineClass → FineBand
  | .section143 => .threeHundredToSixHundred
  | .section1431 => .sixHundredToTwoThousand
  | .section144 => .fifteenHundredToThreeThousand

/-- Section 145, second paragraph. -/
def heavyOperatorFine145Applies (isHeavyVehicleOperator driverLiableUnderFirstParagraph : Prop)
    (dollars : Nat) : Prop :=
  isHeavyVehicleOperator ∧ driverLiableUnderFirstParagraph ∧
    FineBand.sevenHundredToTwentyOneHundred.includes dollars


/-- Section 137. Contraventions of ss. 97 or 103 carry $30–$60. -/
def fine137Applies
    (contravenedSection97Or103 : Prop) (dollars : Nat) : Prop :=
  contravenedSection97Or103 ∧ FineBand.thirtyToSixty.includes dollars

/-- Section 137.1. Learner assistant violating s. 99 or specified assistance regulation faces $30–$60. -/
def fine1371Applies
    (assistedLearner contravenedSection99OrAssistanceRegulation : Prop) (dollars : Nat) : Prop :=
  assistedLearner ∧ contravenedSection99OrAssistanceRegulation ∧ FineBand.thirtyToSixty.includes dollars

/-- Section 138. First paragraph of s. 93 or s. 95 violation, $60–$100. -/
def fine138Applies
    (contravenedSection93Paragraph1Or95 : Prop) (dollars : Nat) : Prop :=
  contravenedSection93Paragraph1Or95 ∧ FineBand.sixtyToHundred.includes dollars

/-- Section 139. Ordinary licence breach $100–$200, specified alcohol interlock breach $1,500–$3,000. -/
def fine139Applies
    (breach : Section139Breach) (dollars : Nat) : Prop :=
  breach.fineBand.includes dollars

/-- Section 140. Section 96 violation, $200–$300. -/
def fine140Applies
    (contravenedSection96 : Prop) (dollars : Nat) : Prop :=
  contravenedSection96 ∧ FineBand.twoHundredToThreeHundred.includes dollars

/-- Section 140.1. Driver violating s. 99, referenced regulation, s. 99.1 or s. 100 faces $200–$300. -/
def fine1401Applies
    (driver contravenedEnumeratedRule : Prop) (dollars : Nat) : Prop :=
  driver ∧ contravenedEnumeratedRule ∧ FineBand.twoHundredToThreeHundred.includes dollars

/-- Section 141, second paragraph. The relevant cancellation or suspension
has ended. The person nevertheless drives without holding a licence. -/
def postSanctionDrivingQualifiesForAggravatedFine (operatedRoadVehicle noLicence
    priorSection180AlcoholOrDrugCancellationOrSuspensionEnded : Prop) : Prop :=
  operatedRoadVehicle ∧ noLicence ∧ priorSection180AlcoholOrDrugCancellationOrSuspensionEnded

/-- Section 141. Ordinary enumerated breaches face $300–$600. Unlicensed driving after specified alcohol/drug status ends carries $1,500–$3,000 instead. -/
def fine141Applies
    (ordinaryEnumeratedViolation qualifiesForPostSanctionBranch : Prop) (dollars : Nat) : Prop :=
  (qualifiesForPostSanctionBranch ∧ FineBand.fifteenHundredToThreeThousand.includes dollars) ∨ (ordinaryEnumeratedViolation ∧ ¬ qualifiesForPostSanctionBranch ∧ FineBand.threeHundredToSixHundred.includes dollars)

/-- Section 142. Knowing misinformation in licence application or s. 95 change, $300–$600. -/
def fine142Applies
    (knowinglyFalseOrMisleading licenceApplicationOrSection95Change : Prop) (dollars : Nat) : Prop :=
  knowinglyFalseOrMisleading ∧ licenceApplicationOrSection95Change ∧ FineBand.threeHundredToSixHundred.includes dollars

/-- Section 143. Ordinary suspension-related driving offence outside named exclusions, $300–$600. -/
def fine143Applies
    (contravenedSection105Paragraph1 : Prop) (ground : SuspensionGround) (dollars : Nat) : Prop :=
  contravenedSection105Paragraph1 ∧ ground = .anotherGround ∧ FineBand.threeHundredToSixHundred.includes dollars

/-- Section 143.1. Named independent grounds under ss. 185, 191.2 or s. 202.4(1)(2) or (2.1), $600–$2,000. -/
def fine1431Applies
    (contravenedSection105Paragraph1 : Prop) (ground : SuspensionGround) (dollars : Nat) : Prop :=
  contravenedSection105Paragraph1 ∧ ground.intermediate ∧ FineBand.sixHundredToTwoThousand.includes dollars

/-- Section 144. Named grounds under ss. 180, 202.4(1)(1), 202.4.1(1)(1) or 202.5, $1,500–$3,000. -/
def fine144Applies
    (contravenedSection105Paragraph1 : Prop) (ground : SuspensionGround) (dollars : Nat) : Prop :=
  contravenedSection105Paragraph1 ∧ ground.aggravated ∧ FineBand.fifteenHundredToThreeThousand.includes dollars

/-- Section 144.1. Wrong licence class allowed contrary to s. 106, $300–$600 or $700–$2,100 for heavy vehicle operator. -/
def fine1441Applies
    (ownerLesseeOrController allowedWrongLicenceClassContraryTo106 : Prop) (heavyOperator : Bool) (dollars : Nat) : Prop :=
  ownerLesseeOrController ∧ allowedWrongLicenceClassContraryTo106 ∧ (if heavyOperator then FineBand.sevenHundredToTwentyOneHundred.includes dollars else FineBand.threeHundredToSixHundred.includes dollars)

/-- Section 145. First paragraph mirrors driver fine ranges under ss. 143, 143.1 and 144. Heavy vehicle operator range modeled separately. -/
def fine145FirstParagraphApplies
    (contravenedSection106 driverLiableUnderSelectedSection : Prop) (driverFine : DriverFineClass) (dollars : Nat) : Prop :=
  contravenedSection106 ∧ driverLiableUnderSelectedSection ∧ driverFine.fineBand.includes dollars

/-- Section 146. Use of document confusable with official driving licence, $600–$2,000. -/
def fine146Applies
    (usedDocumentForRoadVehicleDriving confusableWithCompetentAuthorityLicence : Prop) (dollars : Nat) : Prop :=
  usedDocumentForRoadVehicleDriving ∧ confusableWithCompetentAuthorityLicence ∧ FineBand.sixHundredToTwoThousand.includes dollars

/-- Section 146.1. Section 94 violation, $600–$2,000. -/
def fine1461Applies
    (contravenedSection94 : Prop) (dollars : Nat) : Prop :=
  contravenedSection94 ∧ FineBand.sixHundredToTwoThousand.includes dollars

/-- Section 150.1. Uses P-40.1 s. 260.26 definition of recycler. -/
def recyclerForThisTitle
    (satisfiesConsumerProtectionAct26026 : Prop) : Prop :=
  satisfiesConsumerProtectionAct26026

end QuebecLaw.HighwaySafety.LicenceRecordsAndPenalties
