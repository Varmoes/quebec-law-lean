/-! Partial Highway Safety Code heavy vehicle operations. -/
namespace QuebecLaw.HighwaySafety.HeavyVehicleOperations

def inspectionRecordsMustBeSuppliedImmediately
    (duringWorkingHours peaceOfficerRequested : Prop) : Prop :=
  duringWorkingHours ∧ peaceOfficerRequested

def paperRecordsReturnCompliant (daysToReturn : Nat) (acknowledgedAsPrescribed : Prop) : Prop :=
  daysToReturn ≤ 14 ∧ acknowledgedAsPrescribed

def detentionOrderResponseCompliant (orderIssued driverCompliedImmediately : Prop) : Prop :=
  orderIssued → driverCompliedImmediately

inductive CrossingExcludedRule where
  | code462Through4701 | code471Paragraph1Subparagraph4 | code473Through4731
  | code474ExceptAmberParagraph | code4741And4742 | chapterIIExceptRetainedRules
  | regulationOnDimensionsAndLoadedMass | heavyVehicleAct
  deriving DecidableEq

inductive CrossingRetainedRule where
  | amberParagraphOf474 | code5196 | firstTwoSubparagraphsOf51981FirstParagraph
  | firstTwoSubparagraphsOf519211FirstParagraph
  deriving DecidableEq

def crossingExemptionApplies (validlyUsingCrossing : Prop) (_ : CrossingExcludedRule) :
    Prop := validlyUsingCrossing

/-- These rules are retained by the crossing carve-out. Their ordinary substantive
application and, for the amber rule, adaptations are determined independently. -/
def crossingRetainsRule (_ : CrossingRetainedRule) : Prop := True

def fatigueProgramAuthorizationMayIssue (operatorApplied prescribedProgram
    regulatedAuthorizationConditionsMet : Prop) : Prop :=
  operatorApplied ∧ prescribedProgram ∧ regulatedAuthorizationConditionsMet

inductive RegulationsFineBand where
  | ninetyTo270 | oneTwentyFiveTo375 | oneFiftyTo450 | oneSeventyFiveTo525
  | twoFiftyTo750 | threeHundredTo900 | threeFiftyTo1050 | sevenHundredTo2100
  deriving DecidableEq

def RegulationsFineBand.bounds : RegulationsFineBand → Nat × Nat
  | .ninetyTo270 => (90, 270)
  | .oneTwentyFiveTo375 => (125, 375)
  | .oneFiftyTo450 => (150, 450)
  | .oneSeventyFiveTo525 => (175, 525)
  | .twoFiftyTo750 => (250, 750)
  | .threeHundredTo900 => (300, 900)
  | .threeFiftyTo1050 => (350, 1050)
  | .sevenHundredTo2100 => (700, 2100)

def RegulationsFineBand.includes (band : RegulationsFineBand) (amount : Nat) : Prop :=
  band.bounds.1 ≤ amount ∧ amount ≤ band.bounds.2

inductive EquipmentOffenceCategory where
  | driverOrdinary | ownerOrOperatorOrdinary | driverSection441 | ownerOrOperatorSection441
  deriving DecidableEq

def EquipmentOffenceCategory.amount : EquipmentOffenceCategory → RegulationsFineBand
  | .driverOrdinary => .ninetyTo270
  | .ownerOrOperatorOrdinary => .oneSeventyFiveTo525
  | .driverSection441 => .oneFiftyTo450
  | .ownerOrOperatorSection441 => .threeHundredTo900

inductive OperationalOffenceCategory where
  | ordinaryDriver | seriousDriver | operator
  deriving DecidableEq

def OperationalOffenceCategory.amount : OperationalOffenceCategory → RegulationsFineBand
  | .ordinaryDriver => .oneSeventyFiveTo525
  | .seriousDriver => .sevenHundredTo2100
  | .operator => .threeFiftyTo1050

inductive CircleCheckOffence where
  | noRequiredCheckOrObservations | lateHeavyCheck | lateCoachInspection
  | checkReportViolation | defectListsMissingOrDocumentsRefused | requiredReportNotOnBoard
  deriving DecidableEq


/-- Section 519.25. Retention, prescribed location, regulated accessibility, immediate production and paper return. -/
def operatorRecordkeepingCompliant
    (allRecordsAndRegisterKeptAtPrescribedPlace standardsMet missingRecordsMadeAvailableOrForwardedAndReceivedOnTime : Prop) : Prop :=
  allRecordsAndRegisterKeptAtPrescribedPlace ∧ standardsMet ∧ missingRecordsMadeAvailableOrForwardedAndReceivedOnTime

/-- Section 519.26. Operator obtains and supplier transmits driver duty records. -/
def suppliedDriverRecordsCompliant
    (operatorObtainsLogs supplierTransmitsLogs regulatoryMethodFollowed : Prop) : Prop :=
  operatorObtainsLogs ∧ supplierTransmitsLogs ∧ regulatoryMethodFollowed

