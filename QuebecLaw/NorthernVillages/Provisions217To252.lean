namespace QuebecLaw.NorthernVillages.Provisions217To252

/-- V-6.1, s. 201. Selected transportation bylaw subjects. -/
def transportBylawSubjectAuthorized (publicTransportation motorVehicleUseOrSpeed : Prop) : Prop :=
  publicTransportation ∨ motorVehicleUseOrSpeed

/-- V-6.1, s. 202. Selected recreation bylaw objects. -/
def recreationBylawSubjectAuthorized (recreationCentre playgroundOrPark : Prop) : Prop :=
  recreationCentre ∨ playgroundOrPark

/-- V-6.1, s. 203. Municipal expense and lawful performance routes. -/
def municipalPublicWorksPerformanceComplies (municipalityBearsExpense workByOfficers lawfulAwardedContract : Prop) : Prop :=
  municipalityBearsExpense ∧ (workByOfficers ∨ lawfulAwardedContract)

/-- V-6.1, s. 204. Ordinary $100,000 public tender threshold. -/
def baselinePublicTenderRequired (coveredContract : Prop) (expenditureDollars : Nat) : Prop :=
  coveredContract ∧ 100000 ≤ expenditureDollars

/-- V-6.1, s. 204.1. Written invitation expense band. -/
def baselineWrittenInvitationsRequired (coveredContract : Prop) (expenditureDollars : Nat) : Prop :=
  coveredContract ∧ 20000 < expenditureDollars ∧ expenditureDollars < 100000

/-- V-6.1, s. 204.1.1. Council selection of weighted bid evaluation. -/
def bidWeightingMayBeUsed (selectedByCouncil factorsMeetStatute : Prop) : Prop :=
  selectedByCouncil ∧ factorsMeetStatute

/-- V-6.1, s. 204.1.2. General non-discrimination requirement for qualification. -/
def supplierQualificationProcessGate (qualificationProcessAdopted nondiscriminatoryAsToOrigin : Prop) : Prop :=
  qualificationProcessAdopted ∧ nondiscriminatoryAsToOrigin

/-- V-6.1, s. 204.1.3. Accreditation condition for a prior certification stipulation. -/
def priorCertificationStipulationAvailable (appropriateAccreditedOrganization : Prop) : Prop :=
  appropriateAccreditedOrganization

/-- V-6.1, s. 204.1.4. Tender origin-neutral rule with classified exceptions under §204. -/
def publicTenderOriginRequirementComplies (originDiscrimination statutoryException : Prop) : Prop :=
  ¬ originDiscrimination ∨ statutoryException

/-- V-6.1, s. 204.1.5. Renewal limit for an initially tendered insurance contract. -/
def insuranceTenderRenewalAvailable (initialContractAwardedByTender : Prop) (initialYears totalYears : Nat) : Prop :=
  initialContractAwardedByTender ∧ initialYears < 5 ∧ initialYears ≤ totalYears ∧ totalYears ≤ 5

/-- V-6.1, s. 204.2. Emergency authority after force event and statutory danger. -/
def urgentMunicipalContractAvailable (irresistibleForce qualifyingDanger expenditureOrContractNecessary : Prop) : Prop :=
  irresistibleForce ∧ qualifyingDanger ∧ expenditureOrContractNecessary

/-- V-6.1, s. 204.3. Three classes of exceptions to §§204 and 204.1. -/
def ordinaryProcurementExceptionApplies (approvedRateContract qualifyingSupplierContract energySavingMixedContract : Prop) : Prop :=
  approvedRateContract ∨ qualifyingSupplierContract ∨ energySavingMixedContract

/-- V-6.1, s. 204.3.1. Electronic notice at least 15 days in advance. -/
def soleSupplierNoticeTimely (approvedElectronicPublication : Prop) (daysBeforeContract : Nat) : Prop :=
  approvedElectronicPublication ∧ 15 ≤ daysBeforeContract

/-- V-6.1, s. 204.3.2. Seven-day minimum after notified decision for qualifying expression of interest. -/
def soleSupplierDecisionTimingComplies (decisionSentElectronically : Prop) (daysBeforeContract : Nat) : Prop :=
  decisionSentElectronically ∧ 7 ≤ daysBeforeContract

/-- V-6.1, s. 204.4. Discretionary permission gate. -/
def ministerialTenderExceptionAvailable (noApplicableAgreementRequiresPublicTender conditionsMet : Prop) : Prop :=
  noApplicableAgreementRequiresPublicTender ∧ conditionsMet

/-- V-6.1, s. 205. Appropriation required for binding contract. -/
def workContractBindingFundingGate (bylawAppropriatesRequiredMoneys : Prop) : Prop :=
  bylawAppropriatesRequiredMoneys

/-- V-6.1, s. 206. Municipal name and eligible acceptance. -/
def municipalContractExecutionComplies (inMunicipalityName acceptedByMayor acceptedBySpeciallyAuthorizedCouncillor : Prop) : Prop :=
  inMunicipalityName ∧ (acceptedByMayor ∨ acceptedBySpeciallyAuthorizedCouncillor)

/-- V-6.1, s. 207. Security for performance and damages, interest and costs. -/
def contractorSecurityComplies (satisfactoryPerformanceSecurity damagesInterestAndCostsSecured : Prop) : Prop :=
  satisfactoryPerformanceSecurity ∧ damagesInterestAndCostsSecured

