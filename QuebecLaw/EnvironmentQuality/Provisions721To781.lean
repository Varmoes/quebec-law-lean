namespace QuebecLaw.EnvironmentQuality.Provisions721To781

/-- Q-2, s. 155. Written ministerial notice at the options stage. -/
def earlyWrittenProjectNoticeComplies (automaticallySubject writtenNoticeAtOptionsStage : Prop) : Prop :=
  automaticallySubject → writtenNoticeAtOptionsStage

/-- Q-2, s. 156. Preliminary filing for §154 instrument. -/
def jamesBayPreliminaryFiling (seeksCertificateOrAttestation prescribedInformationSent : Prop) : Prop :=
  seeksCertificateOrAttestation → prescribedInformationSent

/-- Q-2, s. 157. Repeat committee consultation before transmission. -/
def screeningReconsultationRequired (outsideAutomaticClasses disagreesWithRecommendation : Prop) : Prop :=
  outsideAutomaticClasses ∧ disagreesWithRecommendation

/-- Q-2, s. 158. Repeat consultation on departing from assessment advice. -/
def studyDirectionReconsultationRequired (subjectToAssessment departsFromCommitteeAdvice : Prop) : Prop :=
  subjectToAssessment ∧ departsFromCommitteeAdvice

/-- Q-2, s. 159. Baseline 30 days from receipt. -/
def screeningCommunicationTimely (daysFromPreliminaryReceipt : Nat) (extensionApplies : Prop) : Prop :=
  daysFromPreliminaryReceipt ≤ 30 ∨ extensionApplies

/-- Q-2, s. 160. Application with statement and distribution. -/
def jamesBayStatementTransmission (statementAndApplicationSent copiesToCommitteeAndCreeGovernment : Prop) : Prop :=
  statementAndApplicationSent ∧ copiesToCommitteeAndCreeGovernment

/-- Q-2, s. 161. Default 30 days for Cree governmental, band and village representations. -/
def creeRepresentationsTimely (daysFromCreeGovernmentReceipt : Nat) (extensionApplies : Prop) : Prop :=
  daysFromCreeGovernmentReceipt ≤ 30 ∨ extensionApplies

/-- Q-2, s. 162. Review Committee’s baseline 45 days. -/
def jamesBayReviewRecommendationTimely (daysFromCommitteeReceipt : Nat) (extensionApplies : Prop) : Prop :=
  daysFromCommitteeReceipt ≤ 45 ∨ extensionApplies

/-- Q-2, s. 163. Preliminary or insufficient assessment triggers supplemental process. -/
def supplementalAssessmentTrigger (preliminary insufficient : Prop) : Prop :=
  preliminary ∨ insufficient

/-- Q-2, s. 164. Written decision and copy duties. -/
def jamesBayDecisionDelivery (satisfied writtenDecisionToApplicant copyToCreeGovernment : Prop) : Prop :=
  satisfied → writtenDecisionToApplicant ∧ copyToCreeGovernment

/-- Q-2, s. 165. Exceptional nondisclosure gate. -/
def exceptionalNondisclosureAvailable (preliminaryInformation seriousReason : Prop) : Prop :=
  preliminaryInformation ∧ seriousReason

/-- Q-2, s. 166. Delegated jurisdiction excludes §35(a),(d) projects. -/
def localMinisterialJurisdiction (validLocalAppointment correspondingCategoryInTerritory excludedProject : Prop) : Prop :=
  validLocalAppointment ∧ correspondingCategoryInTerritory ∧ ¬ excludedProject

/-- Q-2, s. 167. Government intervention gate. -/
def jamesBayGovernmentIntervention (categoryIRulesRespected publicInterest unauthorizedOrConditionsToModify : Prop) : Prop :=
  categoryIRulesRespected ∧ publicInterest ∧ unauthorizedOrConditionsToModify

/-- Q-2, s. 168. North-of-55 coverage with Cree Category I/II exception. -/
def kativikChapterApplies (northOf55 excludedGreatWhaleRiverCreeLand : Prop) : Prop :=
  northOf55 ∧ ¬ excludedGreatWhaleRiverCreeLand

