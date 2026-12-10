namespace QuebecLaw.HighwaySafety.LicenceSuspensions

/-- Section 155. Recycler register contents, format and retention. -/
def recyclerRecord
    (meetsPrescribedFormAndRetention vehicleAndMajorPartIdentifiersRecorded acquisitionsAndSalesRecordedWithContacts : Prop) : Prop :=
  meetsPrescribedFormAndRetention ∧ vehicleAndMajorPartIdentifiersRecorded ∧ acquisitionsAndSalesRecordedWithContacts

/-- Section 156. Legal inspection authority and employee identification. -/
def recyclerInspectionLegalGate
    (peaceOfficer designatedSocieteEmployee reasonableTime : Prop)
    (actingAsSocieteEmployee identifiesAndShowsCredentials : Prop) : Prop :=
  (peaceOfficer ∨ designatedSocieteEmployee) ∧ reasonableTime ∧ (actingAsSocieteEmployee → identifiesAndShowsCredentials)

/-- Section 161.1. Dealer registration and temporary-registration compliance. -/
def dealerRegistrationDuty
    (hasConsumerProtectionActPermit authorizedBySociete followsRegistrationAndTemporaryRegistrationConditions : Prop) : Prop :=
  hasConsumerProtectionActPermit ∧ authorizedBySociete → followsRegistrationAndTemporaryRegistrationConditions

/-- Section 165. Fine for failure to keep required register or entries. -/
def recyclerRecordOffenceFine
    (fineDollars : Nat)
    (recycler noRequiredRegister omittedRequiredInformation : Prop) : Prop :=
  recycler ∧ (noRequiredRegister ∨ omittedRequiredInformation) ∧ 600 ≤ fineDollars ∧ fineDollars ≤ 2000

/-- Section 166. Fine for dealer registration breach. -/
def dealerRegistrationOffenceFine
    (fineDollars : Nat)
    (roadVehicleDealerContravened161Point1 : Prop) : Prop :=
  roadVehicleDealerContravened161Point1 ∧ 600 ≤ fineDollars ∧ fineDollars ≤ 2000

/-- Section 166.1. Territorial reach of accident title. -/
def accidentTitleTerritory
    (onAnyRoadOrLand : Prop) : Prop :=
  onAnyRoadOrLand

/-- Section 167. Accident definition. -/
def accidentDefinition
    (injuryOrDamageCausedByMovingRoadVehicle : Prop) : Prop :=
  injuryOrDamageCausedByMovingRoadVehicle

/-- Section 168. Remain or immediately return, and render assistance. -/
def driverDutiesAtAccident
    (involvedDriver remainsAtScene immediatelyReturns : Prop)
    (providesNecessaryAssistanceToHarmedPersons : Prop) : Prop :=
  involvedDriver → (remainsAtScene ∨ immediatelyReturns) ∧ providesNecessaryAssistanceToHarmedPersons

/-- Section 169. Call a peace officer when a person is injured. -/
def bodilyInjuryNotification
    (involvedDriver personSustainedBodilyInjury calledPeaceOfficer : Prop) : Prop :=
  involvedDriver ∧ personSustainedBodilyInjury → calledPeaceOfficer

/-- Section 170. Driver’s required accident particulars. -/
def requiredAccidentInformation
    (driverNameAndAddress licenceNumber registeredOwnerNameAndAddress : Prop)
    (insuranceOrSolvencyCertificate plateNumber : Prop) : Prop :=
  driverNameAndAddress ∧ licenceNumber ∧ registeredOwnerNameAndAddress ∧ insuranceOrSolvencyCertificate ∧ plateNumber

/-- Section 171. Reporting rule where the damaged property owner cannot be reached nearby. -/
def unattendedPropertyOrAnimalReport
    (animalWeightKg : Nat)
    (unattendedVehicle otherInanimateObject ownerOrRepresentativeUnreachableAtOrNearScene : Prop)
    (promptlyReportsToNearestPoliceStationWithRequiredInformation : Prop) : Prop :=
  (25 < animalWeightKg ∨ unattendedVehicle ∨ otherInanimateObject) ∧ ownerOrRepresentativeUnreachableAtOrNearScene → promptlyReportsToNearestPoliceStationWithRequiredInformation

/-- Section 172. Owner’s prompt notification of total destruction. -/
def destroyedVehicleNotice
    (vehicleTotallyDestroyedByAccident ownerPromptlyNotifiesSociete : Prop) : Prop :=
  vehicleTotallyDestroyedByAccident → ownerPromptlyNotifiesSociete

/-- Section 173. Eight-day Société report for attending peace officer. -/
def officerAccidentReport
    (daysUntilReported : Nat)
    (officerAttendedAccident statutoryReportException reportCompliesWithRegulation : Prop) : Prop :=
  officerAttendedAccident ∧ ¬ statutoryReportException → reportCompliesWithRegulation ∧ daysUntilReported ≤ 8

/-- Section 174. Insurer report where no peace officer is informed. -/
def insurerAccidentReport
    (insurerNotified peaceOfficerInformed statutoryReportException : Prop)
    (insurerInformedSociete : Prop) : Prop :=
  insurerNotified ∧ ¬ peaceOfficerInformed ∧ ¬ statutoryReportException → insurerInformedSociete

/-- Section 175. Coroner’s report to Société. -/
def coronerReportCopy
    (coronerInvestigatedOrHeldInquest sentReportCopyToSociete : Prop) : Prop :=
  coronerInvestigatedOrHeldInquest → sentReportCopyToSociete

/-- Section 176. Exception to peace officer and insurer report duties. -/
def propertyOnlyReportException
    (onlyPropertyDamage noFailureToRemain regulationRequiresReport : Prop) : Prop :=
  onlyPropertyDamage ∧ noFailureToRemain ∧ ¬ regulationRequiresReport

/-- Section 177. Fine for owner or insurer notice breach. -/
def noticeBreachFine
    (fineDollars : Nat)
    (contravened172Or174 : Prop) : Prop :=
  contravened172Or174 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 200

end QuebecLaw.HighwaySafety.LicenceSuspensions
