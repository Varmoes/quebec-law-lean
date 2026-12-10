import Std

namespace QuebecLaw.FinancialSector.HistoricalBureauHearingsAndWitnesses

/-- Original 2004 Bureau text. Dates are Gregorian YYYYMMDD. Verify the applicable
text independently for the particular procedural event and any transition. -/
structure OriginalApplicability where
  proceduralDate : Nat
  commenced : 20041125 ≤ proceduralDate
  beforeReplacement : proceduralDate < 20230331
  originalTextIndependentlyVerified : Prop
  verified : originalTextIndependentlyVerified

inductive RecusationDecider where
  | chair | viceChair | memberDesignatedByChairOrViceChair
  deriving DecidableEq

/-- Section 47. -/
def recusationHandlingComplies (_version : OriginalApplicability)
    (addressedToChairOrTribunal memberRecused : Prop) (decider : Option RecusationDecider) :
    Prop :=
  addressedToChairOrTribunal ∧ (¬ memberRecused → decider.isSome = true)

/-- Section 48. -/
def mayPostpone (_version : OriginalApplicability)
    (earliestPossibleDate noUnreasonableDelay mayFosterSettlement : Prop) : Prop :=
  earliestPossibleDate ∧ (noUnreasonableDelay ∨ mayFosterSettlement)

/-- Section 49. -/
def preHearingPostponementRequestComplies (_version : OriginalApplicability)
    (applicationFiledWithSecretariat : Prop) : Prop := applicationFiledWithSecretariat

/-- Section 50. -/
def duringHearingPostponementRequestComplies (_version : OriginalApplicability)
    (partyRequestedInWriting partyRequestedOrally decisionRecordedInMinutes : Prop) : Prop :=
  (partyRequestedInWriting ∨ partyRequestedOrally) ∧ decisionRecordedInMinutes

/-- Section 51. -/
def replacementMayContinue (_version : OriginalApplicability)
    (soleMemberUnable replacementDesignatedByChair partiesConsent : Prop) : Prop :=
  soleMemberUnable ∧ replacementDesignatedByChair ∧ partiesConsent

def replacementMayRelyOnPriorEvidence (_version : OriginalApplicability)
    (replacementMayContinueHearing partiesConsentToReuse : Prop) : Prop :=
  replacementMayContinueHearing ∧ partiesConsentToReuse

/-- Section 52. -/
def remainingMembersMustContinue (_version : OriginalApplicability)
    (moreThanOneMember : Prop) (oneUnableToContinue : Prop) : Prop :=
  moreThanOneMember ∧ oneUnableToContinue

/-- Section 53. -/
def mayConvenePreHearingConference (_version : OriginalApplicability)
    (calledByChairOrDesignatedMember appropriateMedium : Prop) : Prop :=
  calledByChairOrDesignatedMember ∧ appropriateMedium

/-- Section 54. -/
inductive ConferencePurpose where
  | defineIssues | assessClarification | facilitateEvidenceExchange | planProcedureAndEvidence
  | examineAdmissionsOrSwornStatements | examineSimplificationOrAcceleration

def preHearingConferencePurposes (_version : OriginalApplicability) : List ConferencePurpose :=
  [.defineIssues, .assessClarification, .facilitateEvidenceExchange, .planProcedureAndEvidence,
    .examineAdmissionsOrSwornStatements, .examineSimplificationOrAcceleration]

/-- Section 55. -/
def conferenceMinutesComply (_version : OriginalApplicability)
    (admissionsAgreementsAndUndertakingsRecorded secretaryPreparedAndSigned : Prop) : Prop :=
  admissionsAgreementsAndUndertakingsRecorded ∧ secretaryPreparedAndSigned

/-- Section 56. -/
def tribunalDirectsHearing (_version : OriginalApplicability)
    (isTribunalHearing : Prop) : Prop := isTribunalHearing

/-- Section 57. -/
inductive IncidentDisposition where
  | ruleDuringHearing | takeUnderReserve

def possibleIncidentDispositions (_version : OriginalApplicability)
    (proceduralMatterOrPreliminaryInterlocutoryOrIncidentalObjection : Bool) :
    List IncidentDisposition :=
  if proceduralMatterOrPreliminaryInterlocutoryOrIncidentalObjection then
    [.ruleDuringHearing, .takeUnderReserve]
  else []

/-- Section 58. Supply the Tribunal/Bureau finding. The archive has
“abusive” in French and “excessive” in English for the middle category. -/
def mayDismissSummarilyOrImposeConditions (_version : OriginalApplicability)
    (deemedFrivolous middleStatutoryGroundEstablished deemedDilatory : Prop) : Prop :=
  deemedFrivolous ∨ middleStatutoryGroundEstablished ∨ deemedDilatory

/-- Section 59. -/
def mayOrderClosedHearing (_version : OriginalApplicability)
    (goodMoralsInterest publicOrderInterest : Prop) : Prop :=
  goodMoralsInterest ∧ publicOrderInterest

/-- Section 60. -/
def standingRequirementComplies (_version : OriginalApplicability)
    (addressesTribunalOrWitness risesAndRemainsStanding tribunalGrantedLeave : Prop) : Prop :=
  addressesTribunalOrWitness → risesAndRemainsStanding ∨ tribunalGrantedLeave

/-- Section 61. -/
def attendanceConductComplies (_version : OriginalApplicability)
    (dignity respectForJustice avoidsInterference : Prop) : Prop :=
  dignity ∧ respectForJustice ∧ avoidsInterference

/-- Section 62. -/
def mayRestrictPublication (_version : OriginalApplicability)
    (identifiedMaterial restrictionNecessaryToPreservePublicOrder : Prop) : Prop :=
  identifiedMaterial ∧ restrictionNecessaryToPreservePublicOrder

/-- Section 63. -/
def copiesOfProducedDocumentsComply (_version : OriginalApplicability)
    (membersReceivedCopy secretaryReceivedCopy otherPartiesReceivedCopy : Prop) : Prop :=
  membersReceivedCopy ∧ secretaryReceivedCopy ∧ otherPartiesReceivedCopy

/-- Section 64. -/
def partySubpoenaComplies (_version : OriginalApplicability)
    (signedByBureauMember signedByPartysCounsel : Prop) : Prop :=
  signedByBureauMember ∨ signedByPartysCounsel

/-- Section 65. -/
def tribunalMaySummonOnOwnInitiative (_version : OriginalApplicability)
    (toTestifyAtHearing toProduceDocumentAtHearing : Prop) : Prop :=
  toTestifyAtHearing ∨ toProduceDocumentAtHearing

/-- Section 66. -/
def subpoenaServiceComplies (_version : OriginalApplicability)
    (bailiffServed summoningPartyBoreCost summoningPartyProvedServiceDate : Prop) : Prop :=
  bailiffServed ∧ summoningPartyBoreCost ∧ summoningPartyProvedServiceDate

/-- Section 67. The authorized shorter period must actually be met. -/
def subpoenaServiceTimely (_version : OriginalApplicability)
    (daysBeforeHearing : Nat) (urgent allowedShorterPeriod metShorterPeriod : Prop) : Prop :=
  10 ≤ daysBeforeHearing ∨ (urgent ∧ allowedShorterPeriod ∧ metShorterPeriod)

/-- Section 68. -/
def mayUseCounselOfChoice (_version : OriginalApplicability)
    (calledToTestify : Prop) : Prop := calledToTestify

end QuebecLaw.FinancialSector.HistoricalBureauHearingsAndWitnesses
