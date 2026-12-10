namespace QuebecLaw.HistoricalRegionsMinistry.Provisions001To038

/-- Verify the former provision’s applicability and any saving for the case. -/
structure HistoricalContext where
  sectionApplies : String → Prop

inductive ReportTablingTrigger
  | fiscalYearEnd (elapsedMonths : Nat)
  | assemblyResumption (elapsedDays : Nat)

def reportTriggerTimely : ReportTablingTrigger → Prop
  | .fiscalYearEnd months => months ≤ 6
  | .assemblyResumption days => days ≤ 30

inductive FundCreditSource
  | parliamentaryAppropriations
  | consolidatedRevenueFundAdvance
  | statutoryFinancingFundLoan
  | giftLegacyOrOtherContribution

inductive FinancialAdministrationReference
  | section (number : Nat)
  | chapter (number : Nat)

def referenceListed : FinancialAdministrationReference → Prop
  | .section n => n = 20 ∨ n = 21 ∨ (26 ≤ n ∧ n ≤ 28) ∨ n = 89 ∨ n = 90
  | .chapter n => n = 4 ∨ n = 6


/-- Section 1. Local and regional development mission and community partnership. -/
def ministerRegionsMissionMet (c : HistoricalContext)
    (supportsLocalAndRegionalEconomicSocialAndCulturalDevelopment
    encouragesCommunityResponsibilityInPartnership : Prop) : Prop :=
  c.sectionApplies "1" ∧ supportsLocalAndRegionalEconomicSocialAndCulturalDevelopment ∧
    encouragesCommunityResponsibilityInPartnership

/-- Section 2. Policy formulation, implementation oversight and collaboration agreements. -/
def regionalPolicyDutiesMet (c : HistoricalContext) (orientationsAndPoliciesFormulatedAndProposed
    implementationOverseen collaborationAgreementsMade : Prop) : Prop :=
  c.sectionApplies "2" ∧ orientationsAndPoliciesFormulatedAndProposed ∧ implementationOverseen ∧
    collaborationAgreementsMade

/-- Section 3. Financial and technical support in qualifying development scope. -/
def ministerDevelopmentSupportWithinScope (c : HistoricalContext) (localOrRegionalDevelopment
    governmentOrientationsAndPoliciesObserved ministerialConditionsMet : Prop) : Prop :=
  c.sectionApplies "3" ∧ localOrRegionalDevelopment ∧ governmentOrientationsAndPoliciesObserved ∧
    ministerialConditionsMet

/-- Section 4. Government advice, participation, coordination and information duties. -/
def regionalAdviceAndCoordinationDutiesMet (c : HistoricalContext)
    (advisesGovernmentAndPublicBodies coordinationOfGovernmentActionAndParticipation
    necessaryInformationObtained : Prop) : Prop :=
  c.sectionApplies "4" ∧ advisesGovernmentAndPublicBodies ∧
    coordinationOfGovernmentActionAndParticipation ∧ necessaryInformationObtained

/-- Section 5. Minister assumes assigned additional responsibilities. -/
def ministerAssignedResponsibilityApplies (c : HistoricalContext)
    (governmentAssignedResponsibility : Prop) : Prop :=
  c.sectionApplies "5" ∧ governmentAssignedResponsibility

/-- Section 6. Domestic and lawful external agreements within ministerial responsibilities. -/
def ministerMayEnterRegionsAgreement (c : HistoricalContext) (matterWithinMinisterialAuthority
    qualifyingCounterparty applicableLawForExternalAgreementMet : Prop) : Prop :=
  c.sectionApplies "6" ∧ matterWithinMinisterialAuthority ∧ qualifyingCounterparty ∧
    applicableLawForExternalAgreementMet

/-- Section 7. Annual tabling within six months or 30 days after resumption, plus triennial reports. -/
def ministerAnnualActivityReportTimely (c : HistoricalContext) (includesLocalAndRegionalReports
    tabledBeforeAssembly : Prop) (annualTrigger : ReportTablingTrigger) : Prop :=
  c.sectionApplies "7" ∧ includesLocalAndRegionalReports ∧ tabledBeforeAssembly ∧
    reportTriggerTimely annualTrigger

