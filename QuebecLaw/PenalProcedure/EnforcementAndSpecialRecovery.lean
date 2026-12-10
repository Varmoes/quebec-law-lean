import Std.Internal.Rat

namespace QuebecLaw.PenalProcedure.EnforcementAndSpecialRecovery

open Std.Internal (Rat mkRat)

/-- Article 348. The cap uses the legally computed duration of two years less one day. -/
def sameOffenceTermWithinCap (totalDays statutoryCapDays : Nat) : Prop :=
  totalDays ≤ statutoryCapDays

/-- Article 349. Each sentence for nonpayment is served continuously. -/
def nonpaymentSentenceConforms (servedWithoutInterruption : Prop) : Prop :=
  servedWithoutInterruption

/-- Article 350. Nonpayment imprisonment starts when the ordinary sentence ends. -/
def nonpaymentTermStarts (ordinarySentenceExpiry : Nat) : Nat := ordinarySentenceExpiry

/-- Article 351. Both statutory grounds require consecutive imprisonment. -/
def consecutiveTermsRequired (imposingDefaultTermWhileDetained multipleDefaultSums : Prop) :
    Prop :=
  imposingDefaultTermWhileDetained ∨ multipleDefaultSums

/-- Article 352. The warrant must indicate the term of imprisonment. -/
def termIndicatedInWarrant (termInWarrant : Option Nat) : Prop := termInWarrant.isSome

/-- Article 353. The time boundary is an independently calculated five-year expiry. -/
def unexecutedCommittalWarrantNull (fiveYearPeriodExpired validRenewal : Prop) : Prop :=
  fiveYearPeriodExpired ∧ ¬ validRenewal

def committalWarrantMayBeRenewed (beforeExpiry issuingOrSameDistrictJudge : Prop) : Prop :=
  beforeExpiry ∧ issuingOrSameDistrictJudge

structure ArrestNoticeFacts where
  identityAndCapacityStated : Prop
  groundsStated : Prop
  committalWarrantInspectionProvided : Prop
  entryWarrantApplicable : Prop
  entryWarrantInspectionProvidedToRequiredPersons : Prop
  defaultOfPayment : Prop
  amountDueStated : Prop
  forceNoMoreThanNecessary : Prop

/-- Article 354. Classified notice, inspection, and proportionality safeguards. -/
def committalArrestSafeguardsMet (facts : ArrestNoticeFacts) : Prop :=
  facts.identityAndCapacityStated ∧ facts.groundsStated ∧
    facts.committalWarrantInspectionProvided ∧
    (facts.entryWarrantApplicable → facts.entryWarrantInspectionProvidedToRequiredPersons) ∧
    (facts.defaultOfPayment → facts.amountDueStated) ∧ facts.forceNoMoreThanNecessary

/-- Article 355. Legal threshold and pre-entry notice requirement, with classified exception. -/
def committalEntryRequirementsMet (reasonableGrounds defendantArrestPurpose noticeGiven
    statutoryNoticeException : Prop) : Prop :=
  reasonableGrounds ∧ defendantArrestPurpose ∧ (noticeGiven ∨ statutoryNoticeException)

inductive CustodyRecipient where
  | correctionalFacilityDirector
  | youthProtectionDirector
  deriving DecidableEq

/-- Articles 356 and 357. Age determines the category of designated recipient. -/
def custodyRecipient (age : Nat) : CustodyRecipient :=
  if age < 18 then .youthProtectionDirector else .correctionalFacilityDirector

def warrantDeliveryForExistingDetentionConforms (rightLocalRecipient withoutDelay : Prop) :
    Prop :=
  rightLocalRecipient ∧ withoutDelay

/-- Article 358. Full payment suspends execution of the warrant. -/
def fullPaymentSuspendsExecution (amountPaid amountDue : Nat) : Prop := amountDue ≤ amountPaid

/-- Article 359. Full payment to the designated director before imprisonment starts. -/
def preImprisonmentPaymentAuthorized (beforeTerm directorOfReceivingFacility fullPayment :
    Prop) : Prop :=
  beforeTerm ∧ directorOfReceivingFacility ∧ fullPayment

/-- Article 360. Unrounded balance at the original rate, with credited days no greater than term. -/
def balanceDuringImprisonment (sumOriginallyDue originalDays creditedDays : Nat) : Option Rat :=
  if 0 < originalDays ∧ creditedDays ≤ originalDays then
    some (mkRat (Int.ofNat (sumOriginallyDue * (originalDays - creditedDays))) originalDays)
  else none

/-- Article 361. Unrounded reduction for payment, relative to the original sum due. -/
def partialPaymentDayReduction (daysOriginallyDue originalSum payment : Nat) : Option Rat :=
  if 0 < originalSum ∧ payment ≤ originalSum then
    some (mkRat (Int.ofNat (daysOriginallyDue * payment)) originalSum)
  else none

/-- Article 362. Receipt and remittance are due when a payment is received. -/
def directorPaymentDutiesMet (paymentReceived receiptIssued remittedToCollector : Prop) :
    Prop :=
  paymentReceived → receiptIssued ∧ remittedToCollector

def releaseRequiredAfterPayment (fullPayment otherDetentionGround : Prop) : Prop :=
  fullPayment ∧ ¬ otherDetentionGround

inductive SpecialRecoveryOffence where
  | highwaySafetyCode | municipalTrafficByLaw | municipalParkingByLaw | other

/-- Article 363. This division covers specified road and municipal offences. -/
def specialRecoveryApplies : SpecialRecoveryOffence → Bool
  | .other => false
  | _ => true

