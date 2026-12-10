import Std

namespace QuebecLaw.FinancialSector.TribunalSafeguardsAndAppeals

/-- Section 115.15.59. -/
inductive TariffSubject where
  | administrativeFees | professionalFees | otherCharges | exemptPersonClasses

/-- Section 115.15.60. Covered Securities Act persons or organizations must
exercise the functions or powers of a covered Tribunal actor. -/
def immunityFromProceedings
    (goodFaith withinFunctions tribunalActor securitiesActActor exercisingTribunalPowers :
      Prop) : Prop :=
  goodFaith ∧ withinFunctions ∧ (tribunalActor ∨ (securitiesActActor ∧ exercisingTribunalPowers))

/-- Section 115.15.61. Civil defence and award coverage for proceedings by a third party. -/
def civilDefenceAndDamagesCovered
    (thirdPartyProceeding actInOffice grossFault separablePersonalFault : Prop) : Prop :=
  thirdPartyProceeding ∧ actInOffice ∧ ¬ grossFault ∧ ¬ separablePersonalFault

def penalOrCriminalDefenceCostCondition
    (reasonableGroundsToBelieveLawful discharged acquitted : Prop) : Prop :=
  reasonableGroundsToBelieveLawful ∨ discharged ∨ acquitted

/-- Section 115.15.62. -/
inductive TribunalCaseResult where
  | lost | wonInPart | won

def defenceCostCourtPower (result : TribunalCaseResult)
    (tribunalSuedMemberForOfficialAct : Prop) : Prop :=
  tribunalSuedMemberForOfficialAct ∧
    match result with
    | .lost | .wonInPart => True
    | .won => False

/-- Section 115.15.63. -/
def judicialReviewOrInjunctionBarred (protectedOfficialTarget jurisdictionQuestion : Prop) :
    Prop := protectedOfficialTarget ∧ ¬ jurisdictionQuestion

def appealJudgeMayAnnulSummarily (applicationMade contraryDecisionOrderOrInjunction : Prop) :
    Prop := applicationMade ∧ contraryDecisionOrderOrInjunction

/-- Section 115.16. -/
def mayAppealToCourtOfQuebec (directInterest finalTribunalDecision : Prop) : Prop :=
  directInterest ∧ finalTribunalDecision

/-- Section 115.17. The extended deadline is the deadline actually granted. -/
def appealFilingTimely (daysAfterFinalDecision : Nat)
    (withinGrantedExtension inabilityToActEstablished : Prop) : Prop :=
  (1 ≤ daysAfterFinalDecision ∧ daysAfterFinalDecision ≤ 30) ∨
    (withinGrantedExtension ∧ inabilityToActEstablished)

inductive AppellateSeat where
  | quebec | montreal
  deriving DecidableEq

def appealFilingDistrictMatches (courtOfAppealTerritorialSeat filingDistrict : AppellateSeat) :
    Prop := courtOfAppealTerritorialSeat = filingDistrict

/-- Section 115.18. -/
def appealNoticeCommunicated (daysToServeParties daysToNotifyTribunal : Nat) : Prop :=
  daysToServeParties ≤ 10 ∧ daysToNotifyTribunal ≤ 10

def exhibitTransferRequired (courtClerkRequested : Prop) : Prop := courtClerkRequested

/-- Section 115.19. -/
def appealArticlesApplicableWithAdaptations (ccpArticle : Nat) : Prop :=
  351 ≤ ccpArticle ∧ ccpArticle ≤ 390

def requiredFactumCopies : Nat := 2

/-- Section 115.20. -/
def appellateDecisionTransmissionComplies (sentByClerkToTribunalSecretary withoutDelay : Prop) :
    Prop := sentByClerkToTribunalSecretary ∧ withoutDelay

/-- Section 115.20.1. -/
def courtOfQuebecMayAdoptAppealRegulation
    (consideredNecessaryForChapter courtsOfJusticeActProcedureFollowed : Prop) : Prop :=
  consideredNecessaryForChapter ∧ courtsOfJusticeActProcedureFollowed

/-- Section 115.21. -/
def executionSuspendedOnAppeal (tribunalOrderedSuspension courtOfQuebecJudgeOrderedSuspension :
    Prop) : Prop :=
  tribunalOrderedSuspension ∨ courtOfQuebecJudgeOrderedSuspension

/-- Section 115.22. -/
def furtherAppealPermitted (decisionOfCourtOfQuebec leaveOfCourtOfAppealJudge : Prop) : Prop :=
  decisionOfCourtOfQuebec ∧ leaveOfCourtOfAppealJudge

end QuebecLaw.FinancialSector.TribunalSafeguardsAndAppeals
