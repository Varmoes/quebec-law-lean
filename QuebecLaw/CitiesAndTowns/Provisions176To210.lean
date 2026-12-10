namespace QuebecLaw.CitiesAndTowns.Provisions176To210

/-- C-19, s. 90: Attendance and recording of council acts and proceedings. -/
def CityClerkSittingDutiesSatisfied (attendsSitting recordsCouncilActsAndProceedings : Prop) : Prop :=
  attendsSitting ∧ recordsCouncilActsAndProceedings

/-- C-19, s. 92: Certified archive copies or extracts are evidence of contents. -/
def CityClerkCertifiedArchiveCopyIsEvidence (documentPreservedInMunicipalOffice clerkCertifiedCopyOrExtract : Prop) : Prop :=
  documentPreservedInMunicipalOffice ∧ clerkCertifiedCopyOrExtract

/-- C-19, s. 92.1: Correction of an obvious error in a covered act. -/
def CityClerkObviousErrorCorrectionAuthorized (coveredAct errorObviousFromSupportingDocuments : Prop) : Prop :=
  coveredAct ∧ errorObviousFromSupportingDocuments

/-- C-19, s. 93: Inspection of council archives during working hours on request. -/
def CityCouncilArchiveInspectionAvailable (inClerkCustody partOfCouncilArchives applicantRequests withinRegularWorkingHours : Prop) : Prop :=
  inClerkCustody ∧ partOfCouncilArchives ∧ applicantRequests ∧ withinRegularWorkingHours

/-- C-19, s. 96: Assistant clerk vacancy duty. -/
def AppointedCityAssistantClerkMustActDuringVacancy (appointedByCouncil clerkOfficeVacant : Prop) : Prop :=
  appointedByCouncil ∧ clerkOfficeVacant

/-- C-19, s. 97: Municipal treasurer collects and holds all municipal money. -/
def CityTreasurerCustodyResponsibilitiesSatisfied (municipalOfficerOrEmployee collectorOfMunicipalMoney depositaryOfMunicipalMoney : Prop) : Prop :=
  municipalOfficerOrEmployee ∧ collectorOfMunicipalMoney ∧ depositaryOfMunicipalMoney

/-- C-19, s. 98: Treasurer office at sitting site or location fixed by resolution. -/
def CityTreasurerOfficeVenuePermitted (atCouncilSittingPlace venueFixedByCouncilResolution : Prop) : Prop :=
  atCouncilSittingPlace ∨ venueFixedByCouncilResolution

/-- C-19, s. 99: Qualifying designated institution for deposits. -/
def CityMunicipalMoneyDepositConditionsSatisfied (bankOrAuthorizedDepositInstitution designatedByCouncil : Prop) : Prop :=
  bankOrAuthorizedDepositInstitution ∧ designatedByCouncil

/-- C-19, s. 100: Chronological accounting entries identify payers and payees. -/
def CityTreasurerAccountingEntriesCompliant (receiptsAndExpendituresRecorded inDateOrder payersAndPayeesIdentified : Prop) : Prop :=
  receiptsAndExpendituresRecorded ∧ inDateOrder ∧ payersAndPayeesIdentified

/-- C-19, s. 100.1: Both signatures required for covered instruments. -/
def CityInstrumentSignatureRequirementSatisfied (coveredNonBondInstrument mayorSigned treasurerSigned : Prop) : Prop :=
  coveredNonBondInstrument → mayorSigned ∧ treasurerSigned

/-- C-19, s. 101: Unauthorized debt discharge and municipal money lending. -/
def CityMunicipalMoneyMisconduct (treasurerOfficerOrEmployee dischargedMunicipalDebt noPaymentInCashOrAcceptedBankCheque lentMunicipalMoney : Prop) : Prop :=
  treasurerOfficerOrEmployee ∧ ((dischargedMunicipalDebt ∧ noPaymentInCashOrAcceptedBankCheque) ∨ lentMunicipalMoney)

/-- C-19, s. 102: Inspection of treasurer accounts and expense vouchers. -/
def CityTreasurerRecordsInspectionAvailable (accountBookOrExpenseVoucher applicantRequests withinRegularWorkingHours : Prop) : Prop :=
  accountBookOrExpenseVoucher ∧ applicantRequests ∧ withinRegularWorkingHours

/-- C-19, s. 104: Certified copies and extracts establish evidence of contents. -/
def CityTreasurerCertifiedDocumentIsEvidence (documentInTreasurerCustody treasurerCertifiedCopyOrExtract : Prop) : Prop :=
  documentInTreasurerCustody ∧ treasurerCertifiedCopyOrExtract

/-- C-19, s. 105: Year-end preparation, certification and material required in the report. -/
def CityYearEndFinancialReportConditionsSatisfied (preparedAtFiscalYearEnd accuracyCertified includesFinancialStatements containsMinisterRequiredMaterial : Prop) : Prop :=
  preparedAtFiscalYearEnd ∧ accuracyCertified ∧ includesFinancialStatements ∧ containsMinisterRequiredMaterial

/-- C-19, s. 105.1: Five-day public notice before tabling sitting. -/
def CityFinancialReportTablingNoticeTimely (clerkGaveRequiredPublicNotice : Prop) (daysBeforeSitting : Nat) : Prop :=
  clerkGaveRequiredPublicNotice ∧ 5 ≤ daysBeforeSitting

