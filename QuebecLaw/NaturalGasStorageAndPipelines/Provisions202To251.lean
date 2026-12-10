namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions202To251

/-- Verify the governing edition, commencement and case-specific scope. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 195. The applicable procedural period depends on the case stage. -/
inductive RecoveryStage
  | initialReviewPeriodExpired
  | tribunalContestationPeriodExpired
  | finalConfirmingDecision (daysSinceDecision : Nat)
  | beforeOrdinaryRecoveryPoint

def recoveryStageReady : RecoveryStage → Prop
  | .initialReviewPeriodExpired | .tribunalContestationPeriodExpired => True
  | .finalConfirmingDecision days => 30 ≤ days
  | .beforeOrdinaryRecoveryPoint => False

def recoveryCertificateMayIssue (c : Context) (stage : RecoveryStage)
    (balanceUnpaid ministerBelievesEvasion : Prop) : Prop :=
  c.sectionApplies "195" ∧ balanceUnpaid ∧ (recoveryStageReady stage ∨ ministerBelievesEvasion)

def recoveryCertificateContentMet (c : Context) (debtorNameAddressAndAmountStated : Prop) : Prop :=
  c.sectionApplies "195" ∧ debtorNameAddressAndAmountStated

/-- Section 196. Apply the tax refund under the separate Tax Administration Act authority. -/
def refundOffsetRequired (c : Context) (recoveryCertificateIssued qualifyingTaxRefund : Prop) : Prop :=
  c.sectionApplies "196" ∧ recoveryCertificateIssued ∧ qualifyingTaxRefund

def refundOffsetInterruptsPrescription (c : Context) (section196ApplicationMade : Prop) : Prop :=
  c.sectionApplies "196" ∧ section196ApplicationMade

/-- Section 197. Filing gives the decision judgment enforceability. -/
def recoveryDecisionEnforceable (c : Context)
    (certificateAndFinalDebtDecisionFiledInCompetentCourt : Prop) : Prop :=
  c.sectionApplies "197" ∧ certificateAndFinalDebtDecisionFiledInCompetentCourt

/-- Section 198. Cases, conditions and charge amount come from the regulation. -/
def recoveryChargeDue (c : Context) (debtor qualifyingRegulatoryCaseAndConditions : Prop) : Prop :=
  c.sectionApplies "198" ∧ debtor ∧ qualifyingRegulatoryCaseAndConditions

inductive Offence
  | section199
  | section200
  | section201
  | section202
  | section203

def offenceSection : Offence → String
  | .section199 => "199"
  | .section200 => "200"
  | .section201 => "201"
  | .section202 => "202"
  | .section203 => "203"

/-- Sections 199–203. Amounts are base minimum and maximum fines in dollars. -/
def baseFineBounds (naturalPerson : Bool) : Offence → Nat × Nat
  | .section199 => if naturalPerson then (1000, 100000) else (3000, 600000)
  | .section200 => if naturalPerson then (2500, 250000) else (7500, 1500000)
  | .section201 | .section202 => if naturalPerson then (5000, 500000) else (15000, 3000000)
  | .section203 => if naturalPerson then (10000, 1000000) else (30000, 6000000)

inductive OffenceHistory
  | first
  | second
  | subsequent

/-- Section 205. Verify the legally relevant offence history before applying the multiplier. -/
def offenceMultiplier : OffenceHistory → Nat
  | .first => 1
  | .second => 2
  | .subsequent => 3

def prescribedFineWithinBounds (c : Context) (offence : Offence) (naturalPerson : Bool)
    (history : OffenceHistory) (offenceEstablished : Prop) (fine : Nat) : Prop :=
  let bounds := baseFineBounds naturalPerson offence
  let multiplier := offenceMultiplier history
  c.sectionApplies (offenceSection offence) ∧ offenceEstablished ∧
    (history = .first ∨ c.sectionApplies "205") ∧
    multiplier * bounds.1 ≤ fine ∧ fine ≤ multiplier * bounds.2

/-- Section 204. Exact ten-percent fine in a common monetary unit. -/
def guaranteeFineAmount (c : Context) (section109RequirementOrGuaranteeStandardBreached : Prop)
    (guarantee fine : Nat) : Prop :=
  c.sectionApplies "204" ∧ section109RequirementOrGuaranteeStandardBreached ∧
    10 * fine = guarantee

