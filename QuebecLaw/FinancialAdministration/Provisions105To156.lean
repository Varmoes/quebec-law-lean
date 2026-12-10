namespace QuebecLaw.FinancialAdministration.Provisions105To156

/-- A-6.001 s. 78. Transaction authority within an established borrowing plan. -/
def borrowingPlanTransactionNeedsNoFurtherApproval (borrowingPower validBorrowingPlan
    transactionWithinPlan legalAuthorizationsObtained applicableGovernmentTermsMet : Prop) : Prop :=
  borrowingPower ∧ validBorrowingPlan ∧ transactionWithinPlan ∧ legalAuthorizationsObtained ∧
    applicableGovernmentTermsMet

/-- A-6.001 s. 79. Finance Minister authorization exceptions within section 79. -/
def exchangeNeedsIndividualMinisterAuthorization (mustBeAuthorizedOrApprovedByGovernment
    exemptionByRegulation : Prop) : Prop :=
  ¬ mustBeAuthorizedOrApprovedByGovernment ∧ ¬ exemptionByRegulation

/-- A-6.001 s. 80. Selected transaction prerequisites. -/
def coveredFinancialInstrumentTransactionPermitted (borrowingPower advisableForFinancialManagement
    coveredByGovernmentDetermination otherRequiredApprovalsObtained financeMinisterGateMet : Prop) :
    Prop :=
  borrowingPower ∧ advisableForFinancialManagement ∧ coveredByGovernmentDetermination ∧
    otherRequiredApprovalsObtained ∧ financeMinisterGateMet

/-- A-6.001 s. 81. Exemption from approvals in first paragraphs of sections 79 and 80. -/
def programTransactionExemptFromIndividualApprovals (withinProgramOfBody approvedByGovernment
    prescribesPrincipalCharacteristics limitsFinancialCommitments : Prop) : Prop :=
  withinProgramOfBody ∧ approvedByGovernment ∧ prescribesPrincipalCharacteristics ∧
    limitsFinancialCommitments

/-- A-6.001 s. 82. Conditional or unconditional government exemption. -/
def governmentFinancialTransactionApprovalExemptionApplies (transactionAndBodyCovered exemptionIssued
    applicableConditionsMet : Prop) : Prop :=
  transactionAndBodyCovered ∧ exemptionIssued ∧ applicableConditionsMet

/-- A-6.001 s. 83. Ordinary delegation to two or more officers. -/
def bodyFinancialTransactionDelegationPermitted (numberOfAuthorizedOfficers : Nat)
    (withinQualifyingPlanOrProgram coveredFunction authorizedByBody : Prop) : Prop :=
  2 ≤ numberOfAuthorizedOfficers ∧ withinQualifyingPlanOrProgram ∧ coveredFunction ∧ authorizedByBody

/-- A-6.001 s. 83.1. Fee definition and exclusion of consideration paid by Government, ministers,
    covered bodies or institutions. -/
def publicServiceFeeDefinitionMet (monetaryConsideration setByEligibleAuthority qualifyingPublicService
    paidByGovernmentMinisterBodyOrInstitution : Prop) : Prop :=
  monetaryConsideration ∧ setByEligibleAuthority ∧ qualifyingPublicService ∧ ¬ paidByGovernmentMinisterBodyOrInstitution

/-- A-6.001 s. 83.2. Deeming rule for authorization or approval. -/
def approvingAuthorityDeemedFeeSetter (feeSubjectToAuthorizationOrApproval
    authorityIsBodyMinisterOrGovernment : Prop) : Prop :=
  feeSubjectToAuthorizationOrApproval ∧ authorityIsBodyMinisterOrGovernment

/-- A-6.001 s. 83.3. January 1 baseline date. -/
def publicFeeBaselineAdjustmentDate (month day : Nat) : Prop :=
  month = 1 ∧ day = 1

/-- A-6.001 s. 83.4. Prior-year rule and January 1 exception. -/
def recentFeeExcludedFromIndexation (setPreviousYear setOnJanuary1OfPreviousYear otherAdjustmentMeasure
    increasedOtherwisePreviousYear : Prop) : Prop :=
  increasedOtherwisePreviousYear ∨ (setPreviousYear ∧ (¬ setOnJanuary1OfPreviousYear ∨
    otherAdjustmentMeasure))

/-- A-6.001 s. 83.5. Zero lower bound. -/
def feeAdjustmentRateMeetsFloor (rateBasisPoints : Int) : Prop :=
  0 ≤ rateBasisPoints

/-- A-6.001 s. 83.6. Publication in Gazette if original fee was published there. -/
def publicFeeAdjustmentGazettePublicationRequired (adjustedUnder83Point3Or4 originallyPublishedInGazette
    : Prop) : Prop :=
  adjustedUnder83Point3Or4 ∧ originallyPublishedInGazette

/-- A-6.001 s. 83.7. Responsibility for cost estimate and publication. -/
def ministerHasGovernmentFeeEstimateAndPublicationDuty (feeSetByGovernment
    ministerResponsibleForDeliveringBody : Prop) : Prop :=
  feeSetByGovernment ∧ ministerResponsibleForDeliveringBody

/-- A-6.001 s. 83.8. Residual power. -/
def publicServiceFeeCanBeSetUnderAct (fundsCoveredPublicService otherwiseAuthorizedByLaw : Prop) : Prop
    :=
  fundsCoveredPublicService ∧ ¬ otherwiseAuthorizedByLaw

