namespace QuebecLaw.AccessAndPrivacy.ReviewProcedureAndExecution

inductive SingleMemberPower where
  | s135 | s136 | s137Point1 | s137Point2 | s142Point1 | s146Point1 | other
  deriving DecidableEq

/-- Section 137.1. Commission may authorize disregard, limit scope or extend response time on qualifying body application. -/
def requestManagementAvailable
    (obviouslyImproperVolumeRepetitionOrSystematicPattern seriouslyDisruptive inconsistentWithPrivacyObject timelyPublicBodyApplication : Prop) : Prop :=
  timelyPublicBodyApplication ∧ (obviouslyImproperVolumeRepetitionOrSystematicPattern ∨ seriouslyDisruptive ∨ inconsistentWithPrivacyObject)

/-- Section 137.2. Refusal or cessation and conditional controls on later applications and ongoing pleadings. -/
def mayCeaseOrRefuseExamination
    (reasonableCause frivolous badFaith clearlyPurposelessIntervention : Prop) : Prop :=
  reasonableCause ∧ (frivolous ∨ badFaith ∨ clearlyPurposelessIntervention)

/-- Section 137.3. Regulation must address procedure and proof, accessibility, decision quality and speed, and timetable through hearing; submit for approval. -/
def proceduralRegulationDutyMet
    (madeByCommission procedureAndEvidence accessibilityQualityPromptness proceedingsTimeFrames submittedToGovernmentForApproval : Prop) : Prop :=
  madeByCommission ∧ procedureAndEvidence ∧ accessibilityQualityPromptness ∧ proceedingsTimeFrames ∧ submittedToGovernmentForApproval

/-- Section 137.4. Commission may use or order use at any stage, including on its own initiative. Necessary personal appearance modeled separately. -/
def technologicalMeansAvailable
    (availableToCommission availableToParties : Prop) : Prop :=
  availableToCommission ∧ availableToParties

/-- Section 138. Commission staff must help qualifying applicant draft review application. -/
def draftingAssistanceRequired
    (applicantConcerned requiresDraftingAssistance : Prop) : Prop :=
  applicantConcerned ∧ requiresDraftingAssistance

/-- Section 138.1. Discretion to direct designated person to seek agreement after application. -/
def settlementReferralAvailable
    (applicationReceived designatedPerson commissionConsidersUseful circumstancesPermit : Prop) : Prop :=
  applicationReceived ∧ designatedPerson ∧ commissionConsidersUseful ∧ circumstancesPermit

/-- Section 139. Enumerates powers a single member may exercise on behalf of Commission. -/
def singleMemberPowerAvailable
    (memberActingForCommission : Prop) (power : SingleMemberPower) : Prop :=
  memberActingForCommission ∧ (power = .s135 ∨ power = .s136 ∨ power = .s137Point1 ∨ power = .s137Point2 ∨ power = .s142Point1 ∨ power = .s146Point1)

/-- Section 140. On receipt of review application parties must have opportunity to submit observations. -/
def observationsOpportunityRequired
    (applicationForReviewReceived : Prop) : Prop :=
  applicationForReviewReceived

/-- Section 141. Power to protect parties’ rights and determine facts and law; illustrative remedies tracked in remaining scope. -/
def reviewOrderAvailable
    (withinJurisdiction commissionConsidersAppropriateToProtectPartiesRights : Prop) : Prop :=
  withinJurisdiction ∧ commissionConsidersAppropriateToProtectPartiesRights

/-- Section 141.1. Three-month decision period and valid extension; process protections for extension or removal modeled below. -/
def decisionTimely
    (withinThreeMonthsOfAdvisement validChairExtension withinExtendedLimit : Prop) : Prop :=
  withinThreeMonthsOfAdvisement ∨ (validChairExtension ∧ withinExtendedLimit)

/-- Section 142. Power to set conditions facilitating statutory rights when deciding review. -/
def reviewConditionsAvailable
    (decidingReviewApplication commissionDeemsConditionsFacilitativeOfStatutoryRight : Prop) : Prop :=
  decidingReviewApplication ∧ commissionDeemsConditionsFacilitativeOfStatutoryRight

