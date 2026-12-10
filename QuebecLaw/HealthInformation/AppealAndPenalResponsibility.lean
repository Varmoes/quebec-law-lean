namespace QuebecLaw.HealthInformation.AppealAndPenalResponsibility

/-- Section 145. Conditions in review facilitate exercise of a right under the Act. -/
def reviewConditionsAuthorized (decidingReview facilitatesStatutoryRight : Prop) : Prop :=
  decidingReview ∧ facilitatesStatutoryRight

/-- Section 146. The own-motion and party motion routes have different cutoffs. -/
def rectificationAuthorized (clericalErrorOrObviousInadvertence
    ownInitiative executionBegun partyMotion appealLodged : Prop) : Prop :=
  clericalErrorOrObviousInadvertence ∧
    ((ownInitiative ∧ ¬ executionBegun) ∨ (partyMotion ∧ ¬ appealLodged))

def deadlineTriggerAfterRectification (operativePartRectified : Bool)
    (originalTrigger rectificationDate : Nat) : Nat :=
  if operativePartRectified then rectificationDate else originalTrigger

/-- Section 147. Prescriptive decisions use receipt by parties; prohibitive decisions
use delivery to the party concerned. Dates are normalized day indices. -/
inductive ExecutionDecisionKind where
  | prescribesAction | ordersRefraining
  deriving DecidableEq

def enforceabilityDay (receiptOrDeliveryDay : Nat) : ExecutionDecisionKind → Nat
  | .prescribesAction => receiptOrDeliveryDay + 30
  | .ordersRefraining => receiptOrDeliveryDay

def decisionFilingHasSuperiorCourtEffect (enforceable certifiedCopy
    filedByCommissionOrParty inEligibleDistrict : Prop) : Prop :=
  enforceable ∧ certifiedCopy ∧ filedByCommissionOrParty ∧ inEligibleDistrict

/-- Sections 148–150. Fact appeals are barred; law and jurisdiction issues must follow
the applicable route. -/
def factDecisionAppealBarred (questionOfFact withinCommissionCompetence : Prop) : Prop :=
  questionOfFact ∧ withinCommissionCompetence

def reviewApplicationMayBeDeclaredExpired (fullYearSinceLastUsefulProceeding : Prop) : Prop :=
  fullYearSinceLastUsefulProceeding

def finalAppealAvailable (personDirectlyInterested finalCommissionDecision
    questionOfLawOrJurisdiction : Prop) : Prop :=
  personDirectlyInterested ∧ finalCommissionDecision ∧ questionOfLawOrJurisdiction

def interlocutoryAppealAvailable (personDirectlyInterested interlocutoryDecision
    notRemediedByFinalDecision leaveGranted : Prop) : Prop :=
  personDirectlyInterested ∧ interlocutoryDecision ∧ notRemediedByFinalDecision ∧ leaveGranted

/-- Sections 151–153. Leave deadline runs from receipt and final appeal deadline from notification. -/
def interlocutoryLeaveApplicationConforms (specifiesLawOrJurisdictionQuestions
    reasonsFinalDecisionWillNotRemedy noticeGivenToPartiesAndCommission filedWithCourtOfQuebec :
    Prop) (daysAfterReceipt : Nat) : Prop :=
  specifiesLawOrJurisdictionQuestions ∧ reasonsFinalDecisionWillNotRemedy ∧
    noticeGivenToPartiesAndCommission ∧ filedWithCourtOfQuebec ∧ daysAfterReceipt ≤ 10

def leaveJudgmentServesAsNotice (applicationForLeaveGranted : Prop) : Prop :=
  applicationForLeaveGranted

def appealJudgeAuthorized (judgeOfCourtOfQuebec appointedByChiefJudge : Prop) : Prop :=
  judgeOfCourtOfQuebec ∧ appointedByChiefJudge

def finalAppealNoticeConforms (filedWithCourtOfQuebec specifiesLawOrJurisdictionQuestions : Prop)
    (daysAfterNotification : Nat) : Prop :=
  filedWithCourtOfQuebec ∧ specifiesLawOrJurisdictionQuestions ∧ daysAfterNotification ≤ 30

/-- Section 154. The stay exception concerns a decision ordering a body to cease or refrain. -/
def appealFilingStaysDecision (noticeOrLeaveApplicationFiled courtDecisionPending
    bodyOrderedToCeaseOrRefrain : Prop) : Prop :=
  noticeOrLeaveApplicationFiled ∧ courtDecisionPending ∧ ¬ bodyOrderedToCeaseOrRefrain

/-- Section 155. Appeal notice service, and transmission of the joint record. -/
def appealNoticeServiceConforms (servedPartiesAndCommission : Prop) (daysAfterFiling : Nat) :
    Prop :=
  servedPartiesAndCommission ∧ daysAfterFiling ≤ 10

def jointRecordTransmissionConforms (secretarySentDecisionAndDocuments filedWithCourtOffice :
    Prop) : Prop :=
  secretarySentDecisionAndDocuments ∧ filedWithCourtOffice

/-- Section 156. The Code of Civil Procedure articles apply with needed modifications. -/
def civilAppealArticleWithinIncorporatedRange (article : Nat) : Prop :=
  351 ≤ article ∧ article ≤ 390

def partiesRequiredToFileContentionsBrief : Bool := false

