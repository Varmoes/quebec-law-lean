namespace QuebecLaw.MunicipalTransitAuthorities.Provisions077To114

def historicalTwoThirdsApproval (approvals municipalities : Nat) : Prop :=
  0 < municipalities ∧ approvals ≤ municipalities ∧ 2 * municipalities ≤ 3 * approvals

/-- S-30.1 s. 66. School bussing contract authority and incorporation of listed education laws.. -/
def schoolBussingContractAuthorized
    (applicableHistoricalVersion : Prop) (withinScopeOfListedEducationStatutes : Prop) : Prop :=
  applicableHistoricalVersion ∧ (withinScopeOfListedEducationStatutes)

/-- S-30.1 s. 67. Public service contracts with external municipalities or intermunicipal boards.. -/
def externalPublicTransitContractAuthorized
    (applicableHistoricalVersion : Prop) (externalMunicipality intermunicipalBoard
      publicTransportServicesForCounterparty : Prop) : Prop :=
  applicableHistoricalVersion ∧ ((externalMunicipality ∨ intermunicipalBoard) ∧
    publicTransportServicesForCounterparty)

/-- S-30.1 s. 68. Invitation to make representations and separate sixty-day and service-objection rules.. -/
def busPermitRepresentationRequirement
    (applicableHistoricalVersion : Prop) (proposedPermitAuthorizesServiceInWholeOrPartOfTerritory :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (proposedPermitAuthorizesServiceInWholeOrPartOfTerritory)

/-- S-30.1 s. 69. Tender duty. -/
def firstYearPublicTenderRequired
    (applicableHistoricalVersion : Prop) (permissionUnderSection49Para2 grantedDuringFirstYear :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (permissionUnderSection49Para2 ∧ grantedDuringFirstYear)

/-- S-30.1 s. 70. Regulatory tender procedure.. -/
def transportTenderProcedureComplies
    (applicableHistoricalVersion : Prop) (followsGovernmentRegulation : Prop) : Prop :=
  applicableHistoricalVersion ∧ (followsGovernmentRegulation)

/-- S-30.1 s. 71. Discretion to reject all and duty to select lowest if accepting one.. -/
def tenderSelectionComplies
    (applicableHistoricalVersion : Prop) (retainsTender selectedLowestTender : Prop) : Prop :=
  applicableHistoricalVersion ∧ (retainsTender → selectedLowestTender)

/-- S-30.1 s. 72. Decision and notice periods.. -/
def tenderSelectionNoticesTimely
    (applicableHistoricalVersion : Prop) (daysFromOpeningToDecision daysFromDecisionToNotice : Nat)
      (allTenderersNotified : Prop) : Prop :=
  applicableHistoricalVersion ∧ (daysFromOpeningToDecision ≤ 21 ∧ daysFromDecisionToNotice ≤ 10 ∧
    allTenderersNotified)

/-- S-30.1 s. 73. Three-year term and approval, also applicable on renewal.. -/
def tenderContractTermComplies
    (applicableHistoricalVersion : Prop) (termYears : Nat) (ministerApproved : Prop) : Prop :=
  applicableHistoricalVersion ∧ (termYears = 3 ∧ ministerApproved)

/-- S-30.1 s. 74. Annual regulated security.. -/
def transportContractorSecurityComplies
    (applicableHistoricalVersion : Prop) (annualDepositOrPerformanceBond
      conformsToRegulatedAmountAndForm : Prop) : Prop :=
  applicableHistoricalVersion ∧ (annualDepositOrPerformanceBond ∧ conformsToRegulatedAmountAndForm)

/-- S-30.1 s. 75. Sections 52 and 53 apply with adaptations.. -/
def transportContractorCrossReferencesApply
    (applicableHistoricalVersion : Prop) (contractorUnder74 : Prop) : Prop :=
  applicableHistoricalVersion ∧ (contractorUnder74)

/-- S-30.1 s. 76. Permission to end or decline renewal and operate directly.. -/
def takeBackOfContractedTransitOperationAuthorized
    (applicableHistoricalVersion : Prop) (ministerPermitted terminationOrNonRenewal
      followedByOwnOperation : Prop) : Prop :=
  applicableHistoricalVersion ∧ (ministerPermitted ∧ terminationOrNonRenewal ∧ followedByOwnOperation)

/-- S-30.1 s. 77. Sole authority responsibility remains. -/
def contractingDoesNotShiftTransitManagementResponsibility
    (applicableHistoricalVersion : Prop) (operationContractMade : Prop) : Prop :=
  applicableHistoricalVersion ∧ (operationContractMade)

/-- S-30.1 s. 77.1. Chapter prevails despite other general or special legislation.. -/
def transportTenderChapterPrevails
    (applicableHistoricalVersion : Prop) (conflictingGeneralLawOrSpecialAct : Prop) : Prop :=
  applicableHistoricalVersion ∧ (conflictingGeneralLawOrSpecialAct)

/-- S-30.1 s. 78. Bureau required regardless of operation by authority or contractor.. -/
def transitComplaintsBureauDutyComplies
    (applicableHistoricalVersion : Prop) (establishedWithinJurisdiction : Prop) : Prop :=
  applicableHistoricalVersion ∧ (establishedWithinJurisdiction)

/-- S-30.1 s. 79. Written complaint and secretary transmission.. -/
def transitComplaintRoutingComplies
    (applicableHistoricalVersion : Prop) (userComplaintAboutTransitService
      writtenToAuthoritySecretary secretarySentToBureau : Prop) : Prop :=
  applicableHistoricalVersion ∧ (userComplaintAboutTransitService ∧ writtenToAuthoritySecretary ∧
    secretarySentToBureau)

/-- S-30.1 s. 80. Examination and hearing. -/
def transitComplaintBureauProcessComplies
    (applicableHistoricalVersion : Prop) (examinedComplaint heardComplainant
      heardIdentifiedInformants : Prop) : Prop :=
  applicableHistoricalVersion ∧ (examinedComplaint ∧ heardComplainant ∧ heardIdentifiedInformants)

/-- S-30.1 s. 81. Three to seven members plus secretary. -/
def transitComplaintsBureauCompositionComplies
    (applicableHistoricalVersion : Prop) (members : Nat) (secretaryAppointed
      appointmentsByGovernmentRegulation : Prop) : Prop :=
  applicableHistoricalVersion ∧ (3 ≤ members ∧ members ≤ 7 ∧ secretaryAppointed ∧
    appointmentsByGovernmentRegulation)

/-- S-30.1 s. 82. Calendar fiscal year.. -/
def transitAuthorityFiscalYearComplies
    (applicableHistoricalVersion : Prop) (startsJanuary1 endsDecember31 : Prop) : Prop :=
  applicableHistoricalVersion ∧ (startsJanuary1 ∧ endsDecember31)

/-- S-30.1 s. 83. Use of receipts for listed obligations and system purposes.. -/
def transitAuthorityReceiptUseComplies
    (applicableHistoricalVersion : Prop) (forObligationsOrTransitOperationMaintenanceImprovement :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (forObligationsOrTransitOperationMaintenanceImprovement)

/-- S-30.1 s. 83.1. Permissible mutual-fund shares. -/
def transitAuthorityMutualFundInvestmentPermitted
    (applicableHistoricalVersion : Prop) (fundUnderCitiesAndTownsAct99Para3 : Prop) : Prop :=
  applicableHistoricalVersion ∧ (fundUnderCitiesAndTownsAct99Para3)

/-- S-30.1 s. 84. Municipal deficit charge, including loan interest and amortization.. -/
def municipalTransitDeficitChargedToMunicipality
    (applicableHistoricalVersion : Prop) (territoryUnderAuthority municipalTransitOperatingDeficit :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (territoryUnderAuthority ∧ municipalTransitOperatingDeficit)

/-- S-30.1 s. 85. Single or combined criteria for intermunicipal deficit. -/
def intermunicipalDeficitApportionmentBasisEligible
    (applicableHistoricalVersion : Prop) (kilometres operatingHours population fiscalPotential
      anotherDeterminedCriterion : Prop) : Prop :=
  applicableHistoricalVersion ∧ (kilometres ∨ operatingHours ∨ population ∨ fiscalPotential ∨
    anotherDeterminedCriterion)

/-- S-30.1 s. 85.1. Two-thirds approval, section 85 basis and by-law. -/
def deficitApportionmentBylawApprovalComplies
    (applicableHistoricalVersion : Prop) (approvals municipalities : Nat) (bylawWithSection85Basis :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (historicalTwoThirdsApproval approvals municipalities ∧
    bylawWithSection85Basis)

/-- S-30.1 s. 86. Surplus and deficit treatment for the following budget. -/
def priorTransitBudgetResultCarryForwardComplies
    (applicableHistoricalVersion : Prop) (surplusToFollowingBudgetRevenue
      deficitToFollowingBudgetExpense : Prop) : Prop :=
  applicableHistoricalVersion ∧ (surplusToFollowingBudgetRevenue ∧ deficitToFollowingBudgetExpense)

/-- S-30.1 s. 87. 1.5% reserve cap and separate municipal approval threshold. -/
def transitAnnualBudgetReserveWithinCap
    (applicableHistoricalVersion : Prop) (reserve expenses : Nat) : Prop :=
  applicableHistoricalVersion ∧ (200 * reserve ≤ 3 * expenses)

/-- S-30.1 s. 88. Appointment on request after delayed budget. -/
def transitBudgetConciliationOfficerRequired
    (applicableHistoricalVersion : Prop) (notInForceJanuary1 qualifyingApplicationReceived : Prop) :
      Prop :=
  applicableHistoricalVersion ∧ (notInForceJanuary1 ∧ qualifyingApplicationReceived)

/-- S-30.1 s. 89. Supplementary budget copy obligation. -/
def supplementaryTransitBudgetCopyDuty
    (applicableHistoricalVersion : Prop) (supplementaryBudgetPrepared
      sentToEveryMunicipalityUnderJurisdiction : Prop) : Prop :=
  applicableHistoricalVersion ∧ (supplementaryBudgetPrepared → sentToEveryMunicipalityUnderJurisdiction)

/-- S-30.1 s. 90. Availability during following year regardless of start date.. -/
def specifiedWorkAppropriationCarriedForward
    (applicableHistoricalVersion : Prop) (fundsAppropriatedForSpecifiedWork usedForSameWorkNextYear
      : Prop) : Prop :=
  applicableHistoricalVersion ∧ (fundsAppropriatedForSpecifiedWork ∧ usedForSameWorkNextYear)

/-- S-30.1 s. 91. Ministerial authorization for fund transfer.. -/
def transitFundsTransferAuthorized
    (applicableHistoricalVersion : Prop) (ministerAuthorized : Prop) : Prop :=
  applicableHistoricalVersion ∧ (ministerAuthorized)

/-- S-30.1 s. 92. Ordinary payment date. -/
def municipalTransitPaymentTimely
    (applicableHistoricalVersion : Prop) (paidMunicipalAuthorityBeforeApril1 : Prop) : Prop :=
  applicableHistoricalVersion ∧ (paidMunicipalAuthorityBeforeApril1)

/-- S-30.1 s. 93. Triennial coverage and municipal threshold. -/
def transitCapitalProgramApproved
    (applicableHistoricalVersion : Prop) (approvals municipalities : Nat)
      (programCoversNextThreeFiscalYears : Prop) : Prop :=
  applicableHistoricalVersion ∧ (historicalTwoThirdsApproval approvals municipalities ∧
    programCoversNextThreeFiscalYears)

/-- S-30.1 s. 93.1. Amendment subject to adapted section 93.. -/
def capitalProgramAmendmentAppliesSection93
    (applicableHistoricalVersion : Prop) (capitalProgramAmended : Prop) : Prop :=
  applicableHistoricalVersion ∧ (capitalProgramAmended)

/-- S-30.1 s. 94. Fifty-year ceiling and approval routes. -/
def transitSecuritiesLoanComplies
    (applicableHistoricalVersion : Prop) (termYears approvals municipalities : Nat) (loanBylaw
      approvedByMinister municipalApprovalsByBylaw : Prop) : Prop :=
  applicableHistoricalVersion ∧ (termYears ≤ 50 ∧ historicalTwoThirdsApproval approvals
    municipalities ∧ loanBylaw ∧ approvedByMinister ∧ municipalApprovalsByBylaw)

/-- S-30.1 s. 95. Prior approval for loan-by-law expenses above 90% of approved securities. -/
def transitTemporaryLoanMinisterialApprovalRequired
    (applicableHistoricalVersion : Prop) (amount authorizedSecurities : Nat)
      (paymentOfLoanBylawExpenses : Prop) : Prop :=
  applicableHistoricalVersion ∧ (paymentOfLoanBylawExpenses ∧ 10 * amount > 9 * authorizedSecurities)

/-- S-30.1 s. 96. Authority over enumerated securities terms and administration.. -/
def transitSecuritiesTermsWithinAuthority
    (applicableHistoricalVersion : Prop) (concernsRatesMaturityTermsRegisterIssueOrSale : Prop) :
      Prop :=
  applicableHistoricalVersion ∧ (concernsRatesMaturityTermsRegisterIssueOrSale)

/-- S-30.1 s. 97. D-7 sections 7 and 8 and Divisions V to X and XII apply.. -/
def municipalDebtStatuteAppliesToTransitAuthority
    (applicableHistoricalVersion : Prop) (coveredTransitAuthority : Prop) : Prop :=
  applicableHistoricalVersion ∧ (coveredTransitAuthority)

/-- S-30.1 s. 68. The Commission may proceed after no response to the invitation. -/
def representationWaitPeriodExpired
    (applicableHistoricalVersion : Prop) (daysSinceInvitation : Nat)
    (noIntentionToMakeRepresentationsCommunicated : Prop) : Prop :=
  applicableHistoricalVersion ∧ 60 ≤ daysSinceInvitation ∧
    noIntentionToMakeRepresentationsCommunicated

/-- S-30.1 s. 68. Reject the part of a request concerning objected-to urban service. -/
def proposedUrbanServicePartMustBeRejected
    (applicableHistoricalVersion authorityObjected serviceWithinAuthorityTerritory
      urbanTransportService : Prop) : Prop :=
  applicableHistoricalVersion ∧ authorityObjected ∧ serviceWithinAuthorityTerritory ∧
    urbanTransportService

/-- S-30.1 s. 87. Municipal approval is measured by number of municipalities. -/
def transitAnnualBudgetApproval
    (applicableHistoricalVersion : Prop) (approvals municipalities : Nat) : Prop :=
  applicableHistoricalVersion ∧ historicalTwoThirdsApproval approvals municipalities

end QuebecLaw.MunicipalTransitAuthorities.Provisions077To114
