namespace QuebecLaw.LabourCode

inductive LabourConflictActivity where
  | lockout
  | strike
  | slowdown
  | otherConcertedAction
  deriving DecidableEq

/-- Section 111.16. The Tribunal may act on its own initiative or at an interested
    person's request, and may attempt agreement itself or through a designated reporter. -/
def tribunalMayInquireIntoEssentialServicesConflict
    (activity : LabourConflictActivity)
    (publicServiceOrPublicOrParapublicSector contraryToLaw listedOrAgreedServicesInsufficientOrAbsent :
      Bool) : Bool :=
  activity != .otherConcertedAction && publicServiceOrPublicOrParapublicSector &&
    (contraryToLaw || listedOrAgreedServicesInsufficientOrAbsent)

def tribunalMaySeekEssentialServicesAgreementDirectlyOrByDesignee
    (conflictWithinSection111_16 : Bool) : Bool :=
  conflictWithinSection111_16

/-- Section 111.17. The Tribunal's assessment is supplied, along with the parties'
    opportunity to submit observations. -/
def tribunalMayIssueEssentialServicesOrder
    (publicEntitledServicePrejudicedOrLikely listedOrAgreedServicesInsufficientOrAbsentDuringStrike
      opportunityToSubmitObservations : Bool) : Bool :=
  (publicEntitledServicePrejudicedOrLikely || listedOrAgreedServicesInsufficientOrAbsentDuringStrike) &&
    opportunityToSubmitObservations

inductive EssentialServicesOrderMeasure where
  | requireComplianceOrAbstention
  | remedyContraryActOrOmission
  | redressIncludingFundForAffectedServiceUsers
  | reasonableActsOrAbstentionToMaintainPublicServices
  | accelerateCollectiveAgreementGrievanceOrArbitration
  | publishIntentionToComply

/-- Section 111.17. The measure's specific predicates, including consideration of
    conduct for redress, are supplied according to the applicable paragraph. -/
def essentialServicesOrderMeasureAvailable
    (_measure : EssentialServicesOrderMeasure)
    (orderAuthorized specificMeasureConditionsMet : Bool) : Bool :=
  orderAuthorized && specificMeasureConditionsMet

def essentialServicesRedressFundIncludesAccruedInterest (principal accruedInterest : Nat) : Nat :=
  principal + accruedInterest

/-- Section 111.18. This concerns other concerted action in a conflict.
    The procedural conditions of the extended powers remain applicable. -/
def otherConcertedActionTriggersEssentialServicesPowers
    (inConflict concertedActionOtherThanStrikeOrSlowdown publicEntitledServicePrejudicedOrLikely :
      Bool) : Bool :=
  inConflict && concertedActionOtherThanStrikeOrSlowdown && publicEntitledServicePrejudicedOrLikely

/-- Section 111.19. An undertaking can stand in place of an order. -/
def essentialServicesUndertakingMayBeRecorded
    (undertakingEnsuresServiceOrComplianceWithCoveredInstrument : Bool) : Bool :=
  undertakingEnsuresServiceOrComplianceWithCoveredInstrument

def breachOfRecordedUndertakingConstitutesOrderViolation
    (undertakingRecorded undertakingBreached : Bool) : Bool :=
  undertakingRecorded && undertakingBreached

inductive EssentialServicesFilingInstrument where
  | orderUnder111_0_17
  | orderUnder111_0_19
  | orderUnder111_0_24
  | orderUnder111_17
  | orderUnder111_18
  | undertakingUnder111_19
  | other

inductive EssentialServicesFilingSeat where
  | montreal
  | quebec
  deriving DecidableEq

/-- Section 111.20. Given the statutory name of a Québec judicial district where
    the public service or body is situated, identify the Superior Court office. -/
def essentialServicesFilingSeat (district : String) : EssentialServicesFilingSeat :=
  if ["Beauharnois", "Bedford", "Drummond", "Gatineau", "Iberville", "Joliette", "Labelle",
      "Laval", "Longueuil", "Mégantic", "Montréal", "Pontiac", "Richelieu", "Saint-François",
      "Saint-Hyacinthe", "Terrebonne"].contains district then .montreal else .quebec

def essentialServicesInstrumentFilingMeetsSection111_20
    (instrument : EssentialServicesFilingInstrument)
    (trueCopy properSuperiorCourtOffice tribunalFiledOrAuthorizedOnInterestedPartysRequest :
      Bool) : Bool :=
  trueCopy && properSuperiorCourtOffice && tribunalFiledOrAuthorizedOnInterestedPartysRequest &&
    match instrument with
    | .other => false
    | _ => true

def essentialServicesInstrumentHasForceOfSuperiorCourtJudgment
    (filedUnderSection111_20 : Bool) : Bool :=
  filedUnderSection111_20

/-- Section 111.20. Non-designated persons require a finding of knowing contravention. -/
def essentialServicesContemptConductCondition
    (personNamedOrDesignated transgressedOrRefusedCompliance knowinglyContravened : Bool) : Bool :=
  if personNamedOrDesignated then transgressedOrRefusedCompliance else knowinglyContravened

def essentialServicesContemptPenaltyWithinCap (fineDollars imprisonmentYears : Nat) : Bool :=
  decide (fineDollars ≤ 50000 ∧ imprisonmentYears ≤ 1)

def essentialServicesContemptPenaltiesMayBeReimposed (offenderHasNotComplied : Bool) : Bool :=
  offenderHasNotComplied

/-- Section 111.21. -/
def tribunalMustBriefPartiesOnEssentialServicesForStrike : Bool := true
def tribunalMayInformPublicOnMaintainingEssentialServices : Bool := true

/-- Section 111.21.1. Diligence and good faith apply to beginning and continuation. -/
def essentialServicesNegotiationMeetsSection111_21_1
    (beganDiligentlyAndInGoodFaith continuedDiligentlyAndInGoodFaith : Bool) : Bool :=
  beganDiligentlyAndInGoodFaith && continuedDiligentlyAndInGoodFaith

inductive AdministrativeLabourTribunalProvisionExcludedUnder111_22 where
  | section21
  | section22
  | section23
  | section35
  | section45
  | section46Paragraph2Or3
  | section51Paragraph3Or4

/-- Section 111.22. The listed T-15.1 provisions are excluded only when the Tribunal
    acts under this chapter. -/
def listedTribunalActProvisionExcluded
    (_provision : AdministrativeLabourTribunalProvisionExcludedUnder111_22)
    (tribunalActsUnderEssentialServicesChapter : Bool) : Bool :=
  tribunalActsUnderEssentialServicesChapter

/-- Section 111.22.1. -/
def essentialServicesChapterMatterHasHearingAndDecisionPriority
    (matterArisesFromEnforcementOfChapter : Bool) : Bool :=
  matterArisesFromEnforcementOfChapter

end QuebecLaw.LabourCode
