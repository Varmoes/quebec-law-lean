namespace QuebecLaw.CitiesAndTowns.Provisions211To245

/-- C-19, s. 107.7. Three mandatory legal-person audit routes under paragraph 2. -/
def chiefAuditorLegalPersonCoverage (inReportingEntity municipalityOrAgentAppointsMajority holdsMajorityVotingInterests : Prop) : Prop :=
  inReportingEntity ∨ municipalityOrAgentAppointsMajority ∨ holdsMajorityVotingInterests

/-- C-19, s. 107.8. Three audit subject categories. -/
def chiefAuditSubjectsAvailable (financial compliance valueForMoney : Prop) : Prop :=
  financial ∨ compliance ∨ valueForMoney

/-- C-19, s. 107.9. Mandatory financial statement audit at $250,000. -/
def subsidizedEntityMustObtainAudit (legalPerson : Prop) (annualMunicipalSubsidyDollars : Nat) : Prop :=
  legalPerson ∧ 250000 ≤ annualMunicipalSubsidyDollars

/-- C-19, s. 107.10. Audit of recipient’s assistance-related records. -/
def assistanceRecipientAuditAvailable (receivedAssistanceFromCoveredBody relatedAccountsOrDocuments : Prop) : Prop :=
  receivedAssistanceFromCoveredBody ∧ relatedAccountsOrDocuments

/-- C-19, s. 107.11. Pension committee audit on eligible request with approval. -/
def pensionAuditAvailable (coveredPensionCommittee requestsAudit requiredCouncilConsent : Prop) : Prop :=
  coveredPensionCommittee ∧ requestsAudit ∧ requiredCouncilConsent

/-- C-19, s. 107.12. Investigation and report on council request. -/
def councilRequestedAuditInvestigationRequired (councilRequests withinChiefAuditorCompetence : Prop) : Prop :=
  councilRequests ∧ withinChiefAuditorCompetence

/-- C-19, s. 107.13. August 31 annual report deadline. -/
def chiefAuditorAnnualReportDeadline : Nat × Nat :=
  (8, 31)

/-- C-19, s. 107.16. Protection against compelled testimony and document production. -/
def protectedAuditorInformationCannotBeCompelled (coveredAuditParticipant informationObtainedInDuties : Prop) : Prop :=
  coveredAuditParticipant ∧ informationObtainedInDuties

/-- C-19, s. 107.17. Montréal committee composition constraints. -/
def montrealAuditCommitteeCompositionComplies (appointedOnCentralMayorProposal : Prop) (totalMembers reconstitutedMunicipalityRepresentatives : Nat) : Prop :=
  appointedOnCentralMayorProposal ∧ totalMembers ≤ 10 ∧ reconstitutedMunicipalityRepresentatives = 2 ∧ 2 ≤ totalMembers

/-- C-19, s. 108. Professional membership and three- to five-year term. -/
def ordinaryExternalAuditorAppointmentComplies (qualifiedProfessional : Prop) (termFiscalYears : Nat) : Prop :=
  qualifiedProfessional ∧ 3 ≤ termFiscalYears ∧ termFiscalYears ≤ 5

/-- C-19, s. 108.1. Prompt replacement before end of term. -/
def externalAuditorVacancyMustBeFilled (officeVacant beforeTermExpiry : Prop) : Prop :=
  officeVacant ∧ beforeTermExpiry

/-- C-19, s. 108.2. Population or designation gate. -/
def ordinaryExternalAuditorMandateClass (designatedInDualAppointment : Prop) (population : Nat) : Prop :=
  population < 100000 ∨ designatedInDualAppointment

/-- C-19, s. 108.2.0.1. Ordinary population band for additional biennial mandate. -/
def externalValueForMoneyMandatePopulationGate (population : Nat) : Prop :=
  10000 ≤ population ∧ population < 100000

/-- C-19, s. 108.2.0.2. Effective year offset for Commission mandate. -/
def commissionAuditBylawEffectiveFiscalYearOffset (comesIntoForceBeforeSeptemberOne : Bool) : Nat :=
  if comesIntoForceBeforeSeptemberOne then 1 else 2

/-- C-19, s. 108.2.1. Large-municipality population gate. -/
def largeMunicipalityExternalAuditMandatePopulationGate (population : Nat) : Prop :=
  100000 ≤ population

/-- C-19, s. 108.2.2. External audit may not question policy or objective merits. -/
def externalAuditRespectsPolicyLimit (callsPolicyOrObjectiveMeritsIntoQuestion : Prop) : Prop :=
  ¬ callsPolicyOrObjectiveMeritsIntoQuestion

