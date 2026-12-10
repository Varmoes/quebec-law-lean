namespace QuebecLaw.MetropolitanTransportAgency.Provisions063To124

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- A-7.02, s. 56. Minister informs the Agency if government rejects its application. -/
def refusalNoticeRequired (historical : HistoricalContext) (applicationRefused : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (applicationRefused)

/-- A-7.02, s. 57. Annual map includes established and planned reserved lanes in the area. -/
def annualReservedLaneMapSatisfied (historical : HistoricalContext) (mapPublished includesEstablished includesPlanned : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (mapPublished ∧ includesEstablished ∧ includesPlanned)

/-- A-7.02, s. 58. Agency may apportion designated lane costs among authorities using the lanes. -/
def reservedLaneCostAllocationPower (historical : HistoricalContext) (designatedUnderSection52 usesLane : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (designatedUnderSection52 ∧ usesLane)

/-- A-7.02, s. 59. Fiscal year ends December 31. -/
def fiscalYearEndMatches (historical : HistoricalContext) (month day : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (month = 12 ∧ day = 31)

/-- A-7.02, s. 60. Annual operating budget preparation, adoption and November 15 submission for approval. -/
def annualBudgetSubmissionSatisfied (historical : HistoricalContext) (prepared adopted submittedToCommunityCouncil : Prop) (month day : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (prepared ∧ adopted ∧ submittedToCommunityCouncil ∧ (month < 11 ∨ (month = 11 ∧ day ≤ 15)))

/-- A-7.02, s. 61. Budget expenditure ceiling with ministerial authorization exception. -/
def budgetCeilingSatisfied (historical : HistoricalContext) (revenue expenditure : Nat) (ministerAuthorized termsMet : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (expenditure ≤ revenue ∨ (ministerAuthorized ∧ termsMet))

/-- A-7.02, s. 62. Required surplus revenue and deficit expenditure entries. -/
def budgetEntriesSatisfied (historical : HistoricalContext) (currentSurplus availableSurplus priorDeficit currentDeficit : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (currentSurplus ∧ availableSurplus ∧ priorDeficit ∧ currentDeficit)

/-- A-7.02, s. 63. Fixed assets fund finances the unsubsidized portion of qualifying acquisitions, repairs or renovations. -/
def fixedAssetsFundPurpose (historical : HistoricalContext) (nonSubsidized eligibleAcquisitionRepairOrRenovation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (nonSubsidized ∧ eligibleAcquisitionRepairOrRenovation)

/-- A-7.02, s. 64. Government authorization required to exceed the short-term borrowing ceiling. -/
def shortTermBorrowingCeilingSatisfied (historical : HistoricalContext) (outstandingAfterLoan ceiling : Nat) (governmentAuthorized : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (outstandingAfterLoan ≤ ceiling ∨ governmentAuthorized)

/-- A-7.02, s. 65. Government authorization and conditions for Agency financing. -/
def agencyFinancingAuthorization (historical : HistoricalContext) (governmentAuthorized termsMet : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (governmentAuthorized ∧ termsMet)

/-- A-7.02, s. 66. Government may guarantee Agency loans or obligations or authorize a financing advance on its terms. -/
def governmentFinancingSupportSpecified (historical : HistoricalContext) (termsMet supportsLoanOrObligation authorizesFinanceAdvance : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (termsMet ∧ (supportsLoanOrObligation ∨ authorizesFinanceAdvance))

/-- A-7.02, s. 67. Expenditure decision or report needs the treasurer’s certificate before taking effect. -/
def expenditureCertificateGate (historical : HistoricalContext) (certificateProduced attestsTimelyPurposeFunds : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (certificateProduced ∧ attestsTimelyPurposeFunds)

/-- A-7.02, s. 68. Claim otherwise due municipal sum from the authority, subject to section 46. -/
def claimFromTransitAuthorityRequired (historical : HistoricalContext) (municipalityWithinAuthority wouldOweAgency section46Allows : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (municipalityWithinAuthority ∧ wouldOweAgency ∧ section46Allows)

/-- A-7.02, s. 69. Operations financing includes the prescribed motorist contribution share. -/
def operatingFundingIncludesMotoristShare (historical : HistoricalContext) (shareSetUnderTransportAct88p6 : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (shareSetUnderTransportAct88p6)

/-- A-7.02, s. 70. Base municipal capital contribution ratio of one cent per $100 standardized value. -/
def capitalContributionAtBasicRate (historical : HistoricalContext) (valueDollars contributionCents : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (100 * contributionCents = valueDollars)

/-- A-7.02, s. 71. Government list uses service by a suburban train route during the reference period. -/
def municipalityEligibleForRouteList (historical : HistoricalContext) (servedBySuburbanTrainInReferencePeriod : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (servedBySuburbanTrainInReferencePeriod)

/-- A-7.02, s. 72. Forty percent of each route’s operating and management cost is apportioned by segment. -/
def costApportionmentAtStatutoryRate (historical : HistoricalContext) (cost allocated : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (100 * allocated = 40 * cost)

/-- A-7.02, s. 73. Municipalities on same segment share in proportion to standardized real estate value. -/
def sameSegmentSharingProportional (historical : HistoricalContext) (municipalValue totalValue segmentCost municipalShare : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (0 < totalValue ∧ municipalShare * totalValue = segmentCost * municipalValue)

/-- A-7.02, s. 74. Listed municipal tariff provisions cannot be levied against Agency. -/
def municipalTariffBarApplies (historical : HistoricalContext) (establishedUnderListedTaxationSections : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (establishedUnderListedTaxationSections)

/-- A-7.02, s. 75. Exclusion from D-15.1 for transfers under A-7.02. -/
def immovableTransferDutyExclusionApplies (historical : HistoricalContext) (transferMadeUnderAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (transferMadeUnderAct)

/-- A-7.02, s. 76. Ten-year strategic plan includes special transit services. -/
def strategicPlanHorizonSatisfied (historical : HistoricalContext) (horizonYears : Nat) (includesSpecialTransit : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (horizonYears = 10 ∧ includesSpecialTransit)

/-- A-7.02, s. 77. Thirty-day transmission of plan, update or revision to council for approval. -/
def planTransmissionDeadlineSatisfied (historical : HistoricalContext) (daysSinceProduced : Nat) (sentToCommunityCouncilForApproval : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceProduced ≤ 30 ∧ sentToCommunityCouncilForApproval)

/-- A-7.02, s. 78. Annual three-year program follows consultation and covers subway extension. -/
def capitalProgramHorizonSatisfied (historical : HistoricalContext) (years : Nat) (consultationOccurred includesSubwayExtension : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (years = 3 ∧ consultationOccurred ∧ includesSubwayExtension)

/-- A-7.02, s. 79. Capital program detailing threshold for expenditures financed beyond twelve months. -/
def longFinancingExpenditureDetailsRequired (historical : HistoricalContext) (financingMonths : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (12 < financingMonths)

/-- A-7.02, s. 80. October 31 transmission deadline with ministerial extension. -/
def capitalProgramSubmissionSatisfied (historical : HistoricalContext) (sentByOctober31 ministerGrantedExtension sentWithinExtension : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (sentByOctober31 ∨ (ministerGrantedExtension ∧ sentWithinExtension))

/-- A-7.02, s. 81. Adopted modification is sent to Minister for approval within thirty days. -/
def capitalRevisionTransmissionSatisfied (historical : HistoricalContext) (daysSinceAdoption : Nat) (sentForMinisterApproval : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceAdoption ≤ 30 ∧ sentForMinisterApproval)

/-- A-7.02, s. 82. Minister can require use of a form or additional program information. -/
def capitalProgramSupplementRequestAuthorized (historical : HistoricalContext) (formRequired supplementalInformationRequired : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (formRequired ∨ supplementalInformationRequired)

/-- A-7.02, s. 83. Minister and Agency can agree on exercise terms and Agency’s role as State mandatary. -/
def ministerialMandateAgreementScope (historical : HistoricalContext) (setsTermsOfFunctions specifiesStateMandataryRole : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (setsTermsOfFunctions ∧ specifiesStateMandataryRole)

/-- A-7.02, s. 84. Classes of counterparties for statutory Agency agreements. -/
def eligibleAgreementCounterparty (historical : HistoricalContext) (transitAuthority municipality publicOrPrivateLegalPerson : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (transitAuthority ∨ municipality ∨ publicOrPrivateLegalPerson)

/-- A-7.02, s. 85. Government approval makes the directive binding and brings it into force. -/
def ministerialDirectiveBinding (historical : HistoricalContext) (governmentApproved : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (governmentApproved)

/-- A-7.02, s. 87. Agency can require information or documents deemed useful for functions or powers. -/
def transitAuthorityInformationRequestGate (historical : HistoricalContext) (addressedToTransitAuthority consideredUsefulForFunctionsOrPowers : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (addressedToTransitAuthority ∧ consideredUsefulForFunctionsOrPowers)

/-- A-7.02, s. 88. Treasurer prepares and certifies report containing financial statements. -/
def yearEndFinancialReportSatisfied (historical : HistoricalContext) (prepared certified includesStatements : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (prepared ∧ certified ∧ includesStatements)

/-- A-7.02, s. 89. Auditor’s report accompanies Agency annual report. -/
def auditorReportAccompanimentSatisfied (historical : HistoricalContext) (accompaniesAnnualReport : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (accompaniesAnnualReport)

/-- A-7.02, s. 90. Treasurer submits financial report with audit report at board meeting. -/
def pairedBoardReportSubmissionSatisfied (historical : HistoricalContext) (submittedAtBoardMeeting simultaneousWithAuditorReport : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (submittedAtBoardMeeting ∧ simultaneousWithAuditorReport)

/-- A-7.02, s. 91. Annual operations report on preceding fiscal year reaches Minister by April 30. -/
def operationsReportSubmissionSatisfied (historical : HistoricalContext) (submittedByApril30 sentToMinister coversPriorFiscalYear : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (submittedByApril30 ∧ sentToMinister ∧ coversPriorFiscalYear)

/-- A-7.02, s. 92. Fifteen-day National Assembly tabling deadline from receipt or resumption, depending on sitting status. -/
def annualReportTablingDeadlineSatisfied (historical : HistoricalContext) (assemblySittingAtReceipt : Bool) (elapsedSinceReceipt elapsedSinceResumption : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (if assemblySittingAtReceipt then elapsedSinceReceipt ≤ 15 else elapsedSinceResumption ≤ 15)

/-- A-7.02, s. 93. Authorized inspector can require production of Agency ticket. -/
def ticketProductionRequestWithinPower (historical : HistoricalContext) (ministerAuthorized agencyTransitOrParkingTicket : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerAuthorized ∧ agencyTransitOrParkingTicket)

/-- A-7.02, s. 94. Inspector must display certificate on request. -/
def inspectorCertificateDisplayRequired (historical : HistoricalContext) (requested : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (requested)

/-- A-7.02, s. 95. Prohibited hindrance, misleading conduct or refusal to supply information. -/
def inspectorInterferenceProhibited (historical : HistoricalContext) (hindersOnDuty misleadsByConcealmentOrFalsehood refusesInformation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (hindersOnDuty ∨ misleadsByConcealmentOrFalsehood ∨ refusesInformation)

/-- A-7.02, s. 96. Ticket alteration and unlawful transit use elements. -/
def metropolitanTicketOffence (historical : HistoricalContext) (falsifiesOrAlters usesTransit possessesValid possessesExpiredFalsifiedOrAltered : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (falsifiesOrAlters ∨ (usesTransit ∧ (¬ possessesValid ∨ possessesExpiredFalsifiedOrAltered)))

/-- A-7.02, s. 97. Agency parking use without a valid ticket or with an expired, falsified or altered ticket. -/
def agencyParkingTicketOffence (historical : HistoricalContext) (usesAgencyParking possessesValid possessesExpiredFalsifiedOrAltered : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (usesAgencyParking ∧ (¬ possessesValid ∨ possessesExpiredFalsifiedOrAltered))

/-- A-7.02, s. 98. Fine range for listed by-law contravention. -/
def listedBylawFineWithinBounds (historical : HistoricalContext) (contravenesListedBylaw : Prop) (fineDollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (contravenesListedBylaw ∧ 75 ≤ fineDollars ∧ fineDollars ≤ 150)

/-- A-7.02, s. 99. Fine range for section 95 contravention. -/
def inspectorInterferenceFineWithinBounds (historical : HistoricalContext) (contravenesSection95 : Prop) (fineDollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (contravenesSection95 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 500)

/-- A-7.02, s. 99.1. Agency may prosecute offences under sections 96–99. -/
def agencyPenalProceedingAuthorized (historical : HistoricalContext) (offenceSection : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (96 ≤ offenceSection ∧ offenceSection ≤ 99)

/-- A-7.02, s. 99.2. A municipal court in the Agency area has jurisdiction over listed offences. -/
def municipalCourtWithinAgencyAreaHasJurisdiction (historical : HistoricalContext) (courtWithinAgencyArea : Prop) (offenceSection : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (courtWithinAgencyArea ∧ 96 ≤ offenceSection ∧ offenceSection ≤ 99)

/-- A-7.02, s. 99.3. Fine belongs to Agency when it prosecutes. -/
def fineBelongsToAgency (historical : HistoricalContext) (agencyInstitutedProceeding : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (agencyInstitutedProceeding)

end QuebecLaw.MetropolitanTransportAgency.Provisions063To124
