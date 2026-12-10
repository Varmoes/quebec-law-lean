namespace QuebecLaw.EnvironmentQuality.HistoricalSewerServiceRates

structure HistoricalScope where
  verifiedApplicableVersion : Prop

def restorationRequired36 (scope : HistoricalScope)
    (interruptionOrSuspensionCauseEnded : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (interruptionOrSuspensionCauseEnded)

def premisesAccess37 (scope : HistoricalScope)
    (qualifiedVisitor serviceRequirement : Prop) (minuteOfDay : Nat) : Prop :=
  scope.verifiedApplicableVersion ∧ (qualifiedVisitor ∧ serviceRequirement ∧ 480 ≤ minuteOfDay ∧ minuteOfDay ≤ 1260)

def complaintAvailable38 (scope : HistoricalScope)
    (subscriber believesServicePoorOrOperatorNoncompliant : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (subscriber ∧ believesServicePoorOrOperatorNoncompliant)

def effectiveRate39 (scope : HistoricalScope)
    (filedWithPermitApplication fixedByMinisterOrder : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (filedWithPermitApplication ∨ fixedByMinisterOrder)

def rateChangeGate40 (scope : HistoricalScope)
    (priorMinisterInformation completedFirstStage completedSecondStage : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (priorMinisterInformation ∧ completedFirstStage ∧ completedSecondStage)

def firstStage41 (scope : HistoricalScope)
    (form3Completed submittedToMinister : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (form3Completed ∧ submittedToMinister)

def secondStage42 (scope : HistoricalScope)
    (publicForm4 attestedByMunicipalClerkOrSecretaryTreasurer individualForm5 registeredMail receiptsSentToMinister statesTenDayWrittenObjection : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (((publicForm4 ∧ attestedByMunicipalClerkOrSecretaryTreasurer) ∨ (individualForm5 ∧ registeredMail ∧ receiptsSentToMinister)) ∧ statesTenDayWrittenObjection)

def rateOrderCriteria43 (scope : HistoricalScope)
    (actualCapitalAndMaintenanceCosts consideredPublicService : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (actualCapitalAndMaintenanceCosts ∧ consideredPublicService)

def ratesUniform44 (scope : HistoricalScope)
    (sameSubscriberClass sameSystem equalRates : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ ((sameSubscriberClass ∧ sameSystem) → equalRates)

def sharedDwellingApplies45 (scope : HistoricalScope)
    (sameDwelling sharedServiceDevices : Prop) (families : Nat) : Prop :=
  scope.verifiedApplicableVersion ∧ (sameDwelling ∧ sharedServiceDevices ∧ 2 ≤ families)

def meterRentalAtStatutoryRate46 (scope : HistoricalScope)
    (meterRental : Prop) (annualRental purchaseAndInstallationCost : Nat) : Prop :=
  scope.verifiedApplicableVersion ∧ (meterRental ∧ 10 * annualRental = purchaseAndInstallationCost)

def subscriptionTiming47 (scope : HistoricalScope)
    (otherwiseAgreed quarterlyOrSemiannualInstallments : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (otherwiseAgreed ∨ quarterlyOrSemiannualInstallments)

def writtenPermitApplication49 (scope : HistoricalScope)
    (written filedWithMinister applicableForm containsRequiredInformation : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (written ∧ filedWithMinister ∧ applicableForm ∧ containsRequiredInformation)

def transferFiling50 (scope : HistoricalScope)
    (ministerAuthorizedAlienation purchaserAndHolderSubmit form10 : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (ministerAuthorizedAlienation ∧ purchaserAndHolderSubmit ∧ form10)

def annualReport51 (scope : HistoricalScope)
    (submittedBeforeJanuary31 coversPriorYear form11 filedWithDepartment : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (submittedBeforeJanuary31 ∧ coversPriorYear ∧ form11 ∧ filedWithDepartment)

def contactNotice52 (scope : HistoricalScope)
    (addressOrTelephoneChanged sentToMinister : Prop) (daysSinceChange : Nat) : Prop :=
  scope.verifiedApplicableVersion ∧ (addressOrTelephoneChanged → sentToMinister ∧ daysSinceChange ≤ 30)

def extraterritorialRule53 (scope : HistoricalScope)
    (municipalSystemOutsideItsLimits actSection34AllowsApplication : Prop) (sectionNumber : Nat) : Prop :=
  scope.verifiedApplicableVersion ∧ (municipalSystemOutsideItsLimits ∧ actSection34AllowsApplication ∧ (sectionNumber = 24 ∨ sectionNumber = 28 ∨ (39 ≤ sectionNumber ∧ sectionNumber ≤ 51)))

def extraterritorialPermitAttachment54 (scope : HistoricalScope)
    (operatingPermitOutsideApplicantMunicipality attachedServedMunicipalCouncilNoObjectionResolution : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (operatingPermitOutsideApplicantMunicipality ∧ attachedServedMunicipalCouncilNoObjectionResolution)

def municipalReport55 (scope : HistoricalScope)
    (coveredMunicipality fulfillsSection51ApartFromForm usesForm12 : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (coveredMunicipality ∧ fulfillsSection51ApartFromForm ∧ usesForm12)

def municipalTerminationGate57 (scope : HistoricalScope)
    (extraterritorialOperationWrittenNotice givesReasons : Prop) (daysBeforeTermination : Nat) : Prop :=
  scope.verifiedApplicableVersion ∧ (extraterritorialOperationWrittenNotice ∧ givesReasons ∧ 30 ≤ daysBeforeTermination)

def administrativePenaltyGround58 (scope : HistoricalScope)
    (failureUnderSection58EnumeratedParagraphs : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (failureUnderSection58EnumeratedParagraphs)

def administrativePenaltyGround59 (scope : HistoricalScope)
    (systemPlanFailure unauthorizedSubscriberSuspension : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (systemPlanFailure ∨ unauthorizedSubscriberSuspension)

def administrativePenaltyGround60 (scope : HistoricalScope)
    (enumeratedServiceFailure enumeratedRateOrPaymentFailure : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (enumeratedServiceFailure ∨ enumeratedRateOrPaymentFailure)

def administrativePenaltyGround61 (scope : HistoricalScope)
    (enumeratedServiceFailure prohibitedSuspensionOrInterruption : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (enumeratedServiceFailure ∨ prohibitedSuspensionOrInterruption)

def administrativePenaltyGround62 (scope : HistoricalScope)
    (section22NotificationFailure disobeyedOrderUnder24Or38 : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (section22NotificationFailure ∨ disobeyedOrderUnder24Or38)

def offenceGround63 (scope : HistoricalScope)
    (enumeratedNoticeIdentificationOrReportingFailure : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (enumeratedNoticeIdentificationOrReportingFailure)

def offenceGround64 (scope : HistoricalScope)
    (section11Failure section32SuspensionWithoutConditions : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (section11Failure ∨ section32SuspensionWithoutConditions)

def offenceGround65 (scope : HistoricalScope)
    (enumeratedServiceOrRateContravention failedToPreventWaterConsumptionWhenRequired : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (enumeratedServiceOrRateContravention ∨ failedToPreventWaterConsumptionWhenRequired)

def offenceGround66 (scope : HistoricalScope)
    (enumeratedServiceContravention failedToStopDiscoveredLeakPromptly : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (enumeratedServiceContravention ∨ failedToStopDiscoveredLeakPromptly)

def offenceGround67 (scope : HistoricalScope)
    (declarationInformationOrDocumentUnderRegulation falseOrMisleading : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (declarationInformationOrDocumentUnderRegulation ∧ falseOrMisleading)

def offenceGround68 (scope : HistoricalScope)
    (section22ParagraphOneContravention disobeyedOrderUnder24Or38 : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (section22ParagraphOneContravention ∨ disobeyedOrderUnder24Or38)

def residualOffenceGround69 (scope : HistoricalScope)
    (contravenesOtherRequirement otherPenaltyProvidedByDivisionOrAct : Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (contravenesOtherRequirement ∧ ¬ otherPenaltyProvidedByDivisionOrAct)


def restorationCharge36 (scope : HistoricalScope) (requestedAfterSection32Suspension : Prop)
    (chargeCents : Nat) : Prop :=
  scope.verifiedApplicableVersion ∧ requestedAfterSection32Suspension ∧ chargeCents ≤ 1000

def visitorIdentification37 (scope : HistoricalScope) (employeeOrMandatary carriesIdentification :
    Prop) : Prop :=
  scope.verifiedApplicableVersion ∧ (employeeOrMandatary → carriesIdentification)

def objectionTimely42 (scope : HistoricalScope) (writtenToMinister : Prop) (elapsedDays : Nat) :
    Prop :=
  scope.verifiedApplicableVersion ∧ writtenToMinister ∧ elapsedDays ≤ 10

/-- For a qualifying shared dwelling, returns the numerator in half subscriptions. -/
def halfSubscriptionUnits45 (additionalFamilies : Nat) : Nat := 2 + additionalFamilies

inductive ServiceType
  | waterworks | sewer
  deriving DecidableEq

def applicationAndPermitForms49 : ServiceType → Nat × Nat
  | .waterworks => (6, 8)
  | .sewer => (7, 9)

inductive AdministrativePenaltyProvision
  | s58 | s59 | s60 | s61 | s62
  deriving DecidableEq

def administrativePenaltyDollars : AdministrativePenaltyProvision → Bool → Nat
  | .s58, naturalPerson => if naturalPerson then 250 else 1000
  | .s59, naturalPerson => if naturalPerson then 350 else 1500
  | .s60, naturalPerson => if naturalPerson then 500 else 2500
  | .s61, naturalPerson => if naturalPerson then 750 else 3500
  | .s62, naturalPerson => if naturalPerson then 2000 else 10000

inductive OffenceProvision
  | s63 | s64 | s65 | s66 | s67 | s68 | s69
  deriving DecidableEq

def fineDollars : OffenceProvision → Bool → Nat × Nat
  | .s63, naturalPerson | .s69, naturalPerson =>
    if naturalPerson then (1000, 100000) else (3000, 600000)
  | .s64, naturalPerson => if naturalPerson then (2000, 100000) else (6000, 600000)
  | .s65, naturalPerson => if naturalPerson then (2500, 250000) else (7500, 1500000)
  | .s66, naturalPerson => if naturalPerson then (4000, 250000) else (12000, 1500000)
  | .s67, naturalPerson => if naturalPerson then (5000, 500000) else (15000, 3000000)
  | .s68, naturalPerson => if naturalPerson then (10000, 1000000) else (30000, 6000000)

def optionalImprisonmentMonths : OffenceProvision → Bool → Option Nat
  | .s67, true => some 18
  | .s68, true => some 36
  | _, _ => none

end QuebecLaw.EnvironmentQuality.HistoricalSewerServiceRates