/-- C-19, s. 108.3. Municipal treasurer delivery branch by council-designated date. -/
def externalAuditorReportDeadlineComplies (deliveredToTreasurer deliveredOnOrBeforeCouncilDate : Prop) : Prop :=
  deliveredToTreasurer ∧ deliveredOnOrBeforeCouncilDate

/-- C-19, s. 108.4. Additional audit request excluding Commission mandate. -/
def otherExternalAuditRequestAvailable (councilDeemsNecessary withinCommissionMandate : Prop) : Prop :=
  councilDeemsNecessary ∧ ¬ withinCommissionMandate

/-- C-19, s. 108.4.1. Request for necessary explanations and covered documents. -/
def externalAuditInformationAccessAvailable (authorizedExternalAuditor informationNecessaryToAudit : Prop) : Prop :=
  authorizedExternalAuditor ∧ informationNecessaryToAudit

/-- C-19, s. 108.4.2. Production of needed records from chief audit. -/
def chiefAuditorMaterialsDisclosureRequired (preparedOrUsedUnderSection1077 necessaryToExternalAuditor : Prop) : Prop :=
  preparedOrUsedUnderSection1077 ∧ necessaryToExternalAuditor

/-- C-19, s. 108.5. Disqualifying office, association or financial interest with professional practice exception. -/
def externalAuditorDisqualified (councilMember municipalOfficerOrEmployee associateOfCoveredPerson conflictingContractInterest professionalPracticeException : Prop) : Prop :=
  councilMember ∨ municipalOfficerOrEmployee ∨ associateOfCoveredPerson ∨ (conflictingContractInterest ∧ ¬ professionalPracticeException)

/-- C-19, s. 108.6. Responsibility retained for delegated employee work. -/
def delegatedAuditWorkLeavesAuditorResponsible (workEntrustedToAuditorEmployees : Prop) : Prop :=
  workEntrustedToAuditorEmployees

/-- C-19, s. 109. Written request by at least 50 ratepayers. -/
def specialAuditRequestThresholdMet (writtenRequest : Prop) (requestingRatepayers : Nat) : Prop :=
  writtenRequest ∧ 50 ≤ requestingRatepayers

/-- C-19, s. 112. Council appoints director general and determines salary. -/
def directorGeneralAppointmentDutyComplies (directorGeneralAppointed salaryFixed : Prop) : Prop :=
  directorGeneralAppointed ∧ salaryFixed

/-- C-19, s. 113. Ordinary director general authority excludes chief auditor. -/
def directorGeneralSupervisoryAuthorityApplies (municipalOfficerOrEmployee chiefAuditor : Prop) : Prop :=
  municipalOfficerOrEmployee ∧ ¬ chiefAuditor

/-- C-19, s. 114. Administration under council or executive authority. -/
def directorGeneralAdministrationDutyApplies (underCouncilOrExecutiveAuthority municipalActivity : Prop) : Prop :=
  underCouncilOrExecutiveAuthority ∧ municipalActivity

/-- C-19, s. 114.1. Selected communication duty. -/
def directorGeneralCommunicationDutyApplies (betweenCouncilExecutiveOrCommitteeAndMunicipalPersonnel : Prop) : Prop :=
  betweenCouncilExecutiveOrCommitteeAndMunicipalPersonnel

/-- C-19, s. 114.1.1. Sections 112–114.1 continue to apply despite conflicting prior charter in statutory class. -/
def directorGeneralProvisionsApplyDespitePriorCharter (municipalityGovernedByAct : Prop) : Prop :=
  municipalityGovernedByAct

/-- C-19, s. 114.2. Two exceptions to ordinary archive copy access. -/
def municipalArchiveAccessRefusalAvailable (shareholderAgreementDocument accessAct21To27Ground coveredSection33ContractDocument accessAct28To29Ground : Prop) : Prop :=
  (shareholderAgreementDocument ∧ accessAct21To27Ground) ∨ (coveredSection33ContractDocument ∧ accessAct28To29Ground)

/-- C-19, s. 114.3. Evidentiary effect of certified copies and extracts. -/
def municipalArchiveCopyProvesContents (copyOrExtract certifiedByAccessOfficer : Prop) : Prop :=
  copyOrExtract ∧ certifiedByAccessOfficer

end QuebecLaw.CitiesAndTowns.Provisions211To245
