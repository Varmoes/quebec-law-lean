import QuebecLaw.CitiesAndTowns.Provisions876To910

namespace QuebecLaw.MunicipalCode.Provisions1261To1305


/-- Section 948. Council may prescribe guarantees for requested works related to new construction on relevant land. -/
def requestedWorkGuaranteeBylawAllowed
    (councilBylaw worksOrderedAtPersonRequest connectedToNewStructureOnLand : Prop) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions876To910.securityForRequestedMunicipalWorksAvailable councilBylaw worksOrderedAtPersonRequest connectedToNewStructureOnLand

/-- Section 949. Contract awarded by territorial RCM following delegates' instructions, subject to local municipality deeming. -/
def delegatesControlledAwardCompliant
    (workControlledByDelegates followsBoardInstructions awardingRcmTerritoryWhereInitiativeTaken : Prop) : Prop :=
  workControlledByDelegates ∧ followsBoardInstructions ∧ awardingRcmTerritoryWhereInitiativeTaken

/-- Section 950. Interested municipalities bound by works contract. -/
def worksContractBindsMunicipality
    (municipalityInterestedInContractWork : Prop) : Prop :=
  municipalityInterestedInContractWork

/-- Section 951. Contracting municipality may sue for performance. -/
def contractingMunicipalityCanSueForPerformance
    (municipalityPartyToContract seeksPerformance : Prop) : Prop :=
  municipalityPartyToContract ∧ seeksPerformance

/-- Section 952. Interested noncontracting municipality can sue after special 15-day notice. -/
def otherMunicipalityCanSueForPerformance
    (interestedInWork nonContractingMunicipality noticeCallsOnContractingMunicipalityToSue : Prop) (leadDays : Nat) : Prop :=
  interestedInWork ∧ nonContractingMunicipality ∧ noticeCallsOnContractingMunicipalityToSue ∧ 15 ≤ leadDays

/-- Section 953.1. Three fiscal years, phased contents, December deadline and election extension. -/
def localCapitalProgramAdoptionCompliant
    (councilAdopted coversNextThreeFiscalYears dividedIntoAnnualPhases requiredProjectInformationIncluded generalElectionYear adoptedByDecember31 adoptedByJanuary31Following : Prop) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions876To910.capitalProgramAdoptionCompliant councilAdopted coversNextThreeFiscalYears dividedIntoAnnualPhases requiredProjectInformationIncluded generalElectionYear adoptedByDecember31 adoptedByJanuary31Following

/-- Section 954. Local budget adoption window, balance, deadlines, annex and interim appropriations. -/
def localBudgetAdoptionCompliant
    (onOrAfterNovember15 withinDecember31 generalElectionYear withinJanuary31Following validMinisterialExtensionMet : Prop) (revenues expenditures : Nat) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions876To910.municipalBudgetAdoptionCompliant False onOrAfterNovember15 withinDecember31 generalElectionYear withinJanuary31Following validMinisterialExtensionMet revenues expenditures

/-- Section 956. Eight-day notice, draft availability and restricted topics, including question period. -/
def budgetSittingNoticeCompliant
    (clerkTreasurerPublishedNotice draftsAvailableToCouncilAtNotice exclusiveBudgetFinancingOrCapitalProgramBusiness : Prop) (leadDays : Nat) : Prop :=
  clerkTreasurerPublishedNotice ∧ draftsAvailableToCouncilAtNotice ∧ exclusiveBudgetFinancingOrCapitalProgramBusiness ∧ 8 ≤ leadDays

/-- Section 957. Free address distribution or authorized newspaper publication of adopted document or summary. -/
def adoptedBudgetOrCapitalProgramPublicityCompliant
    (distributedFreeToEachCivicAddress councilOrderedNewspaperPublication publishedInTerritoryCirculation : Prop) : Prop :=
  distributedFreeToEachCivicAddress ∨ (councilOrderedNewspaperPublication ∧ publishedInTerritoryCirculation)

/-- Section 957.1. Supplementary budget for anticipated deficit. -/
def supplementaryBudgetMayBeAdopted
    (localMunicipalCouncil anticipatedDeficit : Prop) : Prop :=
  localMunicipalCouncil ∧ anticipatedDeficit

/-- Section 957.2. Applies ordinary budget preparation, adoption and transmission with adaptations. -/
def supplementaryBudgetProceduresCompliant
    (adaptedArticle954 adaptedArticle956 adaptedArticle957 : Prop) : Prop :=
  adaptedArticle954 ∧ adaptedArticle956 ∧ adaptedArticle957

