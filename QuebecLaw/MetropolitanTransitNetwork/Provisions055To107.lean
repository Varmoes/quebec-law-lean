namespace QuebecLaw.MetropolitanTransitNetwork.Provisions055To107

/-- R-25.01, s. 47: Defence and indemnity for official acts absent stated fault exceptions. -/
def NetworkCivilDefenceAndIndemnityGate (employeeOrBoardMember thirdPartySuit officialAct grossOrSeparablePersonalFault : Prop) : Prop :=
  employeeOrBoardMember ∧ thirdPartySuit ∧ officialAct ∧ ¬ grossOrSeparablePersonalFault

/-- R-25.01, s. 48: Fiscal year ends on December 31. -/
def networkFiscalYearEndMonthAndDay : Nat × Nat :=
  ((12, 31) : Nat × Nat)

/-- R-25.01, s. 49: Annual transmission to statutory recipients and web posting by November 15. -/
def NetworkBudgetEstimatesDispatchAndPostingSatisfied (sentToAllThreeRecipients postedOnWebsite byNovember15 : Prop) : Prop :=
  sentToAllThreeRecipients ∧ postedOnWebsite ∧ byNovember15

/-- R-25.01, s. 50: Estimated expenditures may not exceed revenues. -/
def NetworkBudgetBalancedExpenditureCeilingSatisfied (revenues expenditures : Nat) : Prop :=
  expenditures ≤ revenues

/-- R-25.01, s. 51: Specified surpluses and deficits reflected in annual estimates. -/
def NetworkBudgetSurplusAndDeficitTreatmentSatisfied (availableAndAnticipatedSurplusesIncludedAsRevenue precedingAndAnticipatedDeficitsIncludedAsExpenditure : Prop) : Prop :=
  availableAndAnticipatedSurplusesIncludedAsRevenue ∧ precedingAndAnticipatedDeficitsIncludedAsExpenditure

/-- R-25.01, s. 52: Municipal contributions within area and policy, with special activity restriction. -/
def NetworkMunicipalContributionTerritorialGate (municipalTerritoryWithinNetwork followsMetropolitanFinancingPolicy firstParagraphSection12Activity northOrSouthShoreMunicipality : Prop) : Prop :=
  municipalTerritoryWithinNetwork ∧ followsMetropolitanFinancingPolicy ∧ (firstParagraphSection12Activity → northOrSouthShoreMunicipality)

/-- R-25.01, s. 52.1: Network appoints director when it holds at least one-third of relative value. -/
def NetworkCoownershipSyndicateDirectorRequired (networkRelativeValue totalRelativeValue : Nat) : Prop :=
  0 < totalRelativeValue ∧ totalRelativeValue ≤ 3 * networkRelativeValue

/-- R-25.01, s. 53: Ordinary standing loan approvals. -/
def NetworkOrdinaryLoanAuthorizationSatisfied (municipalAffairsMinisterAuthorized financeMinisterAuthorizedTerms : Prop) : Prop :=
  municipalAffairsMinisterAuthorized ∧ financeMinisterAuthorizedTerms

/-- R-25.01, s. 54: Bonds sold by prescribed adjudication or minister-authorized agreement. -/
def NetworkBondSaleMethodGate (statutoryAdjudication financeMinisterAuthorizesAgreement : Prop) : Prop :=
  statutoryAdjudication ∨ financeMinisterAuthorizesAgreement

/-- R-25.01, s. 55: Listed divisions of D-7 apply to Network. -/
def NetworkMunicipalDebtActListedDivisionsApply (networkDebtOrLoanWithinListedDivisions : Prop) : Prop :=
  networkDebtOrLoanWithinListedDivisions

/-- R-25.01, s. 56: Securities presumed sound within Civil Code framework. -/
def NetworkSecuritiesPresumedSound (issuedByNetwork : Prop) : Prop :=
  issuedByNetwork

/-- R-25.01, s. 58: Ministerial authorization required for surety at $100,000 or more. -/
def NetworkSuretyMinisterialAuthorizationRequired (obligationDollars : Nat) : Prop :=
  100000 ≤ obligationDollars