def specialRecoverySum (originalSum prescribedAmount : Nat) (article364NoticeGiven : Bool) :
    Nat :=
  originalSum + if article364NoticeGiven then prescribedAmount else 0

/-- Article 364. Collector notice triggers are separate from the SAAQ’s resulting powers. -/
def collectorNoticeRequired (withinSpecialDivision paymentTimeExpired
    unpaidWithoutWorkAgreement workAgreementNotHonoured : Prop) : Prop :=
  withinSpecialDivision ∧ paymentTimeExpired ∧
    (unpaidWithoutWorkAgreement ∨ workAgreementNotHonoured)

/-- Article 365. A prior article 364 notice gives rise to an update without delay. -/
def collectorUpdateRequired (previousNotice dischargedByPaymentOrSeizure
    releasedUnder339SecondParagraph : Prop) : Prop :=
  previousNotice ∧ (dischargedByPaymentOrSeizure ∨ releasedUnder339SecondParagraph)

inductive AvoidanceProsecutor where
  | attorneyGeneral | directorOfCriminalAndPenalProsecutions | other

inductive AvoidanceCourt where
  | courtOfQuebec | municipalCourt | other

/-- Article 366. Offence facts, proper prosecutor and court, and two prescriptive periods. -/
def deliberateAvoidanceOffence (sumsOwed deliberatelyAttemptedAvoidance : Prop) : Prop :=
  sumsOwed ∧ deliberatelyAttemptedAvoidance

def avoidanceProsecutorAuthorized : AvoidanceProsecutor → Bool
  | .other => false
  | _ => true

def avoidanceCourtAuthorized : AvoidanceCourt → Bool
  | .other => false
  | _ => true

def avoidanceProsecutionTimely (withinOneYearOfKnowledge noMoreThanFiveYearsSinceOffence :
    Prop) : Prop :=
  withinOneYearOfKnowledge ∧ noMoreThanFiveYearsSinceOffence

/-- Articles 366.1 and 366.2. No intermittent sentence or proceedings against a minor. -/
def intermittentAvoidanceSentencePermitted : Bool := false

def agePermitsAvoidanceProsecution (age : Nat) : Prop := 18 ≤ age

/-- Article 367. Special youth costs and fees refer to the listed regulation powers only. -/
def youthTariffParagraphAuthorized (paragraph : Nat) : Bool :=
  [2, 3, 4, 8, 9, 10, 11, 13].contains paragraph

inductive MinisterialOffenceDesignation where
  | proceedingAdaptation | executionAdaptation | judgmentRevocation
  deriving DecidableEq

/-- Article 367.1. Ministerial designation must be made by regulation. -/
def ministerialDesignationAuthorized (byMinisterOfJustice byRegulation : Prop)
    (_subject : MinisterialOffenceDesignation) : Prop :=
  byMinisterOfJustice ∧ byRegulation

/-- Article 368. Court of Appeal and Superior Court adoption and ordinary commencement. -/
def courtRegulationAdopted (majorityAdopted properMeetingOrConsultation : Prop) : Prop :=
  majorityAdopted ∧ properMeetingOrConsultation

def courtRegulationCommencement (gazettePublicationDay : Nat) : Nat :=
  gazettePublicationDay + 15

/-- Article 368.1. Procedural pilot authority requires safeguards and a term of at most three years. -/
def proceduralPilotAuthorized (throughRegulation rightsEffectsConsidered
    relevantChiefAgreed requiredConsultations designatedDistrict : Prop)
    (noMoreThanThreeYears : Prop) : Prop :=
  throughRegulation ∧ rightsEffectsConsidered ∧ relevantChiefAgreed ∧
    requiredConsultations ∧ designatedDistrict ∧ noMoreThanThreeYears

/-- Article 368.2. A qualifying emergency or impossibility permits a joint decision. -/
def emergencyProcedureDecisionAuthorized (governmentDeclaredEmergency actualImpossibility
    chiefJusticeAndMinisterActJointly : Prop) : Prop :=
  (governmentDeclaredEmergency ∨ actualImpossibility) ∧ chiefJusticeAndMinisterActJointly

inductive AdministeringMinister where
  | justice

/-- Article 369. Responsibility for carrying out the Code. -/
def administeringMinister : AdministeringMinister := .justice

/-- Article 370. Historical Labour Court power persists only while it has penal jurisdiction. -/
def labourCourtTransitionPower (article : Nat) (penalJurisdictionStillExercised
    withinLawfulJurisdiction : Prop) : Prop :=
  (article = 3 ∨ article = 368) ∧ penalJurisdictionStillExercised ∧ withinLawfulJurisdiction

/-- Article 371. Historical reference in article 340 until Building Act s. 214 commences. -/
def priorBuildingLawReferenceApplies (buildingActSection214Commenced : Prop) : Prop :=
  ¬ buildingActSection214Commenced

/-- Article 372. Only independently verified proceedings within the expired transitional
period are eligible. The selected rule concerns laying written information. -/
def historicalInformationMayBeLaid (codeProceeding withinTransitionUntil31October1993
    reasonableGrounds written noPreviousConvictionReference specialAuthorizationRequired
    specialAuthorizationHeld : Prop) : Prop :=
  codeProceeding ∧ withinTransitionUntil31October1993 ∧ reasonableGrounds ∧ written ∧
    noPreviousConvictionReference ∧ (specialAuthorizationRequired → specialAuthorizationHeld)

end QuebecLaw.PenalProcedure.EnforcementAndSpecialRecovery
