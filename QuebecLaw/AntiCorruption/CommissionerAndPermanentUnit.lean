namespace QuebecLaw.AntiCorruption

/-- Sections 1 and 4. Public confidence is an objective of the Act. Coordinating
prevention and enforcement on behalf of the State is the Commissioner's mission. -/
inductive AntiCorruptionActPurpose where
  | preventAndFightPublicSectorCorruption
  | strengthenConfidenceInPublicProcurementAndInstitutions
  deriving DecidableEq, Repr

def commissionerMission (onBehalfOfState coordinatesPublicSectorPreventionAndEnforcement
    statutoryIndependenceRespected : Prop) : Prop :=
  onBehalfOfState ∧ coordinatesPublicSectorPreventionAndEnforcement ∧
    statutoryIndependenceRespected

/-- Section 2. The third route concerns direction or counsel to commit either
of the two substantive classes of wrongdoing. -/
def antiCorruptionWrongdoing (federalOrQuebecLegalContravention pertainsToListedMisconduct
    misusesPublicFundsOrProperty grosslyMismanagesPublicSectorContracts
    directsOrCounselsSubstantiveWrongdoing : Prop) : Prop :=
  (federalOrQuebecLegalContravention ∧ pertainsToListedMisconduct) ∨
    misusesPublicFundsOrProperty ∨ grosslyMismanagesPublicSectorContracts ∨
    directsOrCounselsSubstantiveWrongdoing

/-- Section 3 categories refer to classifications defined in the cross-referenced statutes. -/
inductive AntiCorruptionPublicSectorCategory where
  | auditorGeneralActPublicBodyOrAgency
  | universiteDuQuebecSystem
  | otherEnumeratedUniversityInstitution
  | generalAndVocationalCollege
  | schoolGovernanceOrMontrealSchoolTaxCommittee
  | subsidizedAccreditedPrivateEducation
  | otherBudgetSupportedEducationalInstitution
  | enumeratedChildcareBody
  | healthGovernanceScheduleIIOrPrivateUnderAgreement
  | inuitNaskapiHealthInstitution
  | creeHealthRegionalCouncil
  | municipalityOrReferencedMunicipalBody
  | jamesBayAdministrationOrDelegate
  | specifiedLobbyingActAgency
  deriving DecidableEq, Repr

def otherEducationalInstitutionFundingThreshold
    (expenditures estimatedBudgetFundingExcludingTransferredAppropriations : Nat) : Prop :=
  expenditures < 2 * estimatedBudgetFundingExcludingTransferredAppropriations

/-- Section 5. The divisor is the Assembly membership, supplied as an input. -/
def assemblyTwoThirdsApproved (members votesInFavour : Nat) : Prop :=
  0 < members ∧ votesInFavour ≤ members ∧ 2 * members ≤ 3 * votesInFavour

def commissionerAppointmentAllowed (members votesInFavour : Nat)
    (primeMinisterMotion selectionCommitteeFoundQualified
      preProposalSingleClosedMeetingWithDesignatedMembers : Prop) : Prop :=
  assemblyTwoThirdsApproved members votesInFavour ∧ primeMinisterMotion ∧
    selectionCommitteeFoundQualified ∧ preProposalSingleClosedMeetingWithDesignatedMembers

def commissionerCandidacyReport (requested submitted : Nat)
    (joint containsEachRecommendation confidential : Prop) : Prop :=
  requested ≤ submitted ∧ submitted ≤ requested + 15 ∧ joint ∧
    containsEachRecommendation ∧ confidential

/-- Section 5.1. Qualification criteria and actual publication dates are inputs. -/
structure CommissionerSelectionCommitteeComposition where
  deputyMinisterPublicSecurity : Prop
  conseilDuTresorSecretary : Prop
  batonnierRecommendedAdvocate : Prop
  policeDirectorsAssociationBoardRecommendedPoliceDirector : Prop
  municipalBodiesRecommendedPerson : Prop

def CommissionerSelectionCommitteeComposition.complies
    (c : CommissionerSelectionCommitteeComposition) : Prop :=
  c.deputyMinisterPublicSecurity ∧ c.conseilDuTresorSecretary ∧ c.batonnierRecommendedAdvocate ∧
    c.policeDirectorsAssociationBoardRecommendedPoliceDirector ∧ c.municipalBodiesRecommendedPerson