/-- R-25.01, s. 59: Mandatory budget control and monitoring by-law includes funding mechanism. -/
def NetworkBudgetControlMonitoringBylawDutySatisfied (bylawAdopted providesRequiredFundsAvailabilityControl : Prop) : Prop :=
  bylawAdopted ∧ providesRequiredFundsAvailabilityControl

/-- R-25.01, s. 59.1: Spending decision ineffective if funds unavailable under by-law. -/
def NetworkExpenditureDecisionIneffectiveAbsentFunds (decisionAuthorizesSpending fundsAvailableUnderBudgetControlBylaw : Prop) : Prop :=
  decisionAuthorizesSpending ∧ ¬ fundsAvailableUnderBudgetControlBylaw

/-- R-25.01, s. 60: Local guarantees with narrower guarantee group for special obligations. -/
def NetworkMunicipalGuaranteeTerritorialGate (localMunicipalityWithinNetwork firstParagraphSection12Obligation northOrSouthShoreMunicipality : Prop) : Prop :=
  localMunicipalityWithinNetwork ∧ (firstParagraphSection12Obligation → northOrSouthShoreMunicipality)

/-- R-25.01, s. 61: Municipality may levy assessment-based tax to pay Network dues. -/
def NetworkMunicipalTaxLevyForOwedSumsAvailable (localMunicipalityWithinNetwork taxAimsToPayNetworkObligation basedOnAssessmentsInTerritory : Prop) : Prop :=
  localMunicipalityWithinNetwork ∧ taxAimsToPayNetworkObligation ∧ basedOnAssessmentsInTerritory

/-- R-25.01, s. 62: Central municipality recipient of request for regional contribution. -/
def NetworkAgglomerationContributionClaimedFromCentralMunicipality (requiredContribution fromMunicipalityWithinUrbanAgglomeration : Prop) : Prop :=
  requiredContribution ∧ fromMunicipalityWithinUrbanAgglomeration

/-- R-25.01, s. 63: Bar on levy of specified modes of municipal tariffing against Network. -/
def NetworkMunicipalTariffLevyBarApplies (imposedAgainstNetwork tariffUnderMunicipalTaxationAct244Point1Through244Point10 : Prop) : Prop :=
  imposedAgainstNetwork ∧ tariffUnderMunicipalTaxationAct244Point1Through244Point10

/-- R-25.01, s. 64: D-15.1 does not apply to transfers made to Network. -/
def NetworkImmovableTransferDutyActExcluded (immovableTransferredToNetwork : Prop) : Prop :=
  immovableTransferredToNetwork

/-- R-25.01, s. 65: Year-end financial report and treasurer certification. -/
def NetworkYearEndReportCertifiedByTreasurer (fiscalYearEnded treasurerPreparedAndCertifiedReport : Prop) : Prop :=
  fiscalYearEnded ∧ treasurerPreparedAndCertifiedReport

/-- R-25.01, s. 66: Annual audit by designated auditor and report to treasurer. -/
def NetworkAnnualAuditorReportDutySatisfied (annualBooksAndAccountsAudited byDesignatedAuditor reportSentToTreasurer : Prop) : Prop :=
  annualBooksAndAccountsAudited ∧ byDesignatedAuditor ∧ reportSentToTreasurer

/-- R-25.01, s. 67: Board tabling of annual reports and prescribed documents. -/
def NetworkBoardFinancialReportsTablingSatisfied (tabledAtBoardMeeting financialAndAuditorReportsTabled otherPrescribedDocumentsTabled : Prop) : Prop :=
  tabledAtBoardMeeting ∧ financialAndAuditorReportsTabled ∧ otherPrescribedDocumentsTabled

/-- R-25.01, s. 67.1: Transmission after tabling by April 15. -/
def NetworkFinancialAndAuditorReportsTransmissionTimingSatisfied (bothReportsSent afterBoardTabling byApril15 : Prop) : Prop :=
  bothReportsSent ∧ afterBoardTabling ∧ byApril15

/-- R-25.01, s. 67.2: Treasurer must make correction when required by minister. -/
def NetworkTreasurerRequiredFinancialReportCorrectionGate (errorFoundAfterTransmission ministerRequiresCorrection : Prop) : Prop :=
  errorFoundAfterTransmission ∧ ministerRequiresCorrection