/-- A-6.001 s. 83.9. Combined amendment power and required tariff particulars. -/
def governmentMultiRegulationFeeAmendmentComplies (regulationsAmended : Nat)
    (governmentMadeEachRegulation coveredPublicServices eachServiceAndNewFeeSpecified : Prop) : Prop :=
  2 ≤ regulationsAmended ∧ governmentMadeEachRegulation ∧ coveredPublicServices ∧
    eachServiceAndNewFeeSpecified

/-- A-6.001 s. 83.10. Fee-setting and cost-change information authority. -/
def publicFeeInformationRequestPermitted (neededToSetFeeOrEstimateCostChange authorizedFeeSetter
    requestingResponsibleMinister feeSetByGovernment deliveredByRequestedBody : Prop) : Prop :=
  neededToSetFeeOrEstimateCostChange ∧ deliveredByRequestedBody ∧ (authorizedFeeSetter ∨
    (requestingResponsibleMinister ∧ feeSetByGovernment))

/-- A-6.001 s. 83.11. Exclusions from chapter. -/
def publicFeeChapterExclusion (setDirectlyByAct setByContract setByRegieDeLenergie : Prop) : Prop :=
  setDirectlyByAct ∨ setByContract ∨ setByRegieDeLenergie

/-- A-6.001 s. 84. April 1 to March 31 inclusive following year. -/
def governmentFiscalYearDates (startYear endYear : Nat) (startMonth startDay endMonth endDay : Nat) :
    Prop :=
  endYear = startYear + 1 ∧ startMonth = 4 ∧ startDay = 1 ∧ endMonth = 3 ∧ endDay = 31

/-- A-6.001 s. 85. Annual preparation responsibility and required form. -/
def publicAccountsAnnualPreparationComplies (eachFiscalYear preparedByComptrollerOnMinistersBehalf
    ministerForm : Prop) : Prop :=
  eachFiscalYear ∧ preparedByComptrollerOnMinistersBehalf ∧ ministerForm

/-- A-6.001 s. 86. Consolidated statements and Generations Fund statements. -/
def publicAccountsCoreStatementsIncluded (consolidatedStatements
    generationsFundFinancialPositionAndChanges generationsFundEarnings : Prop) : Prop :=
  consolidatedStatements ∧ generationsFundFinancialPositionAndChanges ∧ generationsFundEarnings

/-- A-6.001 s. 87. Special distributed-accounts route. -/
def publicAccountsResumptionTablingTimely (daysAfterResumption : Nat)
    (distributedBeforeTablingWhileAssemblyNotSitting : Prop) : Prop :=
  distributedBeforeTablingWhileAssemblyNotSitting ∧ daysAfterResumption ≤ 15

/-- A-6.001 s. 88. Preparation and Minister-determined requirements. -/
def otherGovernmentFinancialReportsPreparedCompliantly (preparedByMinister prescribedForm
    prescribedContent prescribedInterval : Prop) : Prop :=
  preparedByMinister ∧ prescribedForm ∧ prescribedContent ∧ prescribedInterval

/-- A-6.001 s. 89. Two reporting routes. -/
def financialInformationForwardingDutyApplies (responsibleMinisterOfCoveredEntity
    qualifyingChiefExecutive forTrustPropertyAdministeredByExecutive informationNeededForReports : Prop)
    : Prop :=
  informationNeededForReports ∧ (responsibleMinisterOfCoveredEntity ∨ (qualifyingChiefExecutive ∧
    forTrustPropertyAdministeredByExecutive))

/-- A-6.001 s. 90. Immediate forwarding trigger. -/
def budgetAmendmentImmediateForwardingRequired (coveredEntity budgetAmendmentDuringFiscalYear
    potentialFinancialForecastImpact : Prop) : Prop :=
  coveredEntity ∧ budgetAmendmentDuringFiscalYear ∧ potentialFinancialForecastImpact

/-- A-6.001 s. 91. Payment to Consolidated Revenue Fund. -/
def surplusOrDividendPaymentRequired (nonBudgetFundedBodyAccumulatedSurplus
    statutoryGovernmentDeterminedEnterpriseDividend governmentSetDateAndExtentOnRecommendation : Prop) :
    Prop :=
  (nonBudgetFundedBodyAccumulatedSurplus ∨ statutoryGovernmentDeterminedEnterpriseDividend) ∧
    governmentSetDateAndExtentOnRecommendation

/-- A-6.001 s. 92. Third-day deadline and reporting minister. -/
def specialWarrantStatementTablingTimely (daysAfterResumption : Nat) (tabledInAssembly
    byMinisterWhoReportedUrgency : Prop) : Prop :=
  daysAfterResumption ≤ 3 ∧ tabledInAssembly ∧ byMinisterWhoReportedUrgency

/-- A-6.001 s. 83. Single authorized staff member route. -/
def bodyShortTermOrCreditLineLoanDelegationPermitted (shortTermLoan lineOfCreditLoan
    staffMemberAuthorizedToActAlone : Prop) : Prop :=
  (shortTermLoan ∨ lineOfCreditLoan) ∧ staffMemberAuthorizedToActAlone

/-- A-6.001 s. 87. Ordinary December 31 deadline. Input date uses YYYYMMDD form. -/
def publicAccountsOrdinaryTablingTimely (calendarYearOfClose tablingDate : Nat)
    (ministerTablesInAssembly : Prop) : Prop :=
  ministerTablesInAssembly ∧
    calendarYearOfClose * 10000 + 331 < tablingDate ∧
    tablingDate ≤ calendarYearOfClose * 10000 + 1231

end QuebecLaw.FinancialAdministration.Provisions105To156