/-- Section 8. Listed or accredited centre status and constituting object requirement. -/
def localDevelopmentCentreStatus (c : HistoricalContext) (listedInScheduleA
    partIIIEligibleNonprofit ministerAccreditedAfterMunicipalAdvice
    constitutingInstrumentDescribesObjects : Prop) : Prop :=
  c.sectionApplies "8" ∧ (listedInScheduleA ∨ (partIIIEligibleNonprofit ∧
    ministerAccreditedAfterMunicipalAdvice)) ∧ constitutingInstrumentDescribesObjects

/-- Section 9. Protected name and local centre title requirement. -/
def localDevelopmentCentreNamePermitted (c : HistoricalContext) (usesProtectedWordsOrAcronym
    listedInScheduleA accreditedCentre : Prop) : Prop :=
  c.sectionApplies "9" ∧ usesProtectedWordsOrAcronym ∧ (listedInScheduleA ∨ accreditedCentre)

/-- Section 10. Sector balance and no majority for any sector, plus statutory voting and participation rules. -/
def localCentreBoardSectorRepresentationComplies (c : HistoricalContext) (balancedRepresentation
    memberDesignatedByOwnSector : Prop) (sectorSeats totalSeats : Nat) : Prop :=
  c.sectionApplies "10" ∧ balancedRepresentation ∧ memberDesignatedByOwnSector ∧ 0 < totalSeats ∧
    2 * sectorSeats ≤ totalSeats

/-- Section 11. Ordinary one-centre maximum and Montréal statutory exception. -/
def localCentreTerritorialRuleMet (c : HistoricalContext) (nonMontrealApplicableTerritory : Prop)
    (centresServingTerritory : Nat) : Prop :=
  c.sectionApplies "11" ∧ nonMontrealApplicableTerritory ∧ centresServingTerritory ≤ 1

/-- Section 12. Three-party agreement and municipal powers to implement it. -/
def localCentreAgreementRequirementMet (c : HistoricalContext)
    (ministerAndCentreAndServedMunicipalBodyParties specifiesCentreConditionsAndAllPartiesRoles :
    Prop) : Prop :=
  c.sectionApplies "12" ∧ ministerAndCentreAndServedMunicipalBodyParties ∧
    specifiesCentreConditionsAndAllPartiesRoles

/-- Section 13. Core local development centre functions. -/
def localCentreMandateRequirementsMet (c : HistoricalContext)
    (entrepreneurialSupportCoordinatedAndFunded localPlanAlignedAndImplemented
    entrepreneurshipStrategyAligned advisesLocalEmploymentCentre : Prop) : Prop :=
  c.sectionApplies "13" ∧ entrepreneurialSupportCoordinatedAndFunded ∧
    localPlanAlignedAndImplemented ∧ entrepreneurshipStrategyAligned ∧
    advisesLocalEmploymentCentre

/-- Section 14. Centre administers funds entrusted under section 12 agreement. -/
def localCentreFundAdministrationRequired (c : HistoricalContext)
    (fundsEntrustedUnderSection12Agreement : Prop) : Prop :=
  c.sectionApplies "14" ∧ fundsEntrustedUnderSection12Agreement

/-- Section 15. Annual report, prior-year statements and audit to Minister and municipal party. -/
def localCentreReportingRequirementsMet (c : HistoricalContext)
    (annualReportWithRequiredInformation financialStatementsWithAuditorsReport
    ministerialTimingAndMannerMet sentToPartyMunicipalBody : Prop) : Prop :=
  c.sectionApplies "15" ∧ annualReportWithRequiredInformation ∧
    financialStatementsWithAuditorsReport ∧ ministerialTimingAndMannerMet ∧
    sentToPartyMunicipalBody