/-- R-25.01, s. 68: Annual activity report delivered to recipients by April 30. -/
def NetworkAnnualActivityReportDeliverySatisfied (reportCoversPrecedingFiscalYear sentToListedRecipients byApril30 : Prop) : Prop :=
  reportCoversPrecedingFiscalYear ∧ sentToListedRecipients ∧ byApril30

/-- R-25.01, s. 69: Eligible inspector chosen from Network or carrier employees by authorization. -/
def NetworkInspectorPersonnelAuthorizationGate (isNetworkOrContractedCarrierEmployee authorizedGenerallyOrSpecially : Prop) : Prop :=
  isNetworkOrContractedCarrierEmployee ∧ authorizedGenerallyOrSpecially

/-- R-25.01, s. 70: Inspector may require covered ticket for inspection. -/
def NetworkInspectorMayRequireMetropolitanAuthorityTicketProduction (authorizedInspector ticketIssuedOnBehalfOfMetropolitanAuthority : Prop) : Prop :=
  authorizedInspector ∧ ticketIssuedOnBehalfOfMetropolitanAuthority

/-- R-25.01, s. 71: Inspector must produce authority certificate upon request. -/
def NetworkInspectorMustShowAuthorityCertificateOnRequest (inspector certificateRequested : Prop) : Prop :=
  inspector ∧ certificateRequested

/-- R-25.01, s. 72: Fine ceiling for covered by-law offence, doubled for subsequent offence. -/
def networkBylawOffenceFineCeilingDollars (naturalPerson subsequentOffence : Bool) : Nat :=
   (if naturalPerson then 500 else 1000) * (if subsequentOffence then 2 else 1)

/-- R-25.01, s. 73: By-law remains applicable on certain vehicles and property outside area. -/
def NetworkConductBylawAppliesOutsideArea (bylawUnder72 vehicleOfNetworkTravelsOutside immovablePossessedByNetworkOutside : Prop) : Prop :=
  bylawUnder72 ∧ (vehicleOfNetworkTravelsOutside ∨ immovablePossessedByNetworkOutside)

/-- R-25.01, s. 74: Unauthorized name, acronym, emblem or logo use is an offence. -/
def NetworkUnauthorizedBrandingOffenceGate (usesProtectedNetworkIdentifier authorizedUse : Prop) : Prop :=
  usesProtectedNetworkIdentifier ∧ ¬ authorizedUse

/-- R-25.01, s. 75: Network may institute covered penal proceedings. -/
def NetworkMayInstitutePenalProceedings (offenceUnderChapter : Prop) : Prop :=
  offenceUnderChapter

/-- R-25.01, s. 76: Municipal courts within area can hear covered offences. -/
def NetworkMunicipalCourtPenalJurisdictionGate (municipalCourtHasJurisdictionInNetworkArea offenceUnderChapter : Prop) : Prop :=
  municipalCourtHasJurisdictionInNetworkArea ∧ offenceUnderChapter

/-- R-25.01, s. 77: Network receives fine for own proceeding. -/
def NetworkOwnProceedingsFineEntitlement (networkInstitutedPenalProceedings : Prop) : Prop :=
  networkInstitutedPenalProceedings

/-- R-25.01, s. 78: Network replaces Agency for conferred functions, rights and obligations. -/
def NetworkSucceedsToMetropolitanAgencyForConferredFunctions (matterConcernsFunctionConferredOnNetwork : Prop) : Prop :=
  matterConcernsFunctionConferredOnNetwork

/-- R-25.01, s. 79: Contract succession for listed entities until contract expiry. -/
def NetworkSucceedsToListedEntitySharedTransportContracts (contractOfListedEntity qualifyingSharedTransportContract notYetExpired : Prop) : Prop :=
  contractOfListedEntity ∧ qualifyingSharedTransportContract ∧ notYetExpired

/-- R-25.01, s. 80: Successor becomes party without continuance of suit. -/
def NetworkSubstitutedInAgencyProceeding (agencyWasParty proceedingConcernsConferredFunctions : Prop) : Prop :=
  agencyWasParty ∧ proceedingConcernsConferredFunctions