/-- Q-2, s. 169. Three archived statutory names of the established committee. -/
def kativikAdvisoryCommitteeNames : List String :=
  ["Comité consultatif de l’environnement Kativik", "Kativik Nunamut Isumasaliuriyingita Katimayingit", "Kativik Environmental Advisory Committee"]

/-- Q-2, s. 170. Ordinary 3/3/3 appointment split. -/
def ordinaryAdvisoryAppointments (quebec federal kativik : Nat) : Prop :=
  quebec = 3 ∧ federal = 3 ∧ kativik = 3

/-- Q-2, s. 171. Quorum allows operation through vacancy. -/
def advisoryContinuesDespiteVacancy (canFormQuorum : Prop) : Prop :=
  canFormQuorum

/-- Q-2, s. 172. Unanimous agreement and Gazette notice. -/
def advisoryAllocationChangeRequirements (unanimousAgreement gazetteNoticePublished : Prop) : Prop :=
  unanimousAgreement ∧ gazetteNoticePublished

/-- Q-2, s. 173. Head office geographic gate. -/
def advisoryHeadOfficeComplies (inBoundariesExtensionTerritory : Prop) : Prop :=
  inBoundariesExtensionTerritory

/-- Q-2, s. 174. Annual approval and voted-financing gate. -/
def advisorySecretariatBudgetComplies (approvedAnnually financedByAnnualAppropriation : Prop) : Prop :=
  approvedAnnually ∧ financedByAnnualAppropriation

/-- Q-2, s. 175. Consultation on covered laws and regulations. -/
def advisoryConsultationRequiredForLawmaking (inOwnJurisdiction qualifyingRulesForTerritory : Prop) : Prop :=
  inOwnJurisdiction ∧ qualifyingRulesForTerritory

/-- Q-2, s. 176. Identifies three cross-applied provisions. -/
def adaptedAdvisorySections : List Nat :=
  [141, 143, 147]

/-- Q-2, s. 177. Consultation on major implementation and land-use issues. -/
def advisoryImplementationConsultationRequired (majorImplementationIssueOrLandUseMeasure : Prop) : Prop :=
  majorImplementationIssueOrLandUseMeasure

/-- Q-2, s. 178. Pre-finalization referral of covered tactical plan. -/
def forestPlanReviewComplies (coveredPlan sentBeforeFinalization : Prop) : Prop :=
  coveredPlan → sentBeforeFinalization

/-- Q-2, s. 179. Communication of decisions and recommendations. -/
def advisoryDecisionTransmissionComplies (sentToAppropriateGovernmentOrMunicipality : Prop) : Prop :=
  sentToAppropriateGovernmentOrMunicipality

/-- Q-2, s. 180. Municipal request triggering access to material obtained from government or agency. -/
def municipalAccessDuty (municipalityRequests governmentOrAgencyMaterialObtained : Prop) : Prop :=
  municipalityRequests ∧ governmentOrAgencyMaterialObtained

/-- Q-2, s. 181. Three archived statutory names of the established commission. -/
def kativikCommissionNames : List String :=
  ["Commission de la qualité de l’environnement Kativik", "Kativik Nunaup Piusisusianingata Katimayingit", "Kativik Environmental Quality Commission"]

/-- Q-2, s. 182. 5/4 split, chair approval and classified community composition. -/
def ordinaryCommissionAppointments (quebec kativik : Nat) (chairApprovedByKativik compositionCondition : Prop) : Prop :=
  quebec = 5 ∧ kativik = 4 ∧ chairApprovedByKativik ∧ compositionCondition

/-- Q-2, s. 183. Public decision register at head office. -/
def commissionPublicRegisterComplies (atHeadOffice decisionsAndRelatedData publicConsultationAvailable : Prop) : Prop :=
  atHeadOffice ∧ decisionsAndRelatedData ∧ publicConsultationAvailable

/-- Q-2, s. 184. Public Service Act applies to staffing. -/
def commissionStaffAppointmentsComply (appointedUnderPublicServiceAct : Prop) : Prop :=
  appointedUnderPublicServiceAct

