namespace QuebecLaw.LegalAid.SpecialServicesAndImplementation

/-- Section 83.10. Provincial advocate roster and public access. -/
def commissionAdvocateList
    (currentProvinceWideList copySentToEachRegionalCentre publicAccess : Prop) : Prop :=
  currentProvinceWideList ∧ copySentToEachRegionalCentre ∧ publicAccess

/-- Section 83.11. Authority for inter-centre staffing agreement. -/
def staffLoanAgreement
    (properRegionalDirectorAndAnotherCentreDirectorAgree commissionIsParty : Prop) : Prop :=
  properRegionalDirectorAndAnotherCentreDirectorAgree ∧ commissionIsParty

/-- Section 83.12. Fee determination under applicable tariff and notice. -/
def commissionFeeDecision
    (coveredLegalServicesCase tariffUsed generalDirectorPromptlyNotified : Prop) : Prop :=
  coveredLegalServicesCase ∧ tariffUsed ∧ generalDirectorPromptlyNotified

/-- Section 83.13. Contribution and guarantee obligations. -/
def undertakenContribution
    (committedContributionPaid guaranteeUndertaken guaranteeProvidedForCommission : Prop) : Prop :=
  committedContributionPaid ∧ (guaranteeUndertaken → guaranteeProvidedForCommission)

/-- Section 83.14. Contribution paid to external advocate. -/
def externalAdvocateContribution
    (advocateNotEmployedByCentreOrCommission contributionPaidToAdvocate : Prop) : Prop :=
  advocateNotEmployedByCentreOrCommission → contributionPaidToAdvocate

/-- Section 83.15. Contribution paid to Commission in employed advocate cases. -/
def employedAdvocateContribution
    (advocateEmployedByCentreOrCommission contributionPaidToCommission : Prop) : Prop :=
  advocateEmployedByCentreOrCommission → contributionPaidToCommission

/-- Section 83.16. Repayment where false declaration led to ineligible services. -/
def repaymentForFalseDeclaration
    (section83Point1Person receivedCoveredServices shouldNotHaveBenefitedDueToFalseDeclaration : Prop) : Prop :=
  section83Point1Person ∧ receivedCoveredServices ∧ shouldNotHaveBenefitedDueToFalseDeclaration

/-- Section 83.17. Government power to define service costs. -/
def costDefinitionPower
    (regulationSpecifiesCostsUnder83Point16 : Prop) : Prop :=
  regulationSpecifiesCostsUnder83Point16

/-- Section 83.18. Government approval of Commission regulations. -/
def commissionRegulationApproval
    (issuedUnder83Point18 governmentApprovedWithOrWithoutChanges : Prop) : Prop :=
  issuedUnder83Point18 ∧ governmentApprovedWithOrWithoutChanges

/-- Section 83.19. Commission remuneration standards subject to applicable agreements. -/
def remunerationStandardsBylaw
    (commissionRegulation meetsGovernmentConditions respectsCollectiveAgreement : Prop) : Prop :=
  commissionRegulation ∧ meetsGovernmentConditions ∧ respectsCollectiveAgreement

/-- Section 83.20. Deemed single enterprise and one plan. -/
def singlePayEquityProgram
    (combinedCommissionAndCentresEnterprise commissionTreatedAsEmployer onePlanForAllEmployees : Prop) : Prop :=
  combinedCommissionAndCentresEnterprise ∧ commissionTreatedAsEmployer ∧ onePlanForAllEmployees

/-- Section 83.21. Authority for a tariff agreement with approved associations. -/
def tariffAgreementAuthority
    (treasuryBoardApproved ministerRecognizedEligibleAssociationByOrder : Prop) : Prop :=
  treasuryBoardApproved ∧ ministerRecognizedEligibleAssociationByOrder

/-- Section 83.22. Cap on expert fees and expenses with agreement and available experts. -/
def expertFeeCap
    (requestedFeeAndExpenses agreementMaximum : Nat)
    (agreementApplies expertsAbleToAct : Prop) : Prop :=
  agreementApplies ∧ expertsAbleToAct → requestedFeeAndExpenses ≤ agreementMaximum

/-- Section 83.23. Fine ranges for knowing false statement offence. -/
def falseStatementFine
    (fineDollars : Nat)
    (naturalPerson : Bool) : Prop :=
  if naturalPerson then 800 ≤ fineDollars ∧ fineDollars ≤ 10000 else 2500 ≤ fineDollars ∧ fineDollars ≤ 62000

/-- Section 83.24. Fine range for unauthorized advantage offences. -/
def unauthorizedAdvantageFine
    (fineDollars : Nat) : Prop :=
  2000 ≤ fineDollars ∧ fineDollars ≤ 32000