/-- R-25.01, s. 81: Transitional treatment for pending Network-related expropriations. -/
def NetworkPendingExpropriationSuccessionGate (pendingExpropriationStartedByAgencyOrMinisterForAgency relatesToConferredFunction : Prop) : Prop :=
  pendingExpropriationStartedByAgencyOrMinisterForAgency ∧ relatesToConferredFunction

/-- R-25.01, s. 82: Transferred rights need no publication in land register. -/
def NetworkImmovableRightsRegistrationNotMandatory (immovableRightBecameNetworksUnderAct : Prop) : Prop :=
  immovableRightBecameNetworksUnderAct

/-- R-25.01, s. 83: Listed Agency staff become Network employees without further formality. -/
def NetworkAgencyEmployeeAutomaticSuccessionGate (agencyPersonnel assignedToRelatedFunction identifiedByTransitionChair : Prop) : Prop :=
  agencyPersonnel ∧ assignedToRelatedFunction ∧ identifiedByTransitionChair

/-- R-25.01, s. 84: Matched staff of listed municipal and regional entities become Network employees. -/
def NetworkOtherEmployerEmployeeAutomaticSuccessionGate (personnelOfListedPredecessor assignedToRelatedFunction identifiedByTransitionChair : Prop) : Prop :=
  personnelOfListedPredecessor ∧ assignedToRelatedFunction ∧ identifiedByTransitionChair

/-- R-25.01, s. 85: Historical agreement deadline for employer and relevant associations. -/
def NetworkLabourAgreementHistoricalDeadlineSatisfied (agreementOfEmployerAndRelevantCertifiedAssociations beforeOctober1Of2017 : Prop) : Prop :=
  agreementOfEmployerAndRelevantCertifiedAssociations ∧ beforeOctober1Of2017

/-- R-25.01, s. 86: Employer refers agreed and unresolved matters when time expires. -/
def NetworkLabourTribunalReferralDutyTriggered (section85AgreementDeadlineExpired : Prop) : Prop :=
  section85AgreementDeadlineExpired

/-- R-25.01, s. 87: No ordinary bargaining notice before Tribunal decision. -/
def NetworkBargainingNoticeBeforeTribunalDecisionBar (section52Notice beforeSection86TribunalDecision : Prop) : Prop :=
  section52Notice ∧ beforeSection86TribunalDecision

/-- R-25.01, s. 88: Historical first ethics code deadline. -/
def NetworkInitialEthicsCodeAdoptionDeadlineSatisfied (codeAppliesToBoardAndEmployees adoptedByDecember1Of2017 : Prop) : Prop :=
  codeAppliesToBoardAndEmployees ∧ adoptedByDecember1Of2017

/-- R-25.01, s. 89: Designated projects continue under infrastructure directive. -/
def NetworkListedInfrastructureProjectsContinueUnderDirective (listedProject becameNetworkProjectUnderAct : Prop) : Prop :=
  listedProject ∧ becameNetworkProjectUnderAct

/-- R-25.01, s. 90: Continued T-12 statutory application to designated projects examined on government decision. -/
def NetworkListedTransportInfrastructureContinuedTransportActGate (listedProject caisseExaminesUnderGovernmentDecision : Prop) : Prop :=
  listedProject ∧ caisseExaminesUnderGovernmentDecision

/-- R-25.01, s. 91: Municipal body under A-2.1. -/
def NetworkAccessActMunicipalBodyStatus (isNetwork : Prop) : Prop :=
  isNetwork

/-- R-25.01, s. 92: Assets devolve to Communauté métropolitaine de Montréal upon dissolution. -/
def NetworkDissolutionAssetsDevolveToMontrealCommunity (networkDissolved : Prop) : Prop :=
  networkDissolved

/-- R-25.01, s. 94: Sections 53–58 assigned to Minister of Municipal Affairs, with remainder under Transport. -/
def networkSectionsAssignedToMunicipalAffairsMinister (provisionNumber : Nat) : Prop :=
  53 ≤ provisionNumber ∧ provisionNumber ≤ 58

end QuebecLaw.MetropolitanTransitNetwork.Provisions055To107