/-- Q-2, s. 185. Both approvals for Commission rules. -/
def commissionRuleApprovalsMet (approvedByMinister approvedByKativik : Prop) : Prop :=
  approvedByMinister ∧ approvedByKativik

/-- Q-2, s. 186. Due consideration duty for covered bodies. -/
def northernEnvironmentalPrinciplesDuty (coveredBodyExercisingFunctions principlesConsidered : Prop) : Prop :=
  coveredBodyExercisingFunctions → principlesConsidered

/-- Q-2, s. 187. Early assessment and review standard. -/
def earliestPracticableAssessmentComplies (assessmentAndReviewAtEarliestPracticablePoint : Prop) : Prop :=
  assessmentAndReviewAtEarliestPracticablePoint

/-- Q-2, s. 188. Schedule A subject class with inputs for consistent classification. -/
def kativikAutomaticAssessmentClass (listedInScheduleA listedInScheduleB : Prop) : Prop :=
  listedInScheduleA ∧ ¬ listedInScheduleB

/-- Q-2, s. 189. Automatic exemption, reviewed authorization or Ministerial exemption attestation. -/
def kativikProjectAuthorizationGate (automaticallyExempt certificateAfterReview exemptionAttested : Prop) : Prop :=
  automaticallyExempt ∨ certificateAfterReview ∨ exemptionAttested

/-- Q-2, s. 190. Preliminary filing for §189 instrument. -/
def kativikPreliminaryFiling (seeksCertificateOrAttestation prescribedInformationSent : Prop) : Prop :=
  seeksCertificateOrAttestation → prescribedInformationSent

/-- Q-2, s. 191. Minister’s transmittal to Commission. -/
def commissionPreliminaryInformationDuty (ministerHasPreliminaryInformation sentToCommission : Prop) : Prop :=
  ministerHasPreliminaryInformation → sentToCommission

/-- Q-2, s. 192. Transmission of unscheduled project screening decision. -/
def commissionScreeningDeliveryRequired (outsideAutomaticClasses decisionSentToMinister : Prop) : Prop :=
  outsideAutomaticClasses → decisionSentToMinister

/-- Q-2, s. 192.1. Notice to Naskapi village when review required for specified lands. -/
def naskapiScreeningNoticeRequired (commissionRequiresReview categoryIBNOrIIN : Prop) : Prop :=
  commissionRequiresReview ∧ categoryIBNOrIIN

/-- Q-2, s. 193. Applicable process despite other permits. -/
def specialAssessmentRequiredDespiteOtherPermits (submittedToAssessment specialProcedureFollowed : Prop) : Prop :=
  submittedToAssessment → specialProcedureFollowed

/-- Q-2, s. 194. Default Gazette notice deadline. FR refers to information under §191. -/
def commissionNoticeTimely (daysAfterApplicableTrigger : Nat) : Prop :=
  daysAfterApplicableTrigger ≤ 30

/-- Q-2, s. 195. Consultation, decision and notification. -/
def commissionStudyScopingRequirements (commissionConsulted scopeAndContentsDecided proponentInformed : Prop) : Prop :=
  commissionConsulted ∧ scopeAndContentsDecided ∧ proponentInformed

/-- Q-2, s. 196. Statement with application. -/
def kativikStudyFilingComplies (impactStatementDelivered authorizationApplicationIncluded : Prop) : Prop :=
  impactStatementDelivered ∧ authorizationApplicationIncluded

/-- Q-2, s. 197. Required evaluation and consideration. -/
def commissionImpactReviewComplies (statementEvaluated statutoryConsiderationsTakenIntoAccount : Prop) : Prop :=
  statementEvaluated ∧ statutoryConsiderationsTakenIntoAccount

/-- Q-2, s. 198. Pre-decision notice trigger for material problems. -/
def projectIssueDisclosureTrigger (beforeDecision issueMayCauseImportantNegativeImpact : Prop) : Prop :=
  beforeDecision ∧ issueMayCauseImportantNegativeImpact

