namespace QuebecLaw.PrivateSectorPrivacy.DisagreementAndCourtReview

/-- Section 42. Models standing and subject matter. -/
def mayApplyForExamination
    (interestedPerson accessOrRectificationDisagreement section28_1Disagreement : Prop) : Prop
    :=
  interestedPerson ∧ (accessOrRectificationDisagreement ∨ section28_1Disagreement)

/-- Section 43. Models the filing deadline and dispensation. -/
def refusalDisagreementTimely
    (coveredRefusalOrDefault withinThirtyDays excusedForReasonableCause : Prop) : Prop :=
  coveredRefusalOrDefault ∧ (withinThirtyDays ∨ excusedForReasonableCause)

/-- Section 44. Models the applicant's formal requirements. -/
def applicationRequirementsMet
    (written feesPaid statesReasonsBriefly : Prop) : Prop :=
  written ∧ feesPaid ∧ statesReasonsBriefly

/-- Section 45. Models group filing through a representative. -/
def mayApplyByGroupRepresentative
    (sharedInterestInSameMatter representativeActsForGroup : Prop) : Prop :=
  sharedInterestInSameMatter ∧ representativeActsForGroup

/-- Section 46. Models the application to disregard and its deadline. -/
def mayRequestAuthorizationToDisregard
    (enterpriseHoldsPersonalInformation obviousImproprietyByNumberOrPattern
    inconsistentWithActInCommissionsOpinion sentWithinSection32PeriodFromLatestRequest : Prop) :
    Prop :=
  enterpriseHoldsPersonalInformation ∧ (obviousImproprietyByNumberOrPattern ∨
    inconsistentWithActInCommissionsOpinion) ∧ sentWithinSection32PeriodFromLatestRequest

/-- Section 47. Models a staff duty to assist with drafting. -/
def staffMustAssistWithApplication
    (interestedPerson requestedDraftingAssistance : Prop) : Prop :=
  interestedPerson ∧ requestedDraftingAssistance

/-- Section 48. Models the Commission's settlement designation power. -/
def mayDesignateSettlementPerson
    (applicationForExaminationBeforeCommission : Prop) : Prop :=
  applicationForExaminationBeforeCommission

/-- Section 49. Models the transition to examination. -/
def mustExamineDisagreement
    (commissionFindsAgreementImpossible : Prop) : Prop :=
  commissionFindsAgreementImpossible

/-- Section 50. Models acts a member may perform alone on the Commission's behalf. -/
def singleMemberMayExercisePower
    (commissionMember examinesOrDecidesDisagreement exercisesOneOfListedPowers : Prop) : Prop :=
  commissionMember ∧ (examinesOrDecidesDisagreement ∨ exercisesOneOfListedPowers)

/-- Section 50.1. Models required features and submission. -/
def proceduralRegulationRequirementsMet
    (rulesOfEvidenceAndProcedure ensuresAccessibilityQualityAndPromptness
    specifiesPeriodsFromFilingToHearing submittedForGovernmentApproval : Prop) : Prop :=
  rulesOfEvidenceAndProcedure ∧ ensuresAccessibilityQualityAndPromptness ∧
    specifiesPeriodsFromFilingToHearing ∧ submittedForGovernmentApproval

/-- Section 51. Models the statutory trigger for furnishing information. -/
def mustFurnishRequestedInformation
    (commissionRequiresInformationForExamination : Prop) : Prop :=
  commissionRequiresInformationForExamination

/-- Section 52. Models grounds for refusal or cessation of examination. -/
def mayRefuseOrCeaseExamination
    (reasonableGroundsOfFrivolityOrBadFaith clearlyPointlessInterventionWithReasonableGrounds :
    Prop) : Prop :=
  reasonableGroundsOfFrivolityOrBadFaith ∨ clearlyPointlessInterventionWithReasonableGrounds

/-- Section 53. Models the proof burden and source exception. -/
def holderBearsRectificationBurden
    (rectificationDisagreement communicatedByPersonOrWithTheirConsent : Prop) : Prop :=
  rectificationDisagreement ∧ ¬ communicatedByPersonOrWithTheirConsent

/-- Section 54. Models decision requirements and delivery. -/
def writtenDecisionDeliveryComplies
    (inWriting givesReasons copySentToParties proofOfDateOfReceipt : Prop) : Prop :=
  inWriting ∧ givesReasons ∧ copySentToParties ∧ proofOfDateOfReceipt

/-- Section 55. Models the Commission's protective order power. -/
def mayOrderToProtectPartiesRights
    (necessaryForJurisdiction considersOrderAppropriateToProtectRights : Prop) : Prop :=
  necessaryForJurisdiction ∧ considersOrderAppropriateToProtectRights

/-- Section 55.1. Models the ordinary decision deadline and valid extension. -/
def decisionReachedInTime
    (withinThreeMonthsAfterAdvisement validExtension remainedWithinExtendedPeriod : Prop) : Prop
    :=
  withinThreeMonthsAfterAdvisement ∨ (validExtension ∧ remainedWithinExtendedPeriod)

