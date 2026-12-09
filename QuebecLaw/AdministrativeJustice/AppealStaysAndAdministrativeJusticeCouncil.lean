/-! Partial legal models for J-3, sections 162 through 182. -/
namespace QuebecLaw.AdministrativeJustice.AppealStaysAndAdministrativeJusticeCouncil

inductive InstitutionalSeat where
  | tribunalPresident | tribunalNonVicePresidentMember
  | labourTribunalPresident | labourTribunalNonVicePresidentMember
  | financialMarketsTribunalPresident | financialMarketsTribunalNonVicePresidentMember
  | housingTribunalChair | housingTribunalNonViceChairMember
  | disciplinaryCouncilsSeniorChair | disciplinaryCouncilChairOtherThanDeputySenior
  deriving DecidableEq

inductive CouncilFunction where
  | ethicsCode | chapterIVComplaint | permanentDisabilityInquiry
  | section66AdministrativeRemovalInquiry
  deriving DecidableEq

/-- Section 162. Filing alone does not suspend execution. A stay is possible by order. -/
def stayEffectiveWhileLeavePending (judgeOrderedStay : Prop) : Prop :=
  judgeOrderedStay

/-- Section 163. The judgment granting leave stands in place of appeal entry. -/
def leaveJudgmentStandsForAppealEntry (leaveGranted : Prop) : Prop :=
  leaveGranted

def clerkTransmittalCompliant (leaveGranted copySentWithoutDelayToTribunalPartiesAndCounsel :
    Prop) : Prop :=
  leaveGranted → copySentWithoutDelayToTribunalPartiesAndCounsel

/-- Section 168. French wording limits consecutive renewals. -/
def renewalWithinFrenchLimit (consecutiveRenewalsIncludingProposed : Nat) : Prop :=
  consecutiveRenewalsIncludingProposed ≤ 1

/-- Section 168. English wording says the term may be renewed only once. -/
def renewalWithinEnglishLimit (renewalsIncludingProposed : Nat) : Prop :=
  renewalsIncludingProposed ≤ 1

