namespace QuebecLaw.HighwaySafety.TransitionalProvisions

abbrev FineBounds := Nat × Nat

/-- Section 637.1. Licence or permit, or a class of it, must be suspended or cancelled. -/
def officerMaySeizeSuspendedPermit (peaceOfficer permitLicenceOrClassSuspendedOrCancelled :
    Prop) : Prop :=
  peaceOfficer ∧ permitLicenceOrClassSuspendedOrCancelled

def confiscationHandlingConforms (receiptIssuedToPossessor instrumentRemittedToSociete :
    Prop) : Prop :=
  receiptIssuedToPossessor ∧ instrumentRemittedToSociete

/-- Section 637.2. Statutory grounds for confiscation of a licence. -/
def licenceConfiscationAuthorized (societeOrPeaceOfficer falsifiedOrFraudulent lostOrStolen :
    Prop) : Prop :=
  societeOrPeaceOfficer ∧ (falsifiedOrFraudulent ∨ lostOrStolen)

/-- Section 638. Immediate communication of the possessor's name and address. -/
def confiscatedObjectNotificationMet (qualifyingTaking notifiedSocieteImmediately
    identifiedPossessorNameAndAddress : Prop) : Prop :=
  qualifyingTaking → notifiedSocieteImmediately ∧ identifiedPossessorNameAndAddress

/-- Section 638.1. The recycler-specific fine takes precedence over the other ranges. -/
def officerObstructionFine (heavyVehicleIntervention recyclerSection156Intervention : Bool) :
    FineBounds :=
  if recyclerSection156Intervention then (600, 2000)
  else if heavyVehicleIntervention then (700, 2100)
  else (300, 600)

/-- Section 638.2. Liability requires a recycler obstructing a Société employee acting
under section 156. -/
def recyclerEmployeeObstructionOffence (recycler obstructedSocieteEmployee
    employeeActingUnder156 : Prop) : Prop :=
  recycler ∧ obstructedSocieteEmployee ∧ employeeActingUnder156

def recyclerEmployeeObstructionFine : FineBounds := (600, 2000)

/-- Sections 639–640. The owner application deadline and the Société's disposal trigger. -/
def confiscatedObjectMayBeReturned (applicationByOwner objectNatureAllows section252Exception
    regulatoryCaseAndConditions : Prop) (daysAfterTaking : Nat) : Prop :=
  applicationByOwner ∧ objectNatureAllows ∧ ¬ section252Exception ∧
    regulatoryCaseAndConditions ∧ daysAfterTaking ≤ 90

def confiscatedObjectDisposalRequired (objectStillHeld ninetyDayPeriodExpired : Prop) : Prop :=
  objectStillHeld ∧ ninetyDayPeriodExpired

inductive DesignatedSQCategory where
  | drivingSchool | instructionalMotorVehicle | listedCommercialOrPassengerVehicle
  | attachedEquipmentAndLoadSpace | specificWorkVehicle | refuellingRepairOrTowingVehicle
  | agriculturalTransportVehicle
  deriving DecidableEq

/-- Section 641. Coverage is limited to the enumerated schools and vehicle categories. -/
def designatedSQOfficerHasAuthority (sureteEmployee directorGeneralDesignated : Prop)
    (_category : DesignatedSQCategory) : Prop :=
  sureteEmployee ∧ directorGeneralDesignated

/-- Sections 642–643. Owner notification covers theft and recovery; the officer reports theft. -/
def vehicleOwnerNoticeRequired (stolenVehicleOwner theftOrRecovery : Prop) : Prop :=
  stolenVehicleOwner ∧ theftOrRecovery

def officerMustReportVehicleTheft (peaceOfficer informedOfVehicleTheft : Prop) : Prop :=
  peaceOfficer ∧ informedOfVehicleTheft

def section643Fine : FineBounds := (100, 200)

/-- Section 643.2. Fine ranges following a qualifying section 636 contravention. -/
def section643_2Fine (heavyVehicleDriver : Bool) : FineBounds :=
  if heavyVehicleDriver then (700, 2100) else (300, 600)

/-- Sections 644–644.2. Document fraud and knowing information misuse or overretention. -/
def fraudulentDocumentUseOffence (societeIssuedDocument madePermittedOrToleratedFraudulentUse :
    Prop) : Prop :=
  societeIssuedDocument ∧ madePermittedOrToleratedFraudulentUse

def transmittedInformationUseOffence (transmittedUnder610SecondParagraph knowinglyUsedOrDisclosed :
    Prop) : Prop :=
  transmittedUnder610SecondParagraph ∧ knowinglyUsedOrDisclosed