/-- Section 57. Models discretion to rule on payment of prescribed fees. -/
def mayRuleOnRegulatoryFees
    (rendersDecision feesPrescribedByRegulation : Prop) : Prop :=
  rendersDecision ∧ feesPrescribedByRegulation

/-- Section 57.1. Models correction grounds and distinct initiative and motion routes. -/
def mayCorrectCommissionDecision
    (clericalError inadvertentExcessOrOmission ownInitiative executionStarted partyMotion
    appealLodged : Prop) : Prop :=
  (clericalError ∨ inadvertentExcessOrOmission) ∧ ((ownInitiative ∧ ¬ executionStarted) ∨
    (partyMotion ∧ ¬ appealLodged))

/-- Section 58. Models enforceability timing of affirmative and prohibitory decisions. -/
def commissionDecisionEnforceable
    (requiresAction prohibitsAction receivedByParties thirtyDaysSinceReceipt
    deliveredToPartyConcerned : Prop) : Prop :=
  (requiresAction ∧ receivedByParties ∧ thirtyDaysSinceReceipt) ∨ (prohibitsAction ∧
    deliveredToPartyConcerned)

/-- Section 59. Models finality for qualifying questions of fact. -/
def factualDecisionFinal
    (questionOfFact withinCommissionJurisdiction : Prop) : Prop :=
  questionOfFact ∧ withinCommissionJurisdiction

/-- Section 60. Models discretion to declare peremption. -/
def mayDeclarePeremption
    (oneYearSinceLastUsefulFiling : Prop) : Prop :=
  oneYearSinceLastUsefulFiling

/-- Section 61. Models final appeal, interlocutory appeal and oversight contestation. -/
def courtReviewRouteAvailable
    (directlyInterested finalDecisionOnLawOrJurisdiction interlocutoryNotRemediable leaveGranted
    oversightDivisionOrder : Prop) : Prop :=
  directlyInterested ∧ (finalDecisionOnLawOrJurisdiction ∨ (interlocutoryNotRemediable ∧
    leaveGranted) ∨ oversightDivisionOrder)

/-- Section 61.1. Models content, notice and time for filing an application for leave. -/
def interlocutoryLeaveFilingComplies
    (daysAfterReceipt : Nat) (statesLawOrJurisdictionIssues explainsNoFinalRemedy
    priorNoticeToPartiesAndCommission filedAtCourtOffice : Prop) : Prop :=
  daysAfterReceipt ≤ 10 ∧ statesLawOrJurisdictionIssues ∧ explainsNoFinalRemedy ∧
    priorNoticeToPartiesAndCommission ∧ filedAtCourtOffice

/-- Section 62. Models the special judicial designation. -/
def quebecCourtJudgeAuthorized
    (courtOfQuebecJudge appointedByChiefJudge : Prop) : Prop :=
  courtOfQuebecJudge ∧ appointedByChiefJudge

/-- Section 63. Models the ordinary appeal filing requirements. -/
def finalAppealFilingComplies
    (daysAfterNotification : Nat) (filedAtCourtOfQuebec statesQuestionsOfLawOrJurisdiction :
    Prop) : Prop :=
  daysAfterNotification ≤ 30 ∧ filedAtCourtOfQuebec ∧ statesQuestionsOfLawOrJurisdiction

/-- Section 64. Models the automatic stay with its principal exception and endpoint. -/
def executionStayedAutomatically
    (noticeOfAppealOrLeaveApplicationFiled decisionOrdersCeaseOrRefrain
    quebecCourtDecisionRendered : Prop) : Prop :=
  noticeOfAppealOrLeaveApplicationFiled ∧ ¬ decisionOrdersCeaseOrRefrain ∧ ¬
    quebecCourtDecisionRendered

/-- Section 65. Models the ordinary appeal notice service requirement. -/
def appealServiceTimely
    (daysAfterFiling : Nat) (servedPartiesAndCommission : Prop) : Prop :=
  daysAfterFiling ≤ 10 ∧ servedPartiesAndCommission

/-- Section 67. Models applicable appeal rules with adaptations. -/
def appealProceduralRulesApply
    (appeal adaptedArticles351To390 : Prop) : Prop :=
  appeal → adaptedArticles351To390

/-- Section 68. Models the regulatory power and conditions. -/
def courtMayMakeImplementationRegulations
    (courtOfQuebec followsCourtsOfJusticeAct rulesNecessaryForDivision : Prop) : Prop :=
  courtOfQuebec ∧ followsCourtsOfJusticeAct ∧ rulesNecessaryForDivision

/-- Section 69. Models the rule on finality at the Court of Québec. -/
def quebecCourtDecisionWithoutAppeal
    (decisionUnderThisDivision : Prop) : Prop :=
  decisionUnderThisDivision

end QuebecLaw.PrivateSectorPrivacy.DisagreementAndCourtReview