/-- Q-2, s. 199. Own-initiative written submissions. -/
def writtenProjectRepresentationAvailable (interestedPersonOrGroup : Prop) : Prop :=
  interestedPersonOrGroup

/-- Q-2, s. 200. Default deadline from complete-file notice for automatic or §192-selected projects. -/
def commissionDecisionBaselineDays (automaticallySubject : Bool) : Nat :=
  if automaticallySubject then 90 else 45

/-- Q-2, s. 201. Execution or Minister-authorized substitution. -/
def commissionDecisionImplementationGate (implementsCommissionDecision ministerAuthorizedSubstitution : Prop) : Prop :=
  implementsCommissionDecision ∨ ministerAuthorizedSubstitution

/-- Q-2, s. 202. Commission access to necessary or useful ordinary government information. -/
def commissionInformationAccessAvailable (necessaryOrUseful heldAndOrdinarilyAvailable coveredTerritorialActivity : Prop) : Prop :=
  necessaryOrUseful ∧ heldAndOrdinarilyAvailable ∧ coveredTerritorialActivity

/-- Q-2, s. 203. Public-interest exemption from all or part of procedure. -/
def publicInterestProcedureExemptionAvailable (governmentConsidersExemptionNecessaryInPublicInterest : Prop) : Prop :=
  governmentConsidersExemptionNecessaryInPublicInterest

/-- Q-2, s. 204. Two conformity objects of Ministerial oversight. -/
def authorizedProjectConformityOversight (plansConformToCertificate projectConformsToConditions : Prop) : Prop :=
  plansConformToCertificate ∧ projectConformsToConditions

/-- Q-2, s. 205. Relevant recommendation for regulation under clauses (c),(d), scoped to Divisions II or III. -/
def scheduleAdjustmentRecommendationGate (divisionII creeRecommendation makivikRecommendation : Prop) : Prop :=
  (divisionII → creeRecommendation) ∧ (¬ divisionII → makivikRecommendation)

/-- Q-2, s. 206. Gazette publication trigger for covered rules. -/
def northernInternalRulesInForce (gazettePublicationOccurred : Prop) : Prop :=
  gazettePublicationOccurred

/-- Q-2, s. 207. Excludes Chapter I Division XI for covered Division II/III decisions. -/
def chapterOneDivisionXIExcluded (coveredDecision makerMinisterOrSection166Appointee : Prop) : Prop :=
  coveredDecision ∧ makerMinisterOrSection166Appointee

/-- Q-2, s. 208. Ecological-only statutory review trigger. -/
def agreementEcologicalReviewOnly (projectWithinAgreementParagraph813 : Prop) : Prop :=
  projectWithinAgreementParagraph813

/-- Q-2, s. 209. La Grande (1975) exception for specified Divisions II/III procedures. -/
def laGrandeAssessmentException (projectAsDescribedInAgreement : Prop) : Prop :=
  projectAsDescribedInAgreement

/-- Q-2, s. 210. Designation authority subject to local appointment rule. -/
def replacementDecisionMakerDesignationAvailable (respectsSection166FirstParagraph : Prop) : Prop :=
  respectsSection166FirstParagraph

/-- Q-2, s. 211. Exceptions to one-procedure rule. -/
def multipleNorthernAssessmentException (partlyAffectsBothNorthernTerritories partlyAffectsOtherTerritory : Prop) : Prop :=
  partlyAffectsBothNorthernTerritories ∨ partlyAffectsOtherTerritory

/-- Q-2, s. 212. Personal immunity for specified members’ acts. -/
def northernMemberPersonalImmunity (coveredMember goodFaith inPerformanceOfFunctions : Prop) : Prop :=
  coveredMember ∧ goodFaith ∧ inPerformanceOfFunctions

/-- Q-2, s. 213. Territorial exclusion, with §22 and specified BAPE regulation exceptions classified. -/
def generalAssessmentSubdivisionExcluded (inNorthernTerritories preservedRegulation : Prop) : Prop :=
  inNorthernTerritories ∧ ¬ preservedRegulation

end QuebecLaw.EnvironmentQuality.Provisions721To781