/-- V-6.1, s. 207.0.1. Submission and tender form gate. -/
def complaintSubmissionRouteComplies (electronicallySentToDesignatedPerson tenderComplaint requiredFormUsed : Prop) : Prop :=
  electronicallySentToDesignatedPerson ∧ (tenderComplaint → requiredFormUsed)

/-- V-6.1, s. 207.0.2. Standing, grounds and timeliness. -/
def ongoingTenderComplaintThreshold (ongoingTender interestedPersonGroupOrRepresentative qualifyingGround timelyFiling : Prop) : Prop :=
  ongoingTender ∧ interestedPersonGroupOrRepresentative ∧ qualifyingGround ∧ timelyFiling

/-- V-6.1, s. 207.0.3. Disclosure of complaint deadline and whether amendment stems from regulator recommendation. -/
def tenderAmendmentDisclosureComplies (complaintDeadlineIncluded recommendationStatusIndicated : Prop) : Prop :=
  complaintDeadlineIncluded ∧ recommendationStatusIndicated

/-- V-6.1, s. 207.0.4. Decision after complaint deadline and seven-day minimum to final closing. -/
def municipalTenderComplaintDecisionTimingComplies (electronicDecision afterComplaintDeadline : Prop) (daysRemainingUntilFinalClosing : Nat) : Prop :=
  electronicDecision ∧ afterComplaintDeadline ∧ 7 ≤ daysRemainingUntilFinalClosing

/-- V-6.1, s. 207.0.5. Sections 207.0.1–207.0.4 also apply to classified process. -/
def adaptedComplaintProcedureApplies (certificationOrQualification : Prop) : Prop :=
  certificationOrQualification

/-- V-6.1, s. 207.1. Exception to ordinary tender provisions for covered channels. -/
def governmentProcurementChannelExceptionApplies (authorizedSourcingChannel procurementAgreementObserved regulationsObserved : Prop) : Prop :=
  authorizedSourcingChannel ∧ procurementAgreementObserved ∧ regulationsObserved

/-- V-6.1, s. 208. January 1 to December 31 fiscal year. -/
def municipalFiscalYearCalendarBounds : (Nat × Nat) × (Nat × Nat) :=
  ((1, 1), (12, 31))

/-- V-6.1, s. 209. One-twelfth prior-year appropriation deeming trigger. -/
def monthlyAppropriationDeemingApplies (beginningOfMonth budgetStillUnadopted : Prop) : Prop :=
  beginningOfMonth ∧ budgetStillUnadopted

/-- V-6.1, s. 209.1. Every dwelling receives budget or summary. -/
def adoptedBudgetCommunicatedToDwelling (copySent summarySent : Prop) : Prop :=
  copySent ∨ summarySent

/-- V-6.1, s. 210. Exclusive eligible recipients for municipal revenue. -/
def municipalRevenueRecipientAuthorized (secretaryTreasurer designatedOfficer : Prop) : Prop :=
  secretaryTreasurer ∨ designatedOfficer

/-- V-6.1, s. 211. Unappropriated money forms general fund. -/
def unappropriatedMoneyFormsGeneralFund (speciallyAppropriated : Prop) : Prop :=
  ¬ speciallyAppropriated

/-- V-6.1, s. 211.1. Required certificate before expenditure bylaw or resolution. -/
def expenditureInstrumentAdoptionGate (certificateOfSufficientFundsIssued : Prop) : Prop :=
  certificateOfSufficientFundsIssued

/-- V-6.1, s. 212. Council’s financial management and payment formality bylaw authority. -/
def financeBylawSubjectAuthorized (financialManagement paymentFormalities : Prop) : Prop :=
  financialManagement ∨ paymentFormalities

/-- V-6.1, s. 213. Three eligible investment routes. -/
def municipalInvestmentRouteAvailable (eligibleInterestDeposit publicFundsOfCanadaOrQuebec securedLoanOnFirstHypothec : Prop) : Prop :=
  eligibleInterestDeposit ∨ publicFundsOfCanadaOrQuebec ∨ securedLoanOnFirstHypothec

/-- V-6.1, s. 214. Ordinary 1% stock and 8% rent rate ceilings. -/
def ordinaryTradeStockAndRentTaxCeilingsPercent : Nat × Nat :=
  (1, 8)

/-- V-6.1, s. 215. Ordinary annual amount ceiling absent Ministerial variation. -/
def ordinaryBusinessTaxCeilingDollars : Nat :=
  300

/-- V-6.1, s. 216. Discretion to use a licence for §215 tax. -/
def businessTaxLicenceFormAvailable (section215Tax councilElectsLicence : Prop) : Prop :=
  section215Tax ∧ councilElectsLicence

/-- V-6.1, s. 217. Temporary merchant and short-residency gates. -/
def temporaryMerchantLicenceEligible (qualifyingMerchant notOnRoll temporaryOccupancy : Prop) (residenceMonths : Nat) : Prop :=
  qualifyingMerchant ∧ notOnRoll ∧ temporaryOccupancy ∧ residenceMonths < 3

end QuebecLaw.NorthernVillages.Provisions217To252