/-- Section 142.1. Permits clerical/inadvertent correction by initiative before execution, or party motion before appeal, and resets clocks when conclusions change. -/
def decisionCorrectionAvailable
    (clericalOrEvidentInadvertence activeCommissionOrDecidingMember actsOnOwnInitiative executionCommenced partyMoved appealLodged : Prop) : Prop :=
  clericalOrEvidentInadvertence ∧ activeCommissionOrDecidingMember ∧ ((actsOnOwnInitiative ∧ ¬ executionCommenced) ∨ (partyMoved ∧ ¬ appealLodged))

/-- Section 143. Decision copies sent by means providing evidence of receipt date. -/
def decisionDeliveryCompliant
    (copySentToParties meansProvesDateOfReceipt : Prop) : Prop :=
  copySentToParties ∧ meansProvesDateOfReceipt

/-- Section 144. Positive order executable at 30 days; prohibitions and filing consequences modeled separately. -/
def positiveOrderExecutory
    (prescribesCourseOfAction receiptByPartiesEstablished : Prop) (daysSinceReceipt : Nat) : Prop :=
  prescribesCourseOfAction ∧ receiptByPartiesEstablished ∧ 30 ≤ daysSinceReceipt

/-- Section 145. Government order postponing release decisions, related procedural stays and tabling requirements. -/
def postponementAvailable
    (governmentOrder commissionOrderedRelease necessaryInPublicInterest fixedPeriod : Prop) : Prop :=
  governmentOrder ∧ commissionOrderedRelease ∧ necessaryInPublicInterest ∧ fixedPeriod

/-- Section 137.2. A Commission restriction may make leave and conditions necessary. -/
def restrictedApplicationOrPleadingAllowed (commissionRestriction chairAuthorized
    chairConditionsMet : Prop) : Prop :=
  commissionRestriction → chairAuthorized ∧ chairConditionsMet

/-- Section 137.4. A necessary personal appearance can be required despite party agreement. -/
def personalAppearanceMayBeRequired (commissionConsidersNecessary
    hearingConferenceOrExamination : Prop) : Prop :=
  commissionConsidersNecessary ∧ hearingConferenceOrExamination

/-- Section 141.1. The chair may remove a member who missed the applicable time. -/
def memberRemovalAvailable (missedApplicableDeadline ofOfficeOrPartyRequest
    consideredCircumstancesAndPartiesInterests : Prop) : Prop :=
  missedApplicableDeadline ∧ ofOfficeOrPartyRequest ∧ consideredCircumstancesAndPartiesInterests

def deadlineExtensionAvailable (validReasons consideredCircumstancesAndPartiesInterests : Prop) :
    Prop :=
  validReasons ∧ consideredCircumstancesAndPartiesInterests

/-- Section 142.1. Only a correction affecting conclusions resets the two deadlines. -/
def deadlineStartAfterCorrection (originalStart correctionDate : Nat)
    (affectsConclusions : Bool) : Nat :=
  if affectsConclusions then correctionDate else originalStart

/-- Section 144. A prohibition is executory upon its delivery to the body. -/
def prohibitoryOrderExecutory (prohibitsCourseOfAction deliveredToPublicBody : Prop) : Prop :=
  prohibitsCourseOfAction ∧ deliveredToPublicBody

def decisionHasSuperiorCourtJudgmentEffect (executory certifiedCopyFiled
    filedByCommissionOrParty authorizedSuperiorCourtDistrict : Prop) : Prop :=
  executory ∧ certifiedCopyFiled ∧ filedByCommissionOrParty ∧ authorizedSuperiorCourtDistrict

/-- Section 145. During postponement access requests and appeal proceedings are stayed. -/
def postponementProcedureCompliant (duringOrderPeriod accessRequestReceived appealBrought
    appealContinued appealClockInterruptedFromOrder : Prop) : Prop :=
  duringOrderPeriod → ¬ accessRequestReceived ∧ ¬ appealBrought ∧ ¬ appealContinued ∧
    appealClockInterruptedFromOrder

def tablingTimely (assemblySittingWhenMade : Bool)
    (daysSinceOrder daysSinceNextOpeningOrResumption : Nat) : Prop :=
  if assemblySittingWhenMade then daysSinceOrder ≤ 15 else daysSinceNextOpeningOrResumption ≤ 15

end QuebecLaw.AccessAndPrivacy.ReviewProcedureAndExecution
