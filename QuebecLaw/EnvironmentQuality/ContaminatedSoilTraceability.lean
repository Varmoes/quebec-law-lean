namespace QuebecLaw.EnvironmentQuality.ContaminatedSoilTraceability

-- Sections 1–7
def traceabilityPurposeSatisfied (tracked receivedAtPermittedSite : Prop) : Prop :=
  tracked ∧ receivedAtPermittedSite

def soilWithinTraceabilityScope (soilOrQualifyingSediment humanActivityContamination
    transportedToOrByAircraft : Prop) : Prop :=
  soilOrQualifyingSediment ∧ humanActivityContamination ∧ ¬ transportedToOrByAircraft

def delayedSoilScopeGate (storageSituationEnded transportedForDischargeAwayFromOrigin : Prop) :
    Prop :=
  storageSituationEnded ∧ transportedForDischargeAwayFromOrigin

def dedicatedFacilityScopeGate (departureFromQualifiedFacility
    transportedForDischargeAwayFromOrigin : Prop) : Prop :=
  departureFromQualifiedFacility ∧ transportedForDischargeAwayFromOrigin

inductive OriginalParty
  | soilOwner | linearInfrastructureProjectOwner | accidentalReleaseCauser
  deriving DecidableEq

def projectOwnerClassified (requestsWork financesWork setsDeadlines : Prop) : Prop :=
  requestsWork ∧ financesWork ∧ setsDeadlines

def delegationAvailable (eligibleDelegator prescribedSystemRequirement section22FirstParagraphDuty
    section22ThirdParagraphProhibits : Prop) : Prop :=
  eligibleDelegator ∧ (prescribedSystemRequirement ∨ section22FirstParagraphDuty) ∧
    ¬ section22ThirdParagraphProhibits

def temporaryReceivingSiteSlipGate (temporarilyReceived siteIsShipOrTrain refused : Prop) :
    Prop :=
  temporarilyReceived ∧ ¬ siteIsShipOrTrain ∧ ¬ refused

def returnArrivalRequirementsApply (siteManagerReturnsToOrigin : Prop) : Prop :=
  siteManagerReturnsToOrigin

def electronicFilingComplies (usesPrescribedSystem signatureRequired electronicSignature : Prop) :
    Prop :=
  usesPrescribedSystem ∧ (signatureRequired → electronicSignature)

-- Sections 8–16. Model quantity input in kilograms and dates as YYYYMMDD.
def quantityAbove200Tonnes (kilograms : Nat) : Prop := 200000 < kilograms

def registrationRequired (kilograms : Nat) (originalParty carrier carrierRuleInForce
    authorizedRepresentative ordinaryReceivingSiteManager qualifiedAttestor : Prop) : Prop :=
  (quantityAbove200Tonnes kilograms ∧ (originalParty ∨ (carrier ∧ carrierRuleInForce))) ∨
    authorizedRepresentative ∨ ordinaryReceivingSiteManager ∨ qualifiedAttestor

def lowQuantityDelegationRequired (kilograms : Nat) (originalPartyRegistered : Prop) : Prop :=
  kilograms ≤ 200000 ∧ ¬ originalPartyRegistered

def siteManagerRegistrationTimely (hoursBeforeTransport : Nat) : Prop :=
  72 ≤ hoursBeforeTransport

def registrantInformationComplies (identityDataForLegalForm requiredConsent : Prop) : Prop :=
  identityDataForLegalForm ∧ requiredConsent

def receivingSiteRegistrationComplies (indicatesExemptionStatus coveredDocument
    copyProvidedToMinister : Prop) : Prop :=
  indicatesExemptionStatus ∧ (coveredDocument → copyProvidedToMinister)

def registrationUpdateComplies (daysSinceKnowledge : Nat)
    (notifiedMinister communicationConsent : Prop) : Prop :=
  daysSinceKnowledge ≤ 7 ∧ notifiedMinister ∧ communicationConsent

def originalTrackingSlipComplies (completedBeforeDeparture applicableFieldsPresent
    signedDated completenessAndAccuracyStatement : Prop) : Prop :=
  completedBeforeDeparture ∧ applicableFieldsPresent ∧ signedDated ∧ completenessAndAccuracyStatement

def trackingSlipParagraphRequired (paragraph : Nat)
    (linearInfrastructure unexpectedOrAccidental : Bool) : Prop :=
  if unexpectedOrAccidental then paragraph ∈ [1, 2, 3, 5, 6, 7, 10, 11, 12]
  else paragraph ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12].filter
    (fun number => !linearInfrastructure || number != 4))

def trackingSlipResponsibleParty (accidentalRelease linearInfrastructure : Bool) : OriginalParty :=
  if accidentalRelease then .accidentalReleaseCauser
  else if linearInfrastructure then .linearInfrastructureProjectOwner else .soilOwner

def firstTransportNoticeComplies (givenBySlipSignatory beforeFirstDeparture
    includesTotalEstimatedQuantity : Prop) : Prop :=
  givenBySlipSignatory ∧ beforeFirstDeparture ∧ includesTotalEstimatedQuantity