/-- Section 83.25. Fine range for failure to remit fees and expenses. -/
def failureToRemitFine
    (fineDollars : Nat) : Prop :=
  2000 ≤ fineDollars ∧ fineDollars ≤ 32000

/-- Section 83.26. Fine ranges for refusing or neglecting to supply required information. -/
def failureToSupplyFine
    (fineDollars : Nat)
    (naturalPerson : Bool) : Prop :=
  if naturalPerson then 500 ≤ fineDollars ∧ fineDollars ≤ 5000 else 1500 ≤ fineDollars ∧ fineDollars ≤ 30000

/-- Section 85. Fiscal-year funds ceiling. -/
def financialYearLimit
    (expensesOrObligations fundsAvailable : Nat) : Prop :=
  expensesOrObligations ≤ fundsAvailable

/-- Section 85.1. Government authorization and terms for Commission borrowings. -/
def commissionLoanAuthority
    (governmentAuthorized governmentRateAndOtherTermsMet : Prop) : Prop :=
  governmentAuthorized ∧ governmentRateAndOtherTermsMet

/-- Section 86. Annual centre reporting. -/
def centreFinancialReport
    (annualReportByRegulatoryDate publicAccountantAudited sentToCommission : Prop) : Prop :=
  annualReportByRegulatoryDate ∧ publicAccountantAudited ∧ sentToCommission

/-- Section 87. Audited Commission report within four months. -/
def commissionFinancialReport
    (monthsSinceFiscalClose : Nat)
    (publicAccountantAudited sentToJusticeMinister : Prop) : Prop :=
  monthsSinceFiscalClose ≤ 4 ∧ publicAccountantAudited ∧ sentToJusticeMinister

/-- Section 87.1. Bar on centre financing and permitted employee representation. -/
def classActionSupport
    (doesNotFinanceAction providesCounsel employeeAdvocateRepresentsRepresentative : Prop) : Prop :=
  doesNotFinanceAction ∧ (providesCounsel → employeeAdvocateRepresentsRepresentative)

/-- Section 87.2. Commission pays exemptions subject to cadastral exception. -/
def commissionExemptCostResponsibility
    (coveredCourtCostOrRegistrarDuty beneficiaryExemptUnderSection5B cadastralFeeException : Prop) : Prop :=
  coveredCourtCostOrRegistrarDuty ∧ beneficiaryExemptUnderSection5B ∧ ¬ cadastralFeeException

/-- Section 88. Succession to Montréal Bar legal aid bureau. -/
def montrealRegionalSuccession
    (jurisdictionOverPartOrAllOfMontrealIsland designatedByCommission successionDateReached : Prop) : Prop :=
  jurisdictionOverPartOrAllOfMontrealIsland ∧ designatedByCommission ∧ successionDateReached

/-- Section 89. Historical hiring priority. -/
def historicalEmployeePriority
    (coveredEmployee inOfficeOnSeptemberFifth1972 : Prop) : Prop :=
  coveredEmployee ∧ inOfficeOnSeptemberFifth1972

/-- Section 90. Temporary Commission services until a centre is established and ready. -/
def temporaryDirectLegalAid
    (regionalCentreEstablishedAndReady : Prop) : Prop :=
  ¬ regionalCentreEstablishedAndReady

/-- Section 91. Lawyer-client confidentiality and professional secrecy. -/
def legalAidConfidentiality
    (applicantOrRecipientCommunication madeToCoveredCommissionOrCentreRecipient : Prop) : Prop :=
  applicantOrRecipientCommunication ∧ madeToCoveredCommissionOrCentreRecipient

/-- Section 92. Status for recourse under Professional Code section 88. -/
def professionalCodeRecourse
    (commissionOrLegalAidCentreOrBureau : Prop) : Prop :=
  commissionOrLegalAidCentreOrBureau

/-- Section 93. Six-month tabling deadline. -/
def ministerActivityReport
    (monthsSinceFiscalClose : Nat)
    (laidBeforeNationalAssembly : Prop) : Prop :=
  monthsSinceFiscalClose ≤ 6 ∧ laidBeforeNationalAssembly

/-- Section 94. Ministerial authority for external agreements. -/
def externalLegalAidAgreement
    (withinLegalAuthority qualifyingExternalGovernmentOrResponsibleAuthority : Prop) : Prop :=
  withinLegalAuthority ∧ qualifyingExternalGovernmentOrResponsibleAuthority

/-- Section 95. Minister responsible for application. -/
def responsibleMinister
    (ministerOfJustice : Prop) : Prop :=
  ministerOfJustice

end QuebecLaw.LegalAid.SpecialServicesAndImplementation
