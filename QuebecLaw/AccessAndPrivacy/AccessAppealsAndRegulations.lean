/-! Partial A-2.1 model of appeal proceedings, contestations and regulations. -/
namespace QuebecLaw.AccessAndPrivacy.AccessAppealsAndRegulations

/-- Section 146. -/
def commissionFactDecisionFinal (withinCommissionCompetence questionOfFact : Prop) : Prop :=
  withinCommissionCompetence ∧ questionOfFact

inductive Edition where
  | fr | en

/-- Section 146.1. English expressly adds an agreement qualifier. -/
def commissionMayDeclareReviewPerempted (edition : Edition)
    (applicationForReview ofAnAgreement oneYearSinceLastUsefulAct : Prop) : Prop :=
  applicationForReview ∧ oneYearSinceLastUsefulAct ∧
    match edition with
    | .fr => True
    | .en => ofAnAgreement

inductive Challenge where
  | finalAppeal (questionOfLawOrJurisdiction : Prop)
  | interlocutoryAppeal (questionOfLawOrJurisdiction leaveGranted noRemedyByFinalDecision : Prop)
  | oversightOrderContestation

/-- Section 147. -/
def challengeAvailable (directlyInterested : Prop) (challenge : Challenge) : Prop :=
  directlyInterested ∧
    match challenge with
    | .finalAppeal qualifyingQuestion => qualifyingQuestion
    | .interlocutoryAppeal qualifyingQuestion leave noFinalRemedy =>
      qualifyingQuestion ∧ leave ∧ noFinalRemedy
    | .oversightOrderContestation => True

/-- Section 147.1. Days run from the parties' receipt of the decision. -/
def leaveApplicationCompliant
    (specifiesLawOrJurisdictionQuestions explainsNoFinalRemedy noticeToPartiesAndCommission
      filedAtCourtOffice : Prop) (daysFromReceipt : Nat) : Prop :=
  specifiesLawOrJurisdictionQuestions ∧ explainsNoFinalRemedy ∧ noticeToPartiesAndCommission ∧
    filedAtCourtOffice ∧ daysFromReceipt ≤ 10

def judgmentServesAsAppealNotice (interlocutoryLeaveGranted : Prop) : Prop :=
  interlocutoryLeaveGranted

/-- Section 148. -/
def courtOfQuebecJudgeMayExerciseJurisdiction (designatedByChiefJudge : Prop) : Prop :=
  designatedByChiefJudge

/-- Section 149. The specifying requirement concerns law or jurisdiction for
final appeals, and the questions to be examined for oversight contestations. -/
def finalAppealOrContestationFiledCompliantly
    (filedAtCourtOffice requiredQuestionsSpecified : Prop) (daysFromNotification : Nat) : Prop :=
  filedAtCourtOffice ∧ requiredQuestionsSpecified ∧ daysFromNotification ≤ 30

/-- Section 150. The automatic stay ends when the court renders its decision. -/
def executionAutomaticallySuspended
    (appealNoticeOrInterlocutoryLeaveApplicationFiled decisionOrdersBodyToCeaseOrRefrain
      courtDecisionRendered : Prop) : Prop :=
  appealNoticeOrInterlocutoryLeaveApplicationFiled ∧
    ¬ decisionOrdersBodyToCeaseOrRefrain ∧ ¬ courtDecisionRendered

def judgeMayStayOversightOrder
    (urgentMotionHeardAndDecided urgency seriousAndIrreparableInjuryRisk : Prop) : Prop :=
  urgentMotionHeardAndDecided ∧ (urgency ∨ seriousAndIrreparableInjuryRisk)

/-- Section 151. For contestations, other parties are served where applicable. -/
def serviceCompliant (commissionServed anyRequiredOtherPartiesServed : Prop)
    (daysFromFiling : Nat) : Prop :=
  commissionServed ∧ anyRequiredOtherPartiesServed ∧ daysFromFiling ≤ 10

def jointRecordTransmissionCompliant
    (commissionSecretarySentDecisionOrOrder accompanyingDocumentsSent sentToCourtOffice :
      Prop) : Prop :=
  commissionSecretarySentDecisionOrOrder ∧ accompanyingDocumentsSent ∧ sentToCourtOffice

inductive ProcedureRules where
  | adaptedCivilProcedureArticles351Through390WithoutMandatoryClaimsStatement
  | civilProcedureBookTwo

/-- Section 152. -/
def procedureForChallenge : Challenge → ProcedureRules
  | .oversightOrderContestation => .civilProcedureBookTwo
  | _ => .adaptedCivilProcedureArticles351Through390WithoutMandatoryClaimsStatement

/-- Section 153. Court rules must follow the Courts of Justice Act procedure. -/
def courtMayAdoptRules (judgedNecessary courtsOfJusticeActProcedure : Prop) : Prop :=
  judgedNecessary ∧ courtsOfJusticeActProcedure

/-- Section 154. -/
def courtOfQuebecDecisionIsWithoutAppeal (decisionUnderDivision : Prop) : Prop :=
  decisionUnderDivision

inductive RegulationSubject where
  | feeAndPaymentTerms (disabilityPolicyTakenIntoAccount : Prop)
  | feeExemptions | anotherPublicBodyDocumentDefinition
  | distributionAndPrivacy | committeeExemptionOrModifiedDuties
  | governanceRules | policy | incidentNotices | incidentRegister
  | anonymization | internalSecurityBodyDesignation | commissionFees | other

/-- Section 155. Distribution and privacy rules can vary by public-body category. -/
def regulationSubjectAuthorized : RegulationSubject → Prop
  | .feeAndPaymentTerms policyAccountedFor => policyAccountedFor
  | .other => False
  | _ => True

inductive RegulationCategory where
  | persons | publicBodies | information | documents | files

/-- The second paragraph of section 155 applies to regulations under that section. -/
def categorizationAuthorized (withinRegulatoryPower : Prop) (_ : RegulationCategory) : Prop :=
  withinRegulatoryPower

/-- Section 156. The notice gives a minimum interval from publication. -/
def draftRegulationPublicationCompliant
    (priorCommissionOpinion ministerPublishedDraftInGazette adoptionNotice : Prop)
    (statedMinimumDaysBeforeSubmission : Nat) : Prop :=
  priorCommissionOpinion ∧ ministerPublishedDraftInGazette ∧ adoptionNotice ∧
    45 ≤ statedMinimumDaysBeforeSubmission

end QuebecLaw.AccessAndPrivacy.AccessAppealsAndRegulations
