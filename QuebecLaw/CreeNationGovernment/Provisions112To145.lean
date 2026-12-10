namespace QuebecLaw.CreeNationGovernment.Provisions112To145

/-- G-1.031, s. 81. Annual adoption of balanced budget for next fiscal year. -/
def annualBudgetDutyComplies (consideredForNextFiscalYear adopted balanced : Prop) : Prop :=
  consideredForNextFiscalYear → adopted ∧ balanced

/-- G-1.031, s. 82. Three authorized budget-bylaw subject areas. -/
def budgetBylawSubjectAuthorized (preparation appropriation dispositionOfUnused : Prop) : Prop :=
  preparation ∨ appropriation ∨ dispositionOfUnused

/-- G-1.031, s. 83. Proper books and comparison with budgets. -/
def financialRecordDutyComplies (properAccounts properFinancialRecords allowBudgetComparison : Prop) : Prop :=
  properAccounts ∧ properFinancialRecords ∧ allowBudgetComparison

/-- G-1.031, s. 84. Treasurer availability certificate as condition of effect for covered resolution or bylaw. -/
def expenditureInstrumentEffectGate (coveredFundExpenditure treasurerCertifiesAvailableMoneys : Prop) : Prop :=
  coveredFundExpenditure → treasurerCertifiesAvailableMoneys

/-- G-1.031, s. 85. Public tender threshold for covered contracts subject to Agreement preferences. -/
def publicTenderRequired (coveredNonprofessionalContract agreementPreferenceDisplaces : Prop) (expenditureDollars : Nat) : Prop :=
  coveredNonprofessionalContract ∧ ¬ agreementPreferenceDisplaces ∧ 50000 ≤ expenditureDollars

/-- G-1.031, s. 86. Comparative statements and selected contents. -/
def financialStatementsSelectedContents (comparative balanceSheet revenueExpenseAndComparison : Prop) : Prop :=
  comparative ∧ balanceSheet ∧ revenueExpenseAndComparison

/-- G-1.031, s. 87. Separation of cash and debts from debtors. -/
def balanceSheetSelectedClassesSeparate (cashSeparate debtorDebtSeparate : Prop) : Prop :=
  cashSeparate ∧ debtorDebtSeparate

/-- G-1.031, s. 88. Member access on request and automatic Council and Board distribution. -/
def financialDocumentCopiesAvailable (adultMemberRequested councilOrBoardCopiesSent promptlyMadeAvailable : Prop) : Prop :=
  (adultMemberRequested → promptlyMadeAvailable) ∧ councilOrBoardCopiesSent

/-- G-1.031, s. 89. Adoption by resolution and signature evidence. -/
def financialApprovalEvidenceComplies (relevantCouncilAndBoardResolutions correspondingSignatures : Prop) : Prop :=
  relevantCouncilAndBoardResolutions ∧ correspondingSignatures

/-- G-1.031, s. 90. Annual appointment and remuneration alternatives. -/
def annualAuditorAppointmentComplies (auditorAppointedAtAnnualMeeting remunerationFixed councilAuthorizedToFix : Prop) : Prop :=
  auditorAppointedAtAnnualMeeting ∧ (remunerationFixed ∨ councilAuthorizedToFix)

/-- G-1.031, s. 91. Ministerial fallback after meeting and Council fail to appoint. -/
def ministerialFallbackAuditorAppointmentAvailable (noAnnualMeetingAppointment councilDidNotAppoint adultMemberApplied : Prop) : Prop :=
  noAnnualMeetingAppointment ∧ councilDidNotAppoint ∧ adultMemberApplied

/-- G-1.031, s. 92. Duty to fill vacancy and continuity while vacant. -/
def auditorVacancyResponseComplies (vacancy filledByCouncil incumbentRemains incumbentContinuesActing : Prop) : Prop :=
  (vacancy → filledByCouncil) ∧ (vacancy ∧ incumbentRemains → incumbentContinuesActing)

/-- G-1.031, s. 93. Two mandated auditor statements. -/
def auditReportRequiredStatementsPresent (disclosesInformationSufficiency addressesFairPresentation : Prop) : Prop :=
  disclosesInformationSufficiency ∧ addressesFairPresentation

/-- G-1.031, s. 94. Access to information and explanation from covered persons. -/
def auditorInformationDemandAvailable (classifiedCurrentOrFormerActor informationNecessary : Prop) : Prop :=
  classifiedCurrentOrFormerActor ∧ informationNecessary

/-- G-1.031, s. 95. Recording and signatures. -/
def meetingMinutesExecutionComplies (recordedInSecretaryBooks chairSigned secretarySigned : Prop) : Prop :=
  recordedInSecretaryBooks ∧ chairSigned ∧ secretarySigned

/-- G-1.031, s. 96. Proof of contents for duly executed minutes or certified records. -/
def minutesOrDocumentsEvidentiaryGate (minutesApprovedAndSigned qualifyingRecordCertified : Prop) : Prop :=
  minutesApprovedAndSigned ∨ qualifyingRecordCertified

/-- G-1.031, s. 97. Selected required entries in secretary books. -/
def secretaryBooksSelectedContentsPresent (bylawCopies adultMemberNames : Prop) : Prop :=
  bylawCopies ∧ adultMemberNames

/-- G-1.031, s. 107. Prior approval of plan and lawful destination of net assets. -/
def windingUpPlanGate (governmentPreviouslyApproved liabilitiesFirst assetsToCreeVillagesForCommunityBenefit : Prop) : Prop :=
  governmentPreviouslyApproved ∧ liabilitiesFirst ∧ assetsToCreeVillagesForCommunityBenefit

/-- G-1.031, s. 108. Covered legal-entity reference construed as the Cree Nation Government acting through the Board of Compensation. -/
def creeLegalEntityReferenceThroughBoard (agreementReference governmentPartyInstrumentReference : Prop) : Prop :=
  agreementReference ∨ governmentPartyInstrumentReference

/-- G-1.031, s. 110. Alternate representative trigger for classified mayor. -/
def chisasibiAlternateRepresentationRequired (mayorIsInuitVillageMember : Prop) : Prop :=
  mayorIsInuitVillageMember

/-- G-1.031, s. 111. Lists disapplied provisions for covered entities. -/
def coveredIntergovernmentalProvisionsExcluded : List (String × String) :=
  [("M-25.1.1", "24"), ("M-30", "3.12")]

/-- G-1.031, s. 112. Government designation mechanism. -/
def responsibleMinisterDesignationAvailable (governmentDesignatesMinister : Prop) : Prop :=
  governmentDesignatesMinister

end QuebecLaw.CreeNationGovernment.Provisions112To145