/-- Section 206. Each statutory clock is verified independently. -/
def penalProceedingWithinTime (c : Context)
    (withinOneYearOfProsecutorKnowledge atMostFiveYearsSinceOffence : Prop) : Prop :=
  c.sectionApplies "206" ∧ withinOneYearOfProsecutorKnowledge ∧ atMostFiveYearsSinceOffence

inductive RegulatorySubject
  | documentFormAndTransmission
  | closureAndRestorationPlanAssessmentFee
  | certificateOfReleaseAssessmentAndInspectionFee
  | writtenNoncomplianceNoticeFee
  | designationOfRegulatoryOffences
  | conditionsOrObligationsForStorageRightsInWater

def regulationSubjectAuthorized (c : Context) (_subject : RegulatorySubject)
    (governmentRegulation : Prop) : Prop :=
  c.sectionApplies "207" ∧ governmentRegulation

/-- Section 207.1. The specified regulatory powers extend to outright prohibition. -/
def prohibitionWithinRegulatoryPower (c : Context) (solelyCoveredStatutoryAuthority : Prop) :
    Prop :=
  c.sectionApplies "207.1" ∧ solelyCoveredStatutoryAuthority

def prohibitedActivityRemainsExcluded (c : Context) (prohibitedUnderR101 : Prop) : Prop :=
  c.sectionApplies "207.2" ∧ prohibitedUnderR101

inductive SubsurfaceCategory
  | nonWaterFluid
  | mineralInFluid
  | undergroundReservoirIncludingPoreSpaces

def subsurfaceFormsPartOfStateDomain (c : Context) (_category : SubsurfaceCategory)
    (naturallyPresentBelowTopsoil : Prop) : Prop :=
  c.sectionApplies "207.3" ∧ naturallyPresentBelowTopsoil

/-- Section 207.4. Duration limits are expressed in whole months. -/
def pilotAuthorizationConditionsMet (c : Context)
    (consultedConcernedLocalCommunities qualifyingResearchOrInnovationPurpose
     relevantImpactsConsidered safetyAndEnvironmentProtected : Prop)
    (initialMonths extensionMonths : Nat) : Prop :=
  c.sectionApplies "207.4" ∧ consultedConcernedLocalCommunities ∧
    qualifyingResearchOrInnovationPurpose ∧ relevantImpactsConsidered ∧
    safetyAndEnvironmentProtected ∧ initialMonths ≤ 60 ∧ extensionMonths ≤ 24

def pilotMaximumFinePermitted (c : Context) (naturalPerson : Bool)
    (pilotDesignatedOffence : Prop) (maximumDollars : Nat) : Prop :=
  c.sectionApplies "207.4" ∧ pilotDesignatedOffence ∧
    maximumDollars ≤ (if naturalPerson then 1000000 else 6000000)

def pilotLandAccessRequirementsMet (c : Context)
    (authorizedPilot privateOrStateLeasedLand writtenOwnerOrLesseeConsent : Prop)
    (daysBeforeAccess daysBeforeWork : Nat) : Prop :=
  c.sectionApplies "207.4" ∧ authorizedPilot ∧
    (privateOrStateLeasedLand →
      writtenOwnerOrLesseeConsent ∧ 5 ≤ daysBeforeAccess ∧ 30 ≤ daysBeforeWork)

def pilotInformationPublic (c : Context) (pilotEnded sentToMinister restrictedUnderSection28 : Prop) :
    Prop :=
  c.sectionApplies "207.4" ∧ pilotEnded ∧ sentToMinister ∧ ¬ restrictedUnderSection28

/-- Section 207.5. The default protected-area exclusion and the authorized activity
    exception are distinct legal determinations. -/
def protectedSubsurfaceExcludedFromPilot (c : Context)
    (coveredReservoirOrNonWaterFluid naturallyPresentBelowTopsoil
     insideRegisteredProtectedAreaVerticalProjection : Prop) : Prop :=
  c.sectionApplies "207.5" ∧ coveredReservoirOrNonWaterFluid ∧ naturallyPresentBelowTopsoil ∧
    insideRegisteredProtectedAreaVerticalProjection

def protectedSubsurfaceActivityMayBeAllowed (c : Context)
    (coveredExcludedReservoirOrFluid authorizedPilot determinedActivitiesAndConditions
     environmentMinisterConsulted : Prop) : Prop :=
  c.sectionApplies "207.5" ∧ coveredExcludedReservoirOrFluid ∧ authorizedPilot ∧
    determinedActivitiesAndConditions ∧ environmentMinisterConsulted

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions202To251