def attestorQualified (professionalOrProfessionallyAuthorized sciencePostsecondaryDiploma
    atLeastFiveYearsExperience independentOfListedPeople accreditedCertification : Prop) : Prop :=
  professionalOrProfessionallyAuthorized ∨
    (sciencePostsecondaryDiploma ∧ atLeastFiveYearsExperience ∧ independentOfListedPeople) ∨
    accreditedCertification

def finalAttestationComplies (estimatedKilograms daysAfterLastTransport : Nat)
    (signatoryFiled qualifiedAttestor attestsEveryOffsiteTransportTracked : Prop) : Prop :=
  quantityAbove200Tonnes estimatedKilograms →
    daysAfterLastTransport ≤ 15 ∧ signatoryFiled ∧ qualifiedAttestor ∧
      attestsEveryOffsiteTransportTracked

-- Sections 17–24
def carrierLoadingEntryRequired (kilograms : Nat) (ruleInForce sameAddressReceivingSiteMove : Prop) :
    Prop :=
  ruleInForce ∧ quantityAbove200Tonnes kilograms ∧ ¬ sameAddressReceivingSiteMove

def agreementConfirmationComplies (kilograms : Nat)
    (managerConfirmedToMinisterBeforeDeparture agreedWithSection14Signatory : Prop) : Prop :=
  quantityAbove200Tonnes kilograms →
    managerConfirmedToMinisterBeforeDeparture ∧ agreedWithSection14Signatory

def receivingSiteSlipComplies (siteIsShipOrTrain preDischargeInformation
    promptPostDischargeQuantity signedDated accuracyStatement : Prop) : Prop :=
  ¬ siteIsShipOrTrain → preDischargeInformation ∧ promptPostDischargeQuantity ∧
    signedDated ∧ accuracyStatement

def prematureDischargeProhibited (ruleInForce siteIsShipOrTrain preDischargeRequirementsMet : Prop) :
    Prop :=
  ruleInForce ∧ ¬ siteIsShipOrTrain ∧ ¬ preDischargeRequirementsMet

def refusalDocumentationComplies (siteIsShipOrTrain refused originalSlipReason newSlipReason : Prop) :
    Prop :=
  ¬ siteIsShipOrTrain → refused → originalSlipReason ∧ newSlipReason

def outsideQuebecReceiptComplies (hoursAfterDischarge : Nat)
    (authorizedPersonPresent signedDatedReceiptWithQuantity ministerReceived slipComplete
      delegated destinationManagerOrEmployee : Prop) : Prop :=
  authorizedPersonPresent ∧ signedDatedReceiptWithQuantity ∧ hoursAfterDischarge ≤ 24 ∧
    ministerReceived ∧ slipComplete ∧ (delegated → ¬ destinationManagerOrEmployee)

def shipOrTrainSlipComplies (coveredDischarge completedBeforeDischarge allFiveFields : Prop) : Prop :=
  coveredDischarge → completedBeforeDischarge ∧ allFiveFields

def locationTrackingRequired (kilograms : Nat)
    (ruleInForce transportedByShipOrTrain sameAddressReceivingSiteMove : Prop) : Prop :=
  ruleInForce ∧ quantityAbove200Tonnes kilograms ∧
    ¬ transportedByShipOrTrain ∧ ¬ sameAddressReceivingSiteMove

-- Sections 25–36. Classification of individual violations is external.
inductive SanctionGroup
  | first | second | third | fourth | fifth | residual
  deriving DecidableEq

def administrativePenaltyDollars (group : SanctionGroup) (naturalPerson : Bool) : Nat :=
  let amounts := match group with
    | .first => (500, 2500)
    | .second => (750, 3500)
    | .third => (1000, 5000)
    | .fourth => (1500, 7500)
    | .fifth => (2000, 10000)
    | .residual => (250, 1000)
  if naturalPerson then amounts.1 else amounts.2

def offenceFineDollars (group : SanctionGroup) (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then
    match group with
    | .first => (2500, 250000)
    | .second => (4000, 250000)
    | .third => (5000, 500000)
    | .fourth => (8000, 500000)
    | .fifth => (10000, 1000000)
    | .residual => (1000, 100000)
  else
    match group with
    | .first => (7500, 1500000)
    | .second => (12000, 1500000)
    | .third => (15000, 3000000)
    | .fourth => (24000, 3000000)
    | .fifth => (30000, 6000000)
    | .residual => (3000, 600000)

def residualAdministrativePenaltyAvailable (violation otherAdministrativePenaltyProvided : Prop) :
    Prop :=
  violation ∧ ¬ otherAdministrativePenaltyProvided

def residualOffenceFineAvailable (violation otherFineInDivisionOrAct : Prop) : Prop :=
  violation ∧ ¬ otherFineInDivisionOrAct

-- Section 37, archived phase-in.
def initialOriginTransportPhase (transportDate workStart kilograms : Nat)
    (fromOrigin : Prop) : Prop :=
  20211101 ≤ transportDate ∧ transportDate < 20220101 ∧ 20211101 ≤ workStart ∧
    5000000 ≤ kilograms ∧ fromOrigin

def laterOriginQuantityAndContractsGate (kilograms : Nat) (enumeratedContractCase : Prop) : Prop :=
  1000000 ≤ kilograms ∧ enumeratedContractCase

def fullTransportationPhase (transportDate : Nat) : Prop := 20230101 ≤ transportDate

end QuebecLaw.EnvironmentQuality.ContaminatedSoilTraceability