/-- C-19, s. 105.2: Clerk transmits filed financial report by June 30. -/
def CityFinancialReportTransmissionTimely (financialReportFiledAtCouncil sentByClerkToMinister byJune30 : Prop) : Prop :=
  financialReportFiledAtCouncil ∧ sentByClerkToMinister ∧ byJune30

/-- C-19, s. 105.2.1: Duty promptly to make correction when required by Minister. -/
def CityTreasurerMustPromptlyCorrectTransmittedReport (errorFoundAfterTransmission ministerRequiresCorrection : Prop) : Prop :=
  errorFoundAfterTransmission ∧ ministerRequiresCorrection

/-- C-19, s. 105.2.2: Mayor reports financial and audit highlights at regular sitting by September. -/
def CityMayorFinancialHighlightsReportingTimely (regularSitting heldByEndOfSeptember mayorReportedHighlightsToCitizens : Prop) : Prop :=
  regularSitting ∧ heldByEndOfSeptember ∧ mayorReportedHighlightsToCitizens

/-- C-19, s. 105.3: Council may call for detailed revenues and expenditures at any time during year. -/
def CityCouncilMayRequestDetailedFinancialAccount (councilMakesRequest forDetailedRevenuesAndExpenditures : Prop) : Prop :=
  councilMakesRequest ∧ forDetailedRevenuesAndExpenditures

/-- C-19, s. 105.4: Ordinary-year timing for tabling comparative statements. -/
def CityComparativeStatementsOrdinaryTimingSatisfied (regularNonElectionYear lastEligibleRegularSitting twoStatementsTabled : Prop) (weeksBeforeBudgetSitting : Nat) : Prop :=
  regularNonElectionYear ∧ lastEligibleRegularSitting ∧ twoStatementsTabled ∧ 4 ≤ weeksBeforeBudgetSitting

/-- C-19, s. 105.5: Five-year period for claims arising from treasurer's administration. -/
def CityTreasurerAdministrationClaimPrescribedByPeriod (claimAgainstTreasurerArisingFromAdministration : Prop) (yearsFromFinancialReport : Nat) : Prop :=
  claimAgainstTreasurerArisingFromAdministration ∧ 5 ≤ yearsFromFinancialReport

/-- C-19, s. 106: Appointed assistant acts during vacancy. -/
def AppointedCityAssistantTreasurerMustActDuringVacancy (assistantTreasurerAppointed officeVacant : Prop) : Prop :=
  assistantTreasurerAppointed ∧ officeVacant

/-- C-19, s. 107: Combination of clerk and treasurer offices on council decision. -/
def CityClerkTreasurerCombinationAvailable (councilDeemsExpedient samePersonAppointedToBothOffices : Prop) : Prop :=
  councilDeemsExpedient ∧ samePersonAppointedToBothOffices

/-- C-19, s. 107.1: Mandatory chief-auditor office at 100,000 inhabitants. -/
def CityChiefAuditorRequired (population : Nat) : Prop :=
  100000 ≤ population

/-- C-19, s. 107.2: Two-thirds council vote and single ten-year term. -/
def CityChiefAuditorAppointmentVoteAndTermSatisfied (appointmentByResolution singleTerm : Prop) (votesFor councilMembers termYears : Nat) : Prop :=
  appointmentByResolution ∧ singleTerm ∧ 2 * councilMembers ≤ 3 * votesFor ∧ termYears = 10

/-- C-19, s. 107.2.1: Ordinary exclusivity and full-time conditions. -/
def CityChiefAuditorOrdinaryWorkConditionSatisfied (worksExclusivelyInOffice worksFullTime : Prop) : Prop :=
  worksExclusivelyInOffice ∧ worksFullTime

/-- C-19, s. 107.3: Two of the statutory disqualifying classes. -/
def CityCouncilMemberOrAssociateBarredAsChiefAuditor (municipalOrApplicableBoroughCouncilMember associateOfSuchMember : Prop) : Prop :=
  municipalOrApplicableBoroughCouncilMember ∨ associateOfSuchMember

/-- C-19, s. 107.4: Qualified interim replacement by following sitting for no more than 180 days. -/
def CityActingChiefAuditorDesignationConditionsSatisfied (chiefAuditorUnableOrOfficeVacant qualifiedReplacement designatedByFollowingSitting : Prop) (days : Nat) : Prop :=
  chiefAuditorUnableOrOfficeVacant ∧ qualifiedReplacement ∧ designatedByFollowingSitting ∧ days ≤ 180

/-- C-19, s. 107.5: Budget appropriation for chief auditor expenses. -/
def CityBudgetMustIncludeChiefAuditorAppropriation (appropriationIncluded coversExpensesRelatedToAuditorDuties : Prop) : Prop :=
  appropriationIncluded ∧ coversExpensesRelatedToAuditorDuties

/-- C-19, s. 107.6: Responsibility for policies and standards governing auditing resources. -/
def CityChiefAuditorResourceManagementResponsibilityApplies (municipalPoliciesOrStandards concernAuditingResources : Prop) : Prop :=
  municipalPoliciesOrStandards ∧ concernAuditingResources

/-- C-19, s. 107.6.1: Chief auditor handles documents prepared in duties or exclusively kept for mandate. -/
def CityChiefAuditorPerformsAccessAndPrivacyDuties (preparedInAuditorDuties keptForMandate alsoKeptByBodySubjectToAccessAct : Prop) : Prop :=
  preparedInAuditorDuties ∨ (keptForMandate ∧ ¬ alsoKeptByBodySubjectToAccessAct)

end QuebecLaw.CitiesAndTowns.Provisions176To210