/-- Section 957.3. Supplementary budget subject to all-property tax and timely separate account. -/
def supplementaryBudgetSpecialTaxCompliant
    (taxBylawAdoptedWithBudget chargesAllTaxableImmovables separateIdentifiedAccountSent : Prop) (daysBeforeFiscalYearEnd : Nat) : Prop :=
  taxBylawAdoptedWithBudget ∧ chargesAllTaxableImmovables ∧ separateIdentifiedAccountSent ∧ 30 ≤ daysBeforeFiscalYearEnd

/-- Section 957.4. Deficit carried forward or consolidated by loan by-law if no supplementary budget. -/
def anticipatedDeficitTreatmentCompliant
    (anticipatedDeficit noSupplementaryBudget enteredDeficitInNextFiscalBudget consolidatesByNextYearLoanBylaw : Prop) : Prop :=
  anticipatedDeficit ∧ noSupplementaryBudget → enteredDeficitInNextFiscalBudget ∨ consolidatesByNextYearLoanBylaw

/-- Section 957.5. Appointed director at one-third, approval at half, and deferred budget presentation. -/
def municipalCoownershipDirectorRequired
    (municipalFractionValue totalFractionValue : Nat) : Prop :=
  0 < totalFractionValue ∧ municipalFractionValue ≤ totalFractionValue ∧ totalFractionValue ≤ 3 * municipalFractionValue

/-- Section 958. Three municipal revenue sources. -/
def municipalRevenueSourceRecognized
    (authorizedTaxOrLicence propertyIncome receivedUnderLawBylawOrProcesVerbal : Prop) : Prop :=
  authorizedTaxOrLicence ∨ propertyIncome ∨ receivedUnderLawBylawOrProcesVerbal

/-- Section 959. Unappropriated amounts and surpluses enter general fund. -/
def amountBelongsToGeneralFund
    (notSpeciallyAppropriated surplusAfterCoveredLiabilities : Prop) : Prop :=
  notSpeciallyAppropriated ∨ surplusAfterCoveredLiabilities

/-- Section 960. General-fund spending for authorized municipal purposes. -/
def generalFundUseAllowed
    (purposeWithinMunicipalJurisdiction : Prop) : Prop :=
  purposeWithinMunicipalJurisdiction

/-- Section 960.0.1. By-law and sector reimbursement routes, with term no greater than asset useful life. -/
def sectorCapitalReimbursementBylawCompliant
    (sectorCapitalExpensesFromGeneralFund detailsAmountAndExpenditure specialTaxOnAllTaxableSectorImmovables compensationFromOwnersOrOccupants : Prop) (repaymentTerm usefulLife : Nat) : Prop :=
  sectorCapitalExpensesFromGeneralFund ∧ detailsAmountAndExpenditure ∧ (specialTaxOnAllTaxableSectorImmovables ∨ compensationFromOwnersOrOccupants) ∧ repaymentTerm ≤ usefulLife

/-- Section 960.0.2. Full principal and equal-term comparable market interest at authorization. -/
def sectorCapitalCompensationCompliant
    (principalProvidedFor : Prop) (compensatoryAmount comparableMarketLoanInterest : Nat) : Prop :=
  principalProvidedFor ∧ compensatoryAmount = comparableMarketLoanInterest

/-- Section 960.0.3. Optional exemption for balance of term and qualifying one-instalment principal payment. -/
def sectorChargePrepaymentExemptionAllowed
    (eligibleNonValueTaxOrCompensation bylawAllows conditionsMet qualifyingPrincipalSharePaidInOneInstalment : Prop) : Prop :=
  eligibleNonValueTaxOrCompensation ∧ bylawAllows ∧ conditionsMet ∧ qualifyingPrincipalSharePaidInOneInstalment

/-- Section 960.0.4. Sector-qualified voter approval requirement. -/
def sectorReimbursementVoteCompliant
    (qualifiedVotersOfSectorApproved : Prop) : Prop :=
  qualifiedVotersOfSectorApproved

/-- Section 960.0.5. Regional sector expense recovered by shares and limited repayment term. -/
def regionalCapitalReimbursementBylawCompliant
    (generalFundExpenseBenefitsSubset specifiesAmountAndExpense allocatesAliquotSharesToBenefitingMunicipalities : Prop) (repaymentTerm usefulLife : Nat) : Prop :=
  generalFundExpenseBenefitsSubset ∧ specifiesAmountAndExpense ∧ allocatesAliquotSharesToBenefitingMunicipalities ∧ repaymentTerm ≤ usefulLife

/-- Section 960.0.6. Regional shares recover principal and equal-term equivalent market interest. -/
def regionalCapitalShareCompliant
    (principalProvidedFor : Prop) (compensatoryAmount comparableMarketLoanInterest : Nat) : Prop :=
  sectorCapitalCompensationCompliant principalProvidedFor compensatoryAmount comparableMarketLoanInterest