/-- Section 15.1. Government may authorize qualifying local centre to delegate. -/
def localCentreDelegationAuthorized (c : HistoricalContext)
    (servesMontrealOrLocalMunicipalityInSaguenay governmentAuthorized
    delegatedWithinScopeAndConditions : Prop) : Prop :=
  c.sectionApplies "15.1" ∧ servesMontrealOrLocalMunicipalityInSaguenay ∧ governmentAuthorized ∧
    delegatedWithinScopeAndConditions

/-- Section 16. Nonprofit, accreditation and constituting objects. -/
def regionalDevelopmentCouncilStatus (c : HistoricalContext) (nonprofitUnderCompaniesActPartIII
    accreditedByMinister instrumentDescribesObjects : Prop) : Prop :=
  c.sectionApplies "16" ∧ nonprofitUnderCompaniesActPartIII ∧ accreditedByMinister ∧
    instrumentDescribesObjects

/-- Section 17. Protected RDC name and use requirement. -/
def regionalDevelopmentCouncilNamePermitted (c : HistoricalContext) (usesProtectedWordsOrAcronym
    accredited : Prop) : Prop :=
  c.sectionApplies "17" ∧ usesProtectedWordsOrAcronym ∧ accredited

/-- Section 18. One accredited council per administrative region and primary interlocutor status. -/
def regionalCouncilAccreditationLimitMet (c : HistoricalContext) (administrativeRegion : Prop)
    (accreditedCouncils : Nat) : Prop :=
  c.sectionApplies "18" ∧ administrativeRegion ∧ accreditedCouncils ≤ 1

/-- Section 19. Ministerial agreement with council setting conditions and roles. -/
def regionalCouncilAgreementRequirementMet (c : HistoricalContext) (ministerAndCouncilAgreement
    specifiesConditionsAndRoles : Prop) : Prop :=
  c.sectionApplies "19" ∧ ministerAndCouncilAgreement ∧ specifiesConditionsAndRoles

/-- Section 20. Strategic plan, labour-market consideration and related agreements. -/
def regionalCouncilPlanningDutiesMet (c : HistoricalContext)
    (strategicPlanSetsDevelopmentLinesAndPriorities labourMarketStrategiesTakenIntoAccount
    generalAndSpecificAgreementsMade : Prop) : Prop :=
  c.sectionApplies "20" ∧ strategicPlanSetsDevelopmentLinesAndPriorities ∧
    labourMarketStrategiesTakenIntoAccount ∧ generalAndSpecificAgreementsMade

/-- Section 21. Council administers qualifying project funds. -/
def regionalCouncilFundAdministrationRequired (c : HistoricalContext)
    (governmentEntrustedFundsUnderProjectAgreement projectWithinMinisterAuthority : Prop) : Prop
    :=
  c.sectionApplies "21" ∧ governmentEntrustedFundsUnderProjectAgreement ∧
    projectWithinMinisterAuthority

/-- Section 22. Council follows up and periodically evaluates its action. -/
def regionalCouncilPeriodicEvaluationMet (c : HistoricalContext) (followsUpActions
    periodicallyEvaluatesActions : Prop) : Prop :=
  c.sectionApplies "22" ∧ followsUpActions ∧ periodicallyEvaluatesActions

/-- Section 23. Annual report, previous-year financial statements and audit filing. -/
def regionalCouncilReportingRequirementsMet (c : HistoricalContext)
    (annualReportWithRequiredInformation previousFiscalYearFinancialStatements auditorsReport
    ministerialTimingAndMannerMet : Prop) : Prop :=
  c.sectionApplies "23" ∧ annualReportWithRequiredInformation ∧
    previousFiscalYearFinancialStatements ∧ auditorsReport ∧ ministerialTimingAndMannerMet

/-- Section 24. Fund finances qualifying agreements and may finance other council activities. -/
def regionalDevelopmentFundPurposeMet (c : HistoricalContext)
    (measuresInQualifyingSpecificAgreement otherRegionalCouncilActivity : Prop) : Prop :=
  c.sectionApplies "24" ∧ (measuresInQualifyingSpecificAgreement ∨ otherRegionalCouncilActivity)