/-- Sections 157–158. Court of Québec rulemaking and finality of its judge's appeal decision. -/
def courtRegulationAuthorized (courtOfQuebec necessaryForDivision
    courtsOfJusticeActProcedureMet : Prop) : Prop :=
  courtOfQuebec ∧ necessaryForDivision ∧ courtsOfJusticeActProcedureMet

def furtherAppealFromCourtDecisionAvailable : Bool := false

inductive Section159Offence where
  | unlawfulKeepingOrDestruction | refusingOrImpedingCommunication | hinderingResponsiblePerson
  | failureToReportIncident | breachOfNonUseCondition
  deriving DecidableEq

inductive Section160Offence where
  | unlawfulCommunication | unlawfulCollectionAccessOrUse | unlawfulAlienation
  | unlawfulIdentification | breachOfUseCondition | section93Or94
  | informationHoldingsObligation | obstructionOfCommission | failureToComplyWithDemand
  | noncomplianceWithCommissionOrder
  deriving DecidableEq

abbrev FineBounds := Nat × Nat

/-- Sections 159 and 160. Monetary ranges apply to a proven, classified offence. -/
def section159FineBounds (naturalPerson : Bool) (_offence : Section159Offence) : FineBounds :=
  if naturalPerson then (1000, 10000) else (3000, 30000)

def section160FineBounds (naturalPerson : Bool) (_offence : Section160Offence) : FineBounds :=
  if naturalPerson then (5000, 100000) else (15000, 150000)

inductive PenaltyTier where
  | first | second | thirdOrLater
  deriving DecidableEq

/-- Section 161. The enhanced period is five years where the section 160 minimum applies. -/
def lookbackPeriodYears (priorMinimumUnder160 : Bool) : Nat :=
  if priorMinimumUnder160 then 5 else 2

def crossProvisionEscalationEligible (prosecutorRequests qualifyingPriorFindingInLookback :
    Prop) (priorBaseMinimum currentBaseMinimum : Nat) : Prop :=
  prosecutorRequests ∧ qualifyingPriorFindingInLookback ∧ currentBaseMinimum ≤ priorBaseMinimum

def qualifyingPriorPenaltyEscalation (priorPenaltyTier : PenaltyTier) : PenaltyTier :=
  match priorPenaltyTier with
  | .first => .second
  | .second | .thirdOrLater => .thirdOrLater

def repeatFineBounds (base : FineBounds) (tier : PenaltyTier) : FineBounds :=
  let multiplier := match tier with
    | .first => 1
    | .second => 2
    | .thirdOrLater => 3
  (base.1 * multiplier, base.2 * multiplier)

/-- Section 162. This function takes the applicable natural-person bounds as input. -/
def directorOrOfficerFineBounds (applicableNaturalPersonBounds : FineBounds) : FineBounds :=
  (applicableNaturalPersonBounds.1 * 2, applicableNaturalPersonBounds.2 * 2)

/-- Section 163. Count legally established days of a continuing offence. -/
def numberOfOffencesForContinuation (daysOffenceContinued : Nat) : Nat :=
  daysOffenceContinued

/-- Sections 164–166. Participation, attribution and director presumption are distinct. -/
def participantCommittedSameOffence (principalOffenceCommitted helpedOrInducedWithinStatute :
    Prop) : Prop :=
  principalOffenceCommitted ∧ helpedOrInducedWithinStatute

def offenceAttributedToParty (provenOffenceByDirectorAgentOrEmployee
    partyEstablishedDueDiligence : Prop) : Prop :=
  provenOffenceByDirectorAgentOrEmployee ∧ ¬ partyEstablishedDueDiligence

def groupDirectorPresumedCommittedOffence (qualifyingEntityOrRepresentativeOffence
    personIsDirector directorEstablishedDueDiligence : Prop) : Prop :=
  qualifyingEntityOrRepresentativeOffence ∧ personIsDirector ∧ ¬ directorEstablishedDueDiligence

def partnerPresumedDirector (partner specialPartner contraryEvidenceOfManager : Prop) : Prop :=
  partner ∧ ¬ specialPartner ∧ ¬ contraryEvidenceOfManager

/-- Sections 167–169. Sentencing factors, further fine, and proof of inability to pay. -/
def reasonsRequiredForMinimumFine (commercialObjectiveOrRevenueAggravator minimumImposed :
    Prop) : Prop :=
  commercialObjectiveOrRevenueAggravator ∧ minimumImposed

def furtherFineAuthorized (prosecutorApplied : Prop) (furtherFine financialBenefitRealized : Nat) :
    Prop :=
  prosecutorApplied ∧ furtherFine ≤ financialBenefitRealized

def inabilityToPayMayBeConsidered (settingAboveMinimumOrPaymentTime
    offenderProvesAssetsLiabilitiesAndInability : Prop) : Prop :=
  settingAboveMinimumOrPaymentTime ∧ offenderProvesAssetsLiabilitiesAndInability

/-- Sections 170–171. Commission may prosecute through a member acting alone. -/
def commissionMayProsecute (commissionOrSingleMember offenceUnderAct
    penalProcedureArticle10Met : Prop) : Prop :=
  commissionOrSingleMember ∧ offenceUnderAct ∧ penalProcedureArticle10Met

def penalProceedingTimely (withinFiveYearsOfCommission : Prop) : Prop :=
  withinFiveYearsOfCommission

end QuebecLaw.HealthInformation.AppealAndPenalResponsibility