/-- Section 960.0.7. Ordinary majority plus majority of votes cast by benefiting representatives and more than half their assigned population. -/
def regionalReimbursementDecisionApproved
    (ordinaryA191MajorityMet : Prop) (affirmativeVotes benefitingVotesCast affirmativePopulation allBenefitingPopulation : Nat) : Prop :=
  ordinaryA191MajorityMet ∧ affirmativeVotes ≤ benefitingVotesCast ∧ benefitingVotesCast < 2 * affirmativeVotes ∧ affirmativePopulation ≤ allBenefitingPopulation ∧ allBenefitingPopulation < 2 * affirmativePopulation

/-- Section 960.1. Required budget monitoring by-law ensures funds before authorization. -/
def budgetMonitoringBylawCompliant
    (monitoringBylawAdopted providesForFundsAvailabilityBeforeExpenseDecision : Prop) : Prop :=
  monitoringBylawAdopted ∧ providesForFundsAvailabilityBeforeExpenseDecision

/-- Section 961. Funding availability prerequisite for council expenditure authorization. -/
def councilExpenditureAuthorizationEffective
    (councilBylawOrResolution authorizesExpenditure fundsAvailableForPurposeUnderMonitoringBylaw : Prop) : Prop :=
  councilBylawOrResolution ∧ authorizesExpenditure ∧ fundsAvailableForPurposeUnderMonitoringBylaw

/-- Section 961.1. Delegated spending and contract authority, reserved council request and delayed report rules. -/
def delegatedExpenditureAuthorizationEffective
    (authorizedOfficerOrEmployee qualifyingDelegationBylaw providesAreaCeilingAndConditions inScope adaptedAwardRulesMet fundsAvailableUnderMonitoringBylaw : Prop) : Prop :=
  authorizedOfficerOrEmployee ∧ qualifyingDelegationBylaw ∧ providesAreaCeilingAndConditions ∧ inScope ∧ adaptedAwardRulesMet ∧ fundsAvailableUnderMonitoringBylaw

/-- Section 962. Exclusive municipal receipts by clerk-treasurer or authorized persons. -/
def municipalReceiptAuthorized
    (clerkTreasurer designatedByClerkTreasurer otherSpeciallyAuthorizedOfficer : Prop) : Prop :=
  clerkTreasurer ∨ designatedByClerkTreasurer ∨ otherSpeciallyAuthorizedOfficer

/-- Section 962.1. By-law administrative charge claim from drawer of dishonoured payment. -/
def dishonouredPaymentChargeClaimable
    (municipalityReceivedPaymentOrder draweeRefused claimedFromDrawer amountFixedByBylaw : Prop) : Prop :=
  municipalityReceivedPaymentOrder ∧ draweeRefused ∧ claimedFromDrawer ∧ amountFixedByBylaw

/-- Section 963. Ordinary investment classes and sinking fund rule. -/
def municipalInvestmentRouteAuthorized
    (charteredBankInterestDeposit canadaOrQuebecPublicFunds firstHypothec sinkingFund annualUseOrFinanceMinisterAdministrationUnderD7 : Prop) : Prop :=
  (charteredBankInterestDeposit ∨ canadaOrQuebecPublicFunds ∨ firstHypothec) ∧ (sinkingFund → annualUseOrFinanceMinisterAdministrationUnderD7)

/-- Section 964. Up to 10 percent for losses, costs and bad debts by authorized officer. -/
def taxLossAllowanceAuthorized
    (localCouncilResolution authorizedOfficer appliesToTaxablePropertyTaxes : Prop) (rateBasisPoints : Nat) : Prop :=
  localCouncilResolution ∧ authorizedOfficer ∧ appliesToTaxablePropertyTaxes ∧ rateBasisPoints ≤ 1000

/-- Section 965. Calendar fiscal year and council dates subject to municipal taxation rules. -/
def annualMunicipalDuesTimingCompliant
    (councilFixedDates compliesWithMunicipalTaxationActPaymentRefundRules : Prop) : Prop :=
  councilFixedDates ∧ compliesWithMunicipalTaxationActPaymentRefundRules

/-- Section 966. External auditor qualifications, term and two-auditor threshold, with continued service and limited protections. -/
def externalAuditorAppointmentCompliant
    (councilAppointed quebecCpaMember secondAuditor dutiesDividedAsRequired : Prop) (termFiscalYears population : Nat) : Prop :=
  councilAppointed ∧ quebecCpaMember ∧ termFiscalYears ≤ 5 ∧ (secondAuditor → 10000 ≤ population ∧ dutiesDividedAsRequired)