def transmittedInformationRetentionOffence (transmittedUnder610SecondParagraph
    knowinglyRetained beyondThirdParagraphPeriod : Prop) : Prop :=
  transmittedUnder610SecondParagraph ∧ knowinglyRetained ∧ beyondThirdParagraphPeriod

def section644Fine : FineBounds := (300, 600)
def sections644_1And644_2Fine : FineBounds := (300, 1000)

/-- Sections 644.3–644.4. The licence holder reports loss or theft, the officer reports theft. -/
def licenceHolderNoticeRequired (holdsSocieteLicence theftOrLoss : Prop) : Prop :=
  holdsSocieteLicence ∧ theftOrLoss

def officerMustReportLicenceTheft (peaceOfficer informedOfSocieteLicenceTheft : Prop) : Prop :=
  peaceOfficer ∧ informedOfSocieteLicenceTheft

def section644_4Fine : FineBounds := (100, 200)

def section645_3Fine : FineBounds := (100, 200)

/-- Section 645.4. The archive sentinel is not a commencement date. -/
def section645_4Fine (verifiedCommencement qualifyingRegulatoryContravention : Bool) :
    Option FineBounds :=
  if verifiedCommencement && qualifyingRegulatoryContravention then some (100, 200)
  else none

inductive DangerousGoodsFineTier where
  | lowest | middle | highest

/-- Section 646. Distinguish drivers and other specified transport roles. -/
def section646Fine (otherSpecifiedRole : Bool) : DangerousGoodsFineTier → FineBounds
  | .lowest => if otherSpecifiedRole then (175, 525) else (90, 270)
  | .middle => if otherSpecifiedRole then (350, 1050) else (175, 525)
  | .highest => if otherSpecifiedRole then (700, 2100) else (350, 1050)

/-- Section 647. Municipal fine parity, with the stated truck and tool-vehicle range. -/
def municipalTrafficFineRequired (paragraph5TruckOrToolOffence : Bool)
    (codeFineForSameNature : FineBounds) : FineBounds :=
  if paragraph5TruckOrToolOffence then (175, 525) else codeFineForSameNature

/-- Section 648. Ordinary deposit rule, subject to classified statutory exceptions. -/
def mustDepositInConsolidatedRevenueFund (collectedUnderCode statutoryException : Prop) :
    Prop :=
  collectedUnderCode ∧ ¬ statutoryException

def paragraph648_7AnnualThresholdDollars : Nat := 30000000

/-- Section 648.2. The product uses the prescribed per-notice amount. -/
def noticeDeduction (regulatedAmount noticesSent : Nat) : Nat := regulatedAmount * noticesSent

inductive NextFiscalYearAdjustment where
  | carryShortfall (amount : Nat)
  | deductExcess (amount : Nat)
  | noDifference
  deriving DecidableEq

def nextFiscalYearAdjustment (payments actualCosts : Nat) : NextFiscalYearAdjustment :=
  if payments < actualCosts then .carryShortfall (actualCosts - payments)
  else if actualCosts < payments then .deductExcess (payments - actualCosts)
  else .noDifference

/-- Section 648.4. Selected carveout and allocation rules take the payment class as
independently resolved and omit the subparagraph that ceased in 2019. -/
def ministerAndSocieteMustAgreeDepositTerms (underCurrentEnumeratedProvision
    applicableExclusion : Prop) : Prop :=
  underCurrentEnumeratedProvision ∧ ¬ applicableExclusion

def localInfrastructurePaymentRequired (under648_4ParagraphOneOrTwo
    notPaidIntoFundUnder648ParagraphSeven : Prop) : Prop :=
  under648_4ParagraphOneOrTwo ∧ notPaidIntoFundUnder648ParagraphSeven

def landTransportationFundCreditRequired (paidIntoConsolidatedFundUnder648_4 : Prop) :
    Prop :=
  paidIntoConsolidatedFundUnder648_4

/-- Section 649. Municipality's year-end deadline and report contents. -/
def municipalAccidentAndOffenceReportConforms (coversAccidentsUnder167
    coversOffencesWithSumsUnder648ParagraphOne : Prop) (daysAfterYearEnd : Nat) : Prop :=
  coversAccidentsUnder167 ∧ coversOffencesWithSumsUnder648ParagraphOne ∧ daysAfterYearEnd ≤ 90

end QuebecLaw.HighwaySafety.TransitionalProvisions