/-- Section 25. Government determines operational financial scope and Treasury Board management. -/
def governmentAndTreasuryFundManagementDutiesMet (c : HistoricalContext)
    (governmentFixesOperatingDateAssetsLiabilitiesActivitiesAndCharges
    treasuryBoardSetsManagementDetails : Prop) : Prop :=
  c.sectionApplies "25" ∧ governmentFixesOperatingDateAssetsLiabilitiesActivitiesAndCharges ∧
    treasuryBoardSetsManagementDetails

/-- Section 26. Four statutory sources of fund money. -/
def regionalDevelopmentFundCreditApplies (c : HistoricalContext) (_source : FundCreditSource)
    (qualifyingSum : Prop) : Prop :=
  c.sectionApplies "26" ∧ qualifyingSum

/-- Section 27. Finance Minister manages deposits, Regions Minister keeps books and controls balances. -/
def fundCommitmentsWithinLimits (c : HistoricalContext) (ministerKeepsRecords
    consistentWithAvailableBalance : Prop) (commitments payments availableBalance : Nat) : Prop :=
  c.sectionApplies "27" ∧ ministerKeepsRecords ∧ consistentWithAvailableBalance ∧ commitments ≤
    availableBalance ∧ payments ≤ availableBalance

/-- Section 28. Authorized advances in both directions with differing requirements and repayment. -/
def advanceToRegionalFundAuthorized (c : HistoricalContext) (financeMinister
    governmentAuthorization governmentConditionsMet fromConsolidatedRevenueFund : Prop) : Prop :=
  c.sectionApplies "28" ∧ financeMinister ∧ governmentAuthorization ∧ governmentConditionsMet ∧
    fromConsolidatedRevenueFund

/-- Section 29. Permitted borrowing through statutory financing fund. -/
def regionalFundBorrowingAvailable (c : HistoricalContext) (regionsMinisterAsFundManager
    borrowedFromFinanceMinisterThroughStatutoryFund : Prop) : Prop :=
  c.sectionApplies "29" ∧ regionsMinisterAsFundManager ∧
    borrowedFromFinanceMinisterThroughStatutoryFund

/-- Section 30. Public Service Act personnel remuneration and employment costs from fund. -/
def fundPaysAssignedEmployeeCosts (c : HistoricalContext) (staffAssignedUnderPublicServiceAct
    fundRelatedEmploymentCosts : Prop) : Prop :=
  c.sectionApplies "30" ∧ staffAssignedUnderPublicServiceAct ∧ fundRelatedEmploymentCosts

/-- Section 31. Surplus paid into consolidated revenue as Government determines. -/
def fundSurplusTransferredToConsolidatedRevenue (c : HistoricalContext) (accumulatedSurplus
    governmentSpecifiedDateReached amountWithinGovernmentDetermination : Prop) : Prop :=
  c.sectionApplies "31" ∧ accumulatedSurplus ∧ governmentSpecifiedDateReached ∧
    amountWithinGovernmentDetermination

/-- Section 32. Exact Financial Administration Act provisions incorporated with adaptations. -/
def financialAdministrationReferenceApplies (c : HistoricalContext) (reference :
    FinancialAdministrationReference) : Prop :=
  c.sectionApplies "32" ∧ referenceListed reference

/-- Section 33. March 31 fiscal year-end. -/
def regionalFundFiscalYearEnd (c : HistoricalContext) (month day : Nat) : Prop :=
  c.sectionApplies "33" ∧ month = 3 ∧ day = 31

/-- Section 34. Finance Minister pays enforceable final State judgment from fund if consolidated revenue deficient. -/
def judgmentPaidFromRegionalFundRequired (c : HistoricalContext) (consolidatedRevenueDeficiency
    finalJudgmentAgainstState : Prop) : Prop :=
  c.sectionApplies "34" ∧ consolidatedRevenueDeficiency ∧ finalJudgmentAgainstState