/-- Section 519.27. Operator ensures driver complies with station attendance obligation. -/
def inspectionStationComplianceDutyMet
    (operatorEnsuredDriverCompliedWithSection4701 : Prop) : Prop :=
  operatorEnsuredDriverCompliedWithSection4701

/-- Section 519.28. Officer may order detention pending compliance at operator's expense. Driver must comply immediately and responsibility persists. -/
def dangerousGoodsDetentionOrderPermitted
    (peaceOfficerFoundRegulatoryContravention vehicleCoveredByProvision : Prop) : Prop :=
  peaceOfficerFoundRegulatoryContravention ∧ vehicleCoveredByProvision

/-- Section 519.29. Attribution of qualifying offence, subject to due diligence defence. -/
def offenceAttributableToOwnerOrOperator
    (qualifyingProceeding agentMandataryOrEmployeeOffenceProved dueDiligenceEstablished : Prop) : Prop :=
  qualifyingProceeding ∧ agentMandataryOrEmployeeOffenceProved ∧ ¬ dueDiligenceEstablished

/-- Section 519.29.1. Maintainer can designate signed crossing at qualifying intersection, municipality requires minister consent. -/
def crossingDesignationCompliant
    (maintainsPublicHighway appropriateSignage designatorIsMunicipality ministerAuthorized qualifyingIntersection : Prop) : Prop :=
  maintainsPublicHighway ∧ appropriateSignage ∧ (designatorIsMunicipality → ministerAuthorized) ∧ qualifyingIntersection

/-- Section 519.29.2. Signed right-angle crossing for eligible destinations. Categorical exclusions and retained exceptions modeled separately. -/
def heavyVehicleCrossingUsePermitted
    (appropriateSign rightAngle continuesOnEligibleRoadOrAccessesPrivateProperty : Prop) : Prop :=
  appropriateSign ∧ rightAngle ∧ continuesOnEligibleRoadOrAccessesPrivateProperty

/-- Section 519.30. Société may appoint operators or schools to administer nonmedical qualification exams. -/
def examinationAppointmentAllowed
    (appointedBySociete operatorOrHeavyVehicleSchool conditionsMet medicalExam : Prop) : Prop :=
  appointedBySociete ∧ operatorOrHeavyVehicleSchool ∧ conditionsMet ∧ ¬ medicalExam

/-- Section 519.31. Permits for departures from driving and rest rules, and distinct fatigue program authorization. -/
def drivingHoursPermitMayIssue
    (operatorRequested regulatoryConditionsMet reasonDurationScheduleAndSafetyTerms : Prop) : Prop :=
  operatorRequested ∧ regulatoryConditionsMet ∧ reasonDurationScheduleAndSafetyTerms

/-- Section 519.31.1. Approval on request by director with application for vehicle operating in Québec. -/
def externalPermitApprovalAllowed
    (requestedByDirectorReceivingApplication heavyVehicleWillOperateInQuebec regulatoryConditionsAndProcedureMet : Prop) : Prop :=
  requestedByDirectorReceivingApplication ∧ heavyVehicleWillOperateInQuebec ∧ regulatoryConditionsAndProcedureMet

/-- Section 519.31.2. Written notice and permit breach or safety ground for amendment, suspension, revocation or withdrawal of approval. -/
def permitChangeOrWithdrawalPermitted
    (operatorGivenWrittenNotice operatorOrDriverBreach healthOrSafetyJeopardizedOrLikely : Prop) : Prop :=
  operatorGivenWrittenNotice ∧ (operatorOrDriverBreach ∨ healthOrSafetyJeopardizedOrLikely)

/-- Section 519.31.3. Société amends permit to remove authority for province withdrawing approval. -/
def provincialPermitAmendmentRequired
    (otherProvinceWithdrewApprovalForSocietePermit : Prop) : Prop :=
  otherProvinceWithdrewApprovalForSocietePermit

/-- Section 519.32. Only the fine prescribed by this chapter applies to covered offence. -/
def chapterFineOnlyApplies
    (codeOffenceCoveredByThisChapter : Prop) : Prop :=
  codeOffenceCoveredByThisChapter

/-- Section 519.33. Driver and owner/operator equipment fines, with separate s. 441 scale. -/
def heavyVehicleEquipmentFineApplies
    (category : EquipmentOffenceCategory) (offenceElementsEstablished : Prop) (dollars : Nat) : Prop :=
  offenceElementsEstablished ∧ category.amount.includes dollars

/-- Section 519.34. Distinct driver general, driver serious and operator bands. -/
def heavyVehicleDutyFineApplies
    (category : OperationalOffenceCategory) (offenceElementsEstablished : Prop) (dollars : Nat) : Prop :=
  offenceElementsEstablished ∧ category.amount.includes dollars