def commissionerApplicationCallRequired (inYearBeforeExpiry officeJustBecameVacant : Prop) :
    Prop :=
  inYearBeforeExpiry ∨ officeJustBecameVacant

def commissionerNewApplicationCallRequired (qualifiedCandidates : Nat)
    (evaluationConcluded : Prop) : Prop :=
  evaluationConcluded ∧ qualifiedCandidates < 2

def commissionerSelectionRemunerationAllowed (governmentExceptionApplies : Prop) : Prop :=
  governmentExceptionApplies

def commissionerSelectionExpenseReimbursement (governmentExtentAllows : Prop) : Prop :=
  governmentExtentAllows

/-- Section 5.2. The term is nonrenewable and the incumbent holds over until replaced. -/
def commissionerTermYears : Nat := 7

def commissionerHoldover (termExpired replaced : Prop) : Prop :=
  termExpired ∧ ¬ replaced

def commissionerResignationNotice (writtenToMinister ministerPromptlyInformedAssemblyPresident
    inWritingToAssemblyPresident : Prop) : Prop :=
  writtenToMinister ∧ ministerPromptlyInformedAssemblyPresident ∧ inWritingToAssemblyPresident

/-- Section 5.2.1. A Police Act dismissal is a distinct statutory route. -/
def commissionerDismissalAllowed (members votesInFavour : Nat)
    (policeActDismissal appliesAssemblyProcedure forCause primeMinisterMotion
      ministerReceivedWrittenEthicsReport priorSingleClosedSummaryConsultation : Prop) : Prop :=
  policeActDismissal ∨
    (appliesAssemblyProcedure ∧ forCause ∧ primeMinisterMotion ∧
      assemblyTwoThirdsApproved members votesInFavour ∧ ministerReceivedWrittenEthicsReport ∧
      priorSingleClosedSummaryConsultation)

/-- Sections 5.2.2 and 8.2. The Minister's recommendation follows receipt of the report. -/
def governmentDisciplineConditions (byGovernment forCause
    ministerRecommendedAfterReceivingWrittenEthicsReport : Prop) : Prop :=
  byGovernment ∧ forCause ∧ ministerRecommendedAfterReceivingWrittenEthicsReport

def unpaidCommissionerSuspensionAllowed (months : Nat)
    (byGovernment forCause ministerRecommendedAfterReceivingWrittenEthicsReport : Prop) : Prop :=
  months ≤ 3 ∧
    governmentDisciplineConditions byGovernment forCause
      ministerRecommendedAfterReceivingWrittenEthicsReport

/-- Section 5.2.3. The inquiry concerns sufficient cause and has limited commissioner powers. -/
def ethicsInquiryReportRequirements (inquiryConducted writtenToMinister addressesSufficientCause :
    Prop) : Prop :=
  inquiryConducted ∧ writtenToMinister ∧ addressesSufficientCause

def ethicsInquiryPowerAllowed (ethicsCommissionerOrDesignatedPerson commissionerPower
    ordersImprisonment : Prop) : Prop :=
  ethicsCommissionerOrDesignatedPerson ∧ commissionerPower ∧ ¬ ordersImprisonment

/-- Sections 5.3–5.6. Provisional relief with pay differs from suspension without pay. -/
def commissionerPoliceActQualifications (meetsSection115FirstParagraphExceptSubparagraph4 :
    Prop) : Prop :=
  meetsSection115FirstParagraphExceptSubparagraph4

def commissionerPaidProvisionalRelief (orderedByMinister urgentSituationRequiringIntervention
    presumedSeriousFault remunerationContinues : Prop) : Prop :=
  orderedByMinister ∧ remunerationContinues ∧
    (urgentSituationRequiringIntervention ∨ presumedSeriousFault)

def commissionerEmploymentConditions (governmentDetermination onMinisterRecommendation
    fixedRemunerationReduced : Prop) : Prop :=
  governmentDetermination ∧ onMinisterRecommendation ∧ ¬ fixedRemunerationReduced

def commissionerServiceRestrictions (fullTime partisanPoliticalActivity : Prop) : Prop :=
  fullTime ∧ ¬ partisanPoliticalActivity

/-- Section 6 has two distinct temporary appointment routes. -/
def commissionerTemporaryReplacement (ministerAppointed absentOrUnable throughoutReplacement :
    Prop) : Prop :=
  ministerAppointed ∧ absentOrUnable ∧ throughoutReplacement