/-- Section 35. Fund assessment by April 1, 2003 and separate Assembly tabling. -/
def fundAssessmentReportSubmittedTimely (c : HistoricalContext)
    (reportStatesWhetherFundShouldContinue submittedToGovernment : Prop) (submissionDate : Nat) :
    Prop :=
  c.sectionApplies "35" ∧ reportStatesWhetherFundShouldContinue ∧ submittedToGovernment ∧
    submissionDate ≤ 20030401

/-- Section 35.1. Government-authorized agreement to implement a development policy, including authorization in policy itself. -/
def municipalPolicyAgreementAuthorized (c : HistoricalContext)
    (eligibleRegionalCountyOrNonRCMLocalMunicipality neededToImplementGovernmentDevelopmentPolicy
    governmentAuthorizationExpressOrFromPolicy : Prop) : Prop :=
  c.sectionApplies "35.1" ∧ eligibleRegionalCountyOrNonRCMLocalMunicipality ∧
    neededToImplementGovernmentDevelopmentPolicy ∧ governmentAuthorizationExpressOrFromPolicy

/-- Section 35.2. Agreement must specify delegated responsibilities and conditions. -/
def municipalDelegationTermsSpecified (c : HistoricalContext) (agreementUnder351
    identifiesDelegatedResponsibility setsConditionsForDelegation : Prop) : Prop :=
  c.sectionApplies "35.2" ∧ agreementUnder351 ∧ identifiesDelegatedResponsibility ∧
    setsConditionsForDelegation

def triennialLocalCentreReportTablingDutyMet (c : HistoricalContext)
    (reportCoversObjectsAndAchievementsOfEachLocalCentre tabledBeforeAssembly : Prop)
    (yearsSincePreviousReport : Nat) : Prop :=
  c.sectionApplies "7" ∧ reportCoversObjectsAndAchievementsOfEachLocalCentre ∧
    tabledBeforeAssembly ∧ yearsSincePreviousReport ≤ 3

/-- Section 10. The named officers and relevant Assembly members do not have a vote. -/
def localDevelopmentCentreNonVotingStatusApplies (c : HistoricalContext)
    (namedCentreOfficerRepresentativeOrRelevantAssemblyMember : Prop) : Prop :=
  c.sectionApplies "10" ∧ namedCentreOfficerRepresentativeOrRelevantAssemblyMember

def montrealMultiCentreExceptionApplies (c : HistoricalContext)
    (villeDeMontrealTerritory : Prop) : Prop :=
  c.sectionApplies "11" ∧ villeDeMontrealTerritory

def regionalFundReceiptsManagementComplies (c : HistoricalContext)
    (financeMinisterManages paidToFinanceMinisterOrder depositedAtDesignatedInstitution : Prop) :
    Prop :=
  c.sectionApplies "27" ∧ financeMinisterManages ∧ paidToFinanceMinisterOrder ∧
    depositedAtDesignatedInstitution

def advanceToConsolidatedRevenueFundAuthorized (c : HistoricalContext)
    (financeMinister shortTerm amountNotNeededForOperations financeMinisterConditionsMet : Prop) :
    Prop :=
  c.sectionApplies "28" ∧ financeMinister ∧ shortTerm ∧ amountNotNeededForOperations ∧
    financeMinisterConditionsMet

def advancePaidToRegionalFundRepayableFromIt (c : HistoricalContext)
    (advancePaidIntoRegionalFund : Prop) : Prop :=
  c.sectionApplies "28" ∧ advancePaidIntoRegionalFund

/-- Section 35. Verify submission or Assembly resumption as the applicable trigger. -/
def fundAssessmentReportTabledTimely (c : HistoricalContext)
    (tabledBeforeAssembly : Prop) (daysSinceApplicableTrigger : Nat) : Prop :=
  c.sectionApplies "35" ∧ tabledBeforeAssembly ∧ daysSinceApplicableTrigger ≤ 30

end QuebecLaw.HistoricalRegionsMinistry.Provisions001To038