def councilMemberHoldsOver (termExpired replacedOrReappointed : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrReappointed

def mayFinishUndecidedCaseAfterTerm (termExpired beganHearingBeforeTermEnd stillUndecided :
    Prop) : Prop :=
  termExpired ∧ beganHearingBeforeTermEnd ∧ stillUndecided

/-- Section 173. A non-public sitting requires an order and a public-order necessity. -/
def closedSittingPermitted (councilOrderedClosed necessaryForPublicOrder : Prop) : Prop :=
  councilOrderedClosed ∧ necessaryForPublicOrder

/-- Section 174. A council document or its copy is authenticated by the prescribed signer. -/
def councilDocumentAuthentic (fromCouncilOrRecords signedByChairOrSecretary : Prop) : Prop :=
  fromCouncilOrRecords ∧ signedByChairOrSecretary

def councilDocumentCopyAuthentic (fromCouncilOrRecords certifiedByChairOrSecretary : Prop) :
    Prop :=
  fromCouncilOrRecords ∧ certifiedByChairOrSecretary


/-- Section 162. Court of Québec may order stay on request, serious harm and filed leave application. -/
def judgeMayStayPendingLeave
    (stayRequested seriousHarmDemonstrated leaveApplicationFiled : Prop) : Prop :=
  stayRequested ∧ seriousHarmDemonstrated ∧ leaveApplicationFiled

/-- Section 163. Appeal stays execution absent provisional execution. Leave judgment stands for appeal entry, with clerk notice and respondent appeal options. -/
def appealStaysExecution
    (appealInPlace provisionalExecutionOrdered : Prop) : Prop :=
  appealInPlace ∧ ¬ provisionalExecutionOrdered

/-- Section 164. Appeal on existing evidence without new proof, with decision final as to appeal. -/
def appealReviewCompliant
    (reliesOnEvidenceBeforeTribunal noNewProof : Prop) : Prop :=
  reliesOnEvidenceBeforeTribunal ∧ noNewProof

/-- Section 165. Establishes Conseil de la justice administrative. -/
def administrativeJusticeCouncilEstablished : Prop :=
  True

/-- Section 166. Seat in Ville de Québec and address notice in Gazette. -/
def councilSeatCompliant
    (seatWithinVilleDeQuebec addressNoticeInGazette : Prop) : Prop :=
  seatWithinVilleDeQuebec ∧ addressNoticeInGazette

/-- Section 167. Ten institutional seats and nine outsiders, exactly two advocates or notaries among outsiders. Paragraphs 5 and 6 repealed. -/
def councilCompositionCompliant
    (otherPersons otherAdvocatesOrNotaries : Nat) (institutionalSeatsFilledWithQualifiedPeople outsidersIndependent professionalOrdersConsulted : Prop) : Prop :=
  otherPersons = 9 ∧ otherAdvocatesOrNotaries = 2 ∧ institutionalSeatsFilledWithQualifiedPeople ∧ outsidersIndependent ∧ professionalOrdersConsulted

/-- Section 168. Government-appointed categories, outsider chair, three-year terms and separate renewal and holdover rules. -/
def councilAppointmentCompliant
    (termYears : Nat) (governmentAppointedApplicableMembers chairChosenFromOutsiders : Prop) : Prop :=
  termYears = 3 ∧ governmentAppointedApplicableMembers ∧ chairChosenFromOutsiders

/-- Section 169. Vacancy filled under sections 167 and 168 rules. -/
def midTermVacancyFilledCompliantly
    (occurredMidTerm compositionRulesMet termRuleMet : Prop) : Prop :=
  occurredMidTerm ∧ compositionRulesMet ∧ termRuleMet

/-- Section 170. Secrecy and impartiality oath before chair, or for chair before Court of Québec judge. -/
def councilOathCompliant
    (councilChair : Bool) (oathTaken secrecyPromise impartialHonestBestAbility beforeChair beforeCourtOfQuebecJudge : Prop) : Prop :=
  oathTaken ∧ secrecyPromise ∧ impartialHonestBestAbility ∧ (if councilChair then beforeCourtOfQuebecJudge else beforeChair)

/-- Section 171. Unpaid default and reimbursement under government conditions. -/
def councilMemberExpensesCompliant
    (remunerated authorizedGovernmentException reimbursedEligibleExpensesUnderGovernmentTerms : Prop) : Prop :=
  (remunerated → authorizedGovernmentException) ∧ reimbursedEligibleExpensesUnderGovernmentTerms

/-- Section 171.1. Chair administers Council and designated member replaces absent or unable chair. -/
def replacementChairMustAct
    (chairAbsentOrUnable ministerDesignatedMember : Prop) : Prop :=
  chairAbsentOrUnable ∧ ministerDesignatedMember

/-- Section 172. Tribunal secretary serves as Council secretary. -/
def tribunalSecretaryActsForCouncil : Prop :=
  True

/-- Section 173. Meeting as necessary on specified request, any Québec venue, public unless proper public-order closure. -/
def meetingRequestQualifies
    (chairRequests majorityRequests ministerRequests : Prop) : Prop :=
  chairRequests ∨ majorityRequests ∨ ministerRequests

/-- Section 174. Approved and signed minutes, with separate authenticity rule for documents and copies. -/
def minutesAuthentic
    (membersApproved chairOfSittingOrSecretarySigned : Prop) : Prop :=
  membersApproved ∧ chairOfSittingOrSecretarySigned

/-- Section 175. Council may make internal rules, form committees and set powers and duties. -/
def internalGovernanceAuthorized
    (internalRulesOrCommitteeCreationOrAttribution : Prop) : Prop :=
  internalRulesOrCommitteeCreationOrAttribution

/-- Section 176. Council supplies requested activity reports or information to minister. -/
def ministerRequestedReportCompliant
    (requestedReportOrInformation provided : Prop) : Prop :=
  requestedReportOrInformation → provided

/-- Section 177. Council functions toward Tribunal, with reporting and recommendations and repealed paragraphs 1 and 6. -/
def tribunalCouncilFunctionAuthorized
    (function : CouncilFunction) (ministerRequests tribunalPresidentRequests : Prop) : Prop :=
  (function = .ethicsCode ∨ function = .chapterIVComplaint) ∨ (function = .permanentDisabilityInquiry ∧ (ministerRequests ∨ tribunalPresidentRequests)) ∨ (function = .section66AdministrativeRemovalInquiry ∧ ministerRequests)

/-- Section 178. Annual Gazette list includes section 3 and section 9 entities. -/
def annualGazetteListCompliant
    (publishedAnnuallyInGazette administrationSection3Included section9EntitiesIncluded : Prop) : Prop :=
  publishedAnnuallyInGazette ∧ administrationSection3Included ∧ section9EntitiesIncluded

/-- Section 179. Council inquiry rules of evidence and procedure submitted for government approval. -/
def inquiryBylawCompliant
    (councilBylawOnInquiryEvidenceOrProcedure submittedForGovernmentApproval : Prop) : Prop :=
  councilBylawOnInquiryEvidenceOrProcedure ∧ submittedForGovernmentApproval

/-- Section 179.1. Performance, competence, diligence and adjudicative conduct standards. -/
def tribunalMemberConductCompliant
    (dutiesPerformedUsefully competenceMaintained diligent avoidsUnderminingSituations honourDignityIntegrity : Prop) : Prop :=
  dutiesPerformedUsefully ∧ competenceMaintained ∧ diligent ∧ avoidsUnderminingSituations ∧ honourDignityIntegrity

/-- Section 180. Council ethics regulation after consultation and submission for government approval. -/
def ethicsCodeProcessCompliant
    (regulationMade presidentVicePresidentsAndMembersConsulted submittedForGovernmentApproval : Prop) : Prop :=
  regulationMade ∧ presidentVicePresidentsAndMembersConsulted ∧ submittedForGovernmentApproval

/-- Section 181. Mandatory behavior, duty and competence rules, with optional incompatibility, disclosure, gratuitous and part-time rules. -/
def ethicsCodeContentCompliant
    (rulesAndDutiesToListedGroups derogatoryConductIdentified competenceMaintenanceRules : Prop) : Prop :=
  rulesAndDutiesToListedGroups ∧ derogatoryConductIdentified ∧ competenceMaintenanceRules

/-- Section 182. Any person may complain to Council on a specified breach by tribunal member. -/
def ethicsComplaintGroundMet
    (againstTribunalMember breachesEthicsCode breachesStatutoryDuty breachesConflictsOrIncompatibleFunctionRules : Prop) : Prop :=
  againstTribunalMember ∧ (breachesEthicsCode ∨ breachesStatutoryDuty ∨ breachesConflictsOrIncompatibleFunctionRules)

end QuebecLaw.AdministrativeJustice.AppealStaysAndAdministrativeJusticeCouncil