def interimCommissionerAppointment (months : Nat) (ministerAppointed officeVacant : Prop) :
    Prop :=
  months ≤ 18 ∧ ministerAppointed ∧ officeVacant

/-- Sections 7, 8 and 8.1. Territorial peace-officer status and the oath schedule
turn on the office. -/
inductive AntiCorruptionCommissionerOffice where
  | commissioner
  | associateAudits
  | associateInvestigations
  deriving DecidableEq, Repr

def hasQuebecWidePeaceOfficerStatus (office : AntiCorruptionCommissionerOffice) : Bool :=
  office != .associateAudits

def antiCorruptionOathSchedule (office : AntiCorruptionCommissionerOffice) : Nat :=
  if office == .associateAudits then 2 else 1

def antiCorruptionOathComplies (office : AntiCorruptionCommissionerOffice) (schedule : Nat)
    (beforeCourtOfQuebecJudge : Prop) : Prop :=
  schedule = antiCorruptionOathSchedule office ∧ beforeCourtOfQuebecJudge

inductive AssociateCommissionerSelectionStream where
  | audits
  | investigations
  deriving DecidableEq, Repr

def associateCommissionerSelection
    (stream : AssociateCommissionerSelectionStream)
    (ministerFormedCommittee commissionerAndDeputyMinisterOnCommittee
      orderRecommendedAccountant associationBoardRecommendedPoliceDirector declaredQualified
      governmentAppointedOnMinisterRecommendation : Prop) : Prop :=
  ministerFormedCommittee ∧ commissionerAndDeputyMinisterOnCommittee ∧ declaredQualified ∧
    governmentAppointedOnMinisterRecommendation ∧
    match stream with
    | .audits => orderRecommendedAccountant
    | .investigations => associationBoardRecommendedPoliceDirector

/-- Sections 8.2–8.3. Independence applies subject to the Act. Adapted cross-references
are represented as requirements to be established for the associate office. -/
def associateTermAllowed (years : Nat) (fixedTerm : Prop) : Prop :=
  fixedTerm ∧ years ≤ 5

def associateHoldover (termExpired reappointed replaced : Prop) : Prop :=
  termExpired ∧ ¬ reappointed ∧ ¬ replaced

def associateResignationNotice (writtenToCommissioner : Prop) : Prop :=
  writtenToCommissioner

def associateCommissionerFunctions (statutoryFunctions statutoryIndependenceRespected
    adaptedRequirementsMet : Prop) : Prop :=
  statutoryFunctions ∧ statutoryIndependenceRespected ∧ adaptedRequirementsMet

/-- Sections 8.4–8.6. Audit associates and appointed staff belong to the specialized
force without being listed in section 8.4(1) as police members. -/
inductive SpecializedForceRole where
  | commissioner
  | investigationsAssociate
  | seniorOfficer
  | juniorOfficer
  | constable
  | auditsAssociate
  | section12AppointedPersonnel
  deriving DecidableEq, Repr

def listedAsPoliceMember (role : SpecializedForceRole) : Bool :=
  role != .auditsAssociate && role != .section12AppointedPersonnel

def antiCorruptionUnitDesignation (governmentDesignated departmentOrBodyAuditOrInvestigationUnit
    coordinatedByMatchingAssociate : Prop) : Prop :=
  governmentDesignated ∧ departmentOrBodyAuditOrInvestigationUnit ∧ coordinatedByMatchingAssociate

def permanentAntiCorruptionUnitMembership (inSpecializedPoliceForce designatedTeamOrUnit : Prop) :
    Prop :=
  inSpecializedPoliceForce ∨ designatedTeamOrUnit

/-- Sections 8.7–8.8. Service assistance differs from notice on reasonable cause
arising during a police investigation. -/
def sureteSupportRequirements (commissionerRequires supportMadeAvailable personnelCooperate
    agreementTermsMet : Prop) : Prop :=
  commissionerRequires → supportMadeAvailable ∧ personnelCooperate ∧ agreementTermsMet

def policeNoticeOfWrongdoingRequired (duringInvestigation reasonableCauseWrongdoingCommitted :
    Prop) : Prop :=
  duringInvestigation ∧ reasonableCauseWrongdoingCommitted

def investigationContinuationArranged (determinedByCommissioner cooperationWithPoliceForce :
    Prop) : Prop :=
  determinedByCommissioner ∧ cooperationWithPoliceForce

end QuebecLaw.AntiCorruption