/-- Section 519.35. Minor defect report violation $175–$525, major $350–$1,050. -/
def unreportedDefectFineApplies
    (majorDefect : Bool) (heavyVehicleDriverFailedOrRefusedToReportUnder5195 : Prop) (dollars : Nat) : Prop :=
  heavyVehicleDriverFailedOrRefusedToReportUnder5195 ∧ (if majorDefect then RegulationsFineBand.threeFiftyTo1050.includes dollars else RegulationsFineBand.oneSeventyFiveTo525.includes dollars)

/-- Section 519.36. Registration violation $125–$375 for driver and $250–$750 for owner. -/
def noncompliantRegistrationFineApplies
    (driver : Bool) (offenceElementsEstablished : Prop) (dollars : Nat) : Prop :=
  offenceElementsEstablished ∧ (if driver then RegulationsFineBand.oneTwentyFiveTo375.includes dollars else RegulationsFineBand.twoFiftyTo750.includes dollars)

/-- Section 519.37. Section 474 breach, $175–$525 driver or $350–$1,050 operator. -/
def section474HeavyVehicleFineApplies
    (driver : Bool) (offenceElementsEstablished : Prop) (dollars : Nat) : Prop :=
  offenceElementsEstablished ∧ (if driver then RegulationsFineBand.oneSeventyFiveTo525.includes dollars else RegulationsFineBand.threeFiftyTo1050.includes dollars)

/-- Section 519.38. Driver s. 248 breach $175–$525. -/
def section248HeavyVehicleFineApplies
    (heavyVehicleDriverContravenedSection248 : Prop) (dollars : Nat) : Prop :=
  heavyVehicleDriverContravenedSection248 ∧ RegulationsFineBand.oneSeventyFiveTo525.includes dollars

/-- Section 519.39. Six enumerated circle-check and specific coach inspection breaches, $350–$1,050. -/
def circleCheckFineApplies
    (_ : CircleCheckOffence) (heavyDriverCommittedListedBreach : Prop) (dollars : Nat) : Prop :=
  heavyDriverCommittedListedBreach ∧ RegulationsFineBand.threeFiftyTo1050.includes dollars

/-- Section 519.40. Wrong class, use or another vehicle’s plate, $250–$750. -/
def wrongRegistrationUseFineApplies
    (ownerOperatesOrAllowsWrongClassOrUse driverOperatesWithOtherVehiclesPlate : Prop) (dollars : Nat) : Prop :=
  (ownerOperatesOrAllowsWrongClassOrUse ∨ driverOperatesWithOtherVehiclesPlate) ∧ RegulationsFineBand.twoFiftyTo750.includes dollars

/-- Section 519.41. Owner s. 266/268 breach $175–$525, covered owner/operator violations $350–$1,050. -/
def ownerOperatorEquipmentFineApplies
    (underFirstParagraphOwnerOnly : Bool) (offenceElementsEstablished : Prop) (dollars : Nat) : Prop :=
  offenceElementsEstablished ∧ (if underFirstParagraphOwnerOnly then RegulationsFineBand.oneSeventyFiveTo525.includes dollars else RegulationsFineBand.threeFiftyTo1050.includes dollars)

/-- Section 519.42. Notified owner/operator permitting covered driver faces $700–$2,100 if stated ss. 143 and 144 fine condition met. -/
def notifiedOperationFineApplies
    (ownerOperatorInformedUnder5197 allowedCoveredDriver specifiedDriverFineConditionMet : Prop) (dollars : Nat) : Prop :=
  ownerOperatorInformedUnder5197 ∧ allowedCoveredDriver ∧ specifiedDriverFineConditionMet ∧ RegulationsFineBand.sevenHundredTo2100.includes dollars

/-- Section 519.43. Owner/operator breach of s. 531(2) or 532 $350–$1,050. -/
def inspectionOrderFineApplies
    (ownerOrOperatorContravened531Paragraph2Or532 : Prop) (dollars : Nat) : Prop :=
  ownerOrOperatorContravened531Paragraph2Or532 ∧ RegulationsFineBand.threeFiftyTo1050.includes dollars

/-- Section 519.44. Specified driver offences $350–$1,050 and listed hours or records offences $700–$2,100. -/
def driverOrRecordsFineApplies
    (driverSpecificOffence : Bool) (offenceElementsEstablished : Prop) (dollars : Nat) : Prop :=
  offenceElementsEstablished ∧ (if driverSpecificOffence then RegulationsFineBand.threeFiftyTo1050.includes dollars else RegulationsFineBand.sevenHundredTo2100.includes dollars)

end QuebecLaw.HighwaySafety.HeavyVehicleOperations