/-- Section 966.1. Council must fill vacancy as soon as possible. -/
def externalAuditorVacancyMustBeFilled
    (officeVacantBeforeTermEnds : Prop) : Prop :=
  officeVacantBeforeTermEnds

/-- Section 966.2. Related statements included except separately audited bodies, and separate accounting and tax-rate mandates. -/
def externalAuditCoversRelatedStatements
    (relatedLegalPersonUnder966TwoOne separateCpaExternalAuditAlreadyRequired : Prop) : Prop :=
  relatedLegalPersonUnder966TwoOne ∧ ¬ separateCpaExternalAuditAlreadyRequired

/-- Section 966.2.1. Mandatory qualified value-for-money audits, overlap precedence, biennial completion and Council report. -/
def valueForMoneyAuditApplies
    (population : Nat) (municipalityItself relatedLegalPerson qualifyingMunicipalBody designatedToThisAuditor : Prop) : Prop :=
  10000 ≤ population ∧ (municipalityItself ∨ relatedLegalPerson ∨ qualifyingMunicipalBody) ∧ designatedToThisAuditor

/-- Section 966.2.2. Transfers mandate to Commission with advance effective fiscal year rules and non-repeal. -/
def commissionAuditTransferAllowed
    (coveredMunicipality bylaw authenticatedCopySentWithoutDelay : Prop) : Prop :=
  coveredMunicipality ∧ bylaw ∧ authenticatedCopySentWithoutDelay

/-- Article 954. Prescribed document is permanently attached and promptly transmitted. -/
def certifiedBudgetDocumentTransmissionCompliant (requiredDocument prescribedFormAndCertification
    permanentlyAttached transmittedToMinister : Prop) (daysAfterAdoption : Nat) : Prop :=
  requiredDocument → prescribedFormAndCertification ∧ permanentlyAttached ∧
    transmittedToMinister ∧ daysAfterAdoption ≤ 60

/-- Article 954. One twelfth of prior appropriations at each month start until adoption. -/
def localInterimAppropriationDeemedAdopted (startOfMonth budgetStillUnadopted : Prop)
    (priorAppropriation monthlyAppropriation : Nat) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions876To910.interimBudgetAppropriationDeemedAdopted
    startOfMonth budgetStillUnadopted priorAppropriation monthlyAppropriation

/-- Article 957.5. A municipal owner of at least half the value approves the budget. -/
def municipalCoownershipBudgetApprovalRequired (municipalFractionValue totalFractionValue :
    Nat) : Prop :=
  0 < totalFractionValue ∧ municipalFractionValue ≤ totalFractionValue ∧
    totalFractionValue ≤ 2 * municipalFractionValue

/-- Article 961.1. The statutory alternative-award authorization request is reserved to Council. -/
def alternativeAwardRequestCompliant (requiresMinisterAuthorization councilApplied : Prop) :
    Prop :=
  requiresMinisterAuthorization → councilApplied

def delegatedSpendingReportCompliant (spendingAuthorized reportedAtNextRegularSittingAfter25Days :
    Prop) : Prop :=
  spendingAuthorized → reportedAtNextRegularSittingAfter25Days

/-- Article 966. External auditor holds over after expiry until replacement or reappointment. -/
def externalAuditorContinues (termExpired replacedOrReappointed : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrReappointed

/-- Article 966. Official value-for-money review bar retains the jurisdiction exception. -/
def valueForMoneyJudicialReviewBar (coveredAuditorEmployeeOrContractProfessional
    actingOfficiallyInValueForMoneyAudit jurisdictionQuestion : Prop) : Prop :=
  coveredAuditorEmployeeOrContractProfessional ∧ actingOfficiallyInValueForMoneyAudit ∧
    ¬ jurisdictionQuestion

inductive OverlappingAuditAssignee where
  | chiefAuditor | commission | externalAuditor
  deriving DecidableEq

/-- Article 966.2.1. Chief and external classes choose the municipality of largest population. -/
def overlappingAuditAssignee (chiefAuditorInvolved commissionInvolved : Bool) :
    OverlappingAuditAssignee :=
  if chiefAuditorInvolved then .chiefAuditor
  else if commissionInvolved then .commission
  else .externalAuditor

def valueForMoneyReportingCompliant (completedOnceEveryTwoYears reportSubmittedToCouncil :
    Prop) : Prop :=
  completedOnceEveryTwoYears ∧ reportSubmittedToCouncil

/-- Article 966.2.2. At or after 1 September, the mandate shifts in the second following year. -/
def commissionAuditTransferFirstFiscalYear (commencementFiscalYear : Nat)
    (beforeSeptemberFirst : Bool) : Nat :=
  commencementFiscalYear + if beforeSeptemberFirst then 1 else 2

end QuebecLaw.MunicipalCode.Provisions1261To1305
