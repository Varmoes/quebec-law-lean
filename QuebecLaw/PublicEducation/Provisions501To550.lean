import Std.Internal.Rat

namespace QuebecLaw.PublicEducation.Provisions501To550

open Std.Internal (Rat)

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 272.16. Municipality may require contribution from another municipality whose students the school or centre is intended to serve. -/
def municipalityMayRequireContribution (c : Context) (incurredSection272_2ComplianceExpenses schoolOrCentreIntendedToServeOtherMunicipalityStudents : Prop) : Prop :=
  c.applicableEditionVerified ∧ (incurredSection272_2ComplianceExpenses ∧ schoolOrCentreIntendedToServeOtherMunicipalityStudents)

/-- Section 273. Minister's authorization with additional government gate for tax-exempt property. -/
def schoolCentreExpropriationAuthorized (c : Context) (immovableRequiredForCentrePurposes ministerAuthorized exemptFromSchoolTax governmentAuthorized : Prop) : Prop :=
  c.applicableEditionVerified ∧ (immovableRequiredForCentrePurposes ∧ ministerAuthorized ∧ (exemptFromSchoolTax → governmentAuthorized))

/-- Section 274. Fiscal year from July 1 to June 30. -/
def fiscalYearMatchesStatute (c : Context) (startsOnJuly1 endsOnFollowingJune30 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (startsOnJuly1 ∧ endsOnFollowingJune30)

/-- Section 275. Revenue objectives and principles with resource allocation committee input. -/
def allocationPrinciplesProcessComplies (c : Context) (establishedRevenueObjectivesAndPrinciples consideredResourceAllocationCommitteeRecommendations : Prop) : Prop :=
  c.applicableEditionVerified ∧ (establishedRevenueObjectivesAndPrinciples ∧ consideredResourceAllocationCommitteeRecommendations)

/-- Section 275.1. Annual equitable allocation accounting for committee recommendations and institutional needs. -/
def annualRevenueAllocationComplies (c : Context) (allocatedForSchoolYear consideredCommitteeRecommendations equitable reflectsInstitutionNeeds : Prop) : Prop :=
  c.applicableEditionVerified ∧ (allocatedForSchoolYear ∧ consideredCommitteeRecommendations ∧ equitable ∧ reflectsInstitutionNeeds)

/-- Section 275.2. Annual report discloses allocation principles and amount criteria. -/
def annualReportDescribesAllocation (c : Context) (annualReportIncludesObjectivesAndPrinciples includesCriteriaForAmounts : Prop) : Prop :=
  c.applicableEditionVerified ∧ (annualReportIncludesObjectivesAndPrinciples ∧ includesCriteriaForAmounts)

/-- Section 276. Institutional budget takes effect only with centre approval. -/
def institutionBudgetMayTakeEffect (c : Context) (institutionWithinCentreJurisdiction budgetApprovedByCentre : Prop) : Prop :=
  c.applicableEditionVerified ∧ (institutionWithinCentreJurisdiction ∧ budgetApprovedByCentre)

/-- Section 277. Adoption and timely transmission of operating, investment and debt service budget. -/
def centreBudgetSubmissionComplies (c : Context) (nextYearOperatingInvestmentAndDebtServiceBudgetAdopted sentToMinisterByDeadline inRequiredForm : Prop) : Prop :=
  c.applicableEditionVerified ∧ (nextYearOperatingInvestmentAndDebtServiceBudgetAdopted ∧ sentToMinisterByDeadline ∧ inRequiredForm)

/-- Section 278. At least 15 days' public notice of board sitting to study budget. -/
def budgetSittingNoticeComplies (c : Context) (publicNoticeStatesDateTimeAndPlace beforeAdoption : Prop) (daysNotice : Nat) : Prop :=
  c.applicableEditionVerified ∧ (publicNoticeStatesDateTimeAndPlace ∧ beforeAdoption ∧ 15 ≤ daysNotice)

/-- Section 279. Budget expenditure cannot exceed revenue without Minister's authorized exception. -/
def anticipatedSpendingPermitted (c : Context) (expenditures revenues : Nat) (ministerAuthorized conditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (expenditures ≤ revenues ∨ (ministerAuthorized ∧ conditionsMet))

/-- Section 281. Interim monthly expenditure cap of one-twelfth before budget adoption. -/
def interimMonthlySpendingWithinCap (c : Context) (budgetNotAdoptedAtMonthStart : Prop) (previousSchoolYearExpenses monthlyExpenses : Nat) : Prop :=
  c.applicableEditionVerified ∧ (budgetNotAdoptedAtMonthStart ∧ 12 * monthlyExpenses ≤ previousSchoolYearExpenses)

/-- Section 282. Interim reports on ministerial form and dates. -/
def interimFinancialReportSubmittedAsRequired (c : Context) (sentToMinister dateAsDetermined formAsDetermined : Prop) : Prop :=
  c.applicableEditionVerified ∧ (sentToMinister ∧ dateAsDetermined ∧ formAsDetermined)

/-- Section 283. Accounting records meet prescribed manner and form. -/
def accountingRecordsKeptAsRequired (c : Context) (keptInMannerAndFormPrescribedByMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (keptInMannerAndFormPrescribedByMinister)

/-- Section 284. Annual external audit by member of professional accounting order. -/
def externalAuditAppointmentComplies (c : Context) (appointedForFiscalYear memberOfProfessionalAccountingOrder externalAuditReportFiled : Prop) : Prop :=
  c.applicableEditionVerified ∧ (appointedForFiscalYear ∧ memberOfProfessionalAccountingOrder ∧ externalAuditReportFiled)

/-- Section 285. Four disqualification grounds and professional-practice exception for contract connection. -/
def externalAuditorDisqualified (c : Context) (director employee partnerOfDirectorOrEmployee conflictingContractInterestOrBenefit connectionFromProfessionalPractice : Prop) : Prop :=
  c.applicableEditionVerified ∧ (director ∨ employee ∨ partnerOfDirectorOrEmployee ∨ (conflictingContractInterestOrBenefit ∧ ¬ connectionFromProfessionalPractice))

/-- Section 286. Submission at first qualifying sitting and secretary general's fifteen-day public notice. -/
def financialStatementAndAuditTablingComplies (c : Context) (submittedByDirectorGeneral firstBoardSittingAtLeast15DaysAfterReceipt publicNoticeIncludesDateTimePlace : Prop) (noticeDays : Nat) : Prop :=
  c.applicableEditionVerified ∧ (submittedByDirectorGeneral ∧ firstBoardSittingAtLeast15DaysAfterReceipt ∧ publicNoticeIncludesDateTimePlace ∧ 15 ≤ noticeDays)

/-- Section 287. Annual financial summary published a week before sitting. -/
def annualStatementSummaryPublicationTimely (c : Context) (summaryPublishedBeforeSection286Sitting : Prop) (daysBeforeSitting : Nat) : Prop :=
  c.applicableEditionVerified ∧ (summaryPublishedBeforeSection286Sitting ∧ 7 ≤ daysBeforeSitting)

/-- Section 288. Borrowing under ministerial authorization and terms through a lawful method. -/
def schoolCentreBorrowingAuthorized (c : Context) (schoolServiceCentre legalBorrowingMethod ministerAuthorized termsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (schoolServiceCentre ∧ legalBorrowingMethod ∧ ministerAuthorized ∧ termsMet)

/-- Section 289. Dual prior authorization for non-Canadian market or foreign currency borrowing. -/
def foreignMarketOrCurrencyBorrowingAuthorized (c : Context) (foreignMarketOrForeignRepayment priorFinanceAuthorization priorEducationAuthorization : Prop) : Prop :=
  c.applicableEditionVerified ∧ (foreignMarketOrForeignRepayment ∧ priorFinanceAuthorization ∧ priorEducationAuthorization)

/-- Section 290. Government may prescribe content, form and timing of required information. -/
def loanInformationRegulationAuthorized (c : Context) (informationForSection289FirstParagraph definesNatureFormOrTime : Prop) : Prop :=
  c.applicableEditionVerified ∧ (informationForSection289FirstParagraph ∧ definesNatureFormOrTime)

/-- Section 291. Minister authorizes student transport and self-operation or carrier route. -/
def studentTransportationMayBeProvided (c : Context) (ministerAuthorized selfProvides selfProvisionAuthorized contractedCarrier : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerAuthorized ∧ ((selfProvides ∧ selfProvisionAuthorized) ∨ contractedCarrier))

/-- Section 292. Ordinary daily school transport is free. -/
def ordinaryDailyStudentTransportationFree (c : Context) (providedByCentre beforeOrAfterDailyClasses adultEducationUser : Prop) : Prop :=
  c.applicableEditionVerified ∧ (providedByCentre ∧ beforeOrAfterDailyClasses ∧ ¬ adultEducationUser)

/-- Section 293. Adult education users may be charged transportation cost. -/
def adultEducationTransportationCostMayBeCharged (c : Context) (centreProvidesTransportation adultEducationUser : Prop) : Prop :=
  c.applicableEditionVerified ∧ (centreProvidesTransportation ∧ adultEducationUser)

/-- Section 294. Authorized centre may contract to transport students of specified other institutions or centres. -/
def transportationAgreementForOtherStudentsPermitted (c : Context) (centreAuthorizedToTransportOwnStudents qualifyingOtherInstitutionOrCentre : Prop) : Prop :=
  c.applicableEditionVerified ∧ (centreAuthorizedToTransportOwnStudents ∧ qualifyingOtherInstitutionOrCentre)

/-- Section 295. Receiving centre bears costs or government-set proportion net of subsidies. -/
def receivingCentreBearsNetTransportCost (c : Context) (transportProvidedByAnotherCentre receivedTransportation subsidyDeducted costOrGovernmentProportionApplied : Prop) : Prop :=
  c.applicableEditionVerified ∧ (transportProvidedByAnotherCentre ∧ receivedTransportation ∧ subsidyDeducted ∧ costOrGovernmentProportionApplied)

/-- Section 296. Covered institutions bear received transportation costs net of subsidies. -/
def otherInstitutionBearsNetTransportCost (c : Context) (transportProvidedByCentre institutionWithinListedClasses costOfServiceReceivedApplied subsidiesDeductedIfAny : Prop) : Prop :=
  c.applicableEditionVerified ∧ (transportProvidedByCentre ∧ institutionWithinListedClasses ∧ costOfServiceReceivedApplied ∧ subsidiesDeductedIfAny)

/-- Section 297. Lowest admissible public tender or exceptional ministerially authorized alternative. -/
def publicTenderTransportAwardGateSatisfied (c : Context) (lowestAdmissibleTender otherAdmissibleTender exceptionalMinisterialAuthorization attachedConditionsSatisfied : Prop) : Prop :=
  c.applicableEditionVerified ∧ (lowestAdmissibleTender ∨ (otherAdmissibleTender ∧ exceptionalMinisterialAuthorization ∧ attachedConditionsSatisfied))

/-- Section 298. Other riders may fill available seats unless service integrated into regular public transport. -/
def unusedTransportSeatsMayBeOffered (c : Context) (availableSeatsDetermined capacityRemains integratedRegularPublicTransport : Prop) : Prop :=
  c.applicableEditionVerified ∧ (availableSeatsDetermined ∧ capacityRemains ∧ ¬ integratedRegularPublicTransport)

/-- Section 299. Centre may pay transportation costs directly to student irrespective of transportation contract. -/
def studentTransportationDirectPaymentPermitted (c : Context) (coversAllOrPartOfStudentTransportationCost : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coversAllOrPartOfStudentTransportationCost)

/-- Section 300. Annual transportation subsidy rules submitted for Treasury Board approval. -/
def annualTransportSubsidyRulesProcessComplies (c : Context) (ministerEstablishedAnnually submittedForTreasuryBoardApproval : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerEstablishedAnnually ∧ submittedForTreasuryBoardApproval)

/-- Section 301. Minister may withhold or cancel transportation subsidy for specified noncompliance. -/
def transportSubsidyMayBeWithheldOrCancelled (c : Context) (statuteOrSection453Or454RegulationBreached : Prop) : Prop :=
  c.applicableEditionVerified ∧ (statuteOrSection453Or454RegulationBreached)

/-- Section 301.1. Personnel French language duty under specified conditions preserving Indigenous-language use and listed necessity exceptions. -/
def frenchUseDutyForPersonnelApplies (c : Context) (frenchLanguageCentrePersonnel onCoveredEmploymentPremises communicatesWithStudentOrPersonnel otherLanguageRequiredForListedReason usesIndigenousLanguage : Prop) : Prop :=
  c.applicableEditionVerified ∧ (frenchLanguageCentrePersonnel ∧ onCoveredEmploymentPremises ∧ communicatesWithStudentOrPersonnel ∧ ¬ otherLanguageRequiredForListedReason ∧ ¬ usesIndigenousLanguage)

/-- Section 301.2. Mandatory contract clause with personnel or student communication, off-service trigger and statutory language exceptions. -/
def frenchUseClauseAppliesToServiceProvider (c : Context) (qualifyingFrenchLanguageCentreServiceContract worksWithOrRegularlyContactsStudents notCurrentlyProvidingServices onCoveredPremises communicatesWithStudentOrPersonnel otherLanguageRequiredForListedReason usesIndigenousLanguage : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingFrenchLanguageCentreServiceContract ∧ worksWithOrRegularlyContactsStudents ∧ notCurrentlyProvidingServices ∧ onCoveredPremises ∧ communicatesWithStudentOrPersonnel ∧ ¬ otherLanguageRequiredForListedReason ∧ ¬ usesIndigenousLanguage)

/-- Section 302. Standardized assessment as roll assessment multiplied by comparative factor in consistent units. -/
def standardizedAssessmentComputationComplies (c : Context) (assessmentRollValue comparativeFactor standardizedAssessment : Rat) : Prop :=
  c.applicableEditionVerified ∧ (standardizedAssessment = assessmentRollValue * comparativeFactor)

/-- Section 303. Annual school tax base above first $25,000 for taxable immovable. -/
def schoolTaxAssessmentBaseComplies (c : Context) (taxableImmovable : Prop) (adjustedStandardizedAssessment baseDollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (taxableImmovable ∧ baseDollars = adjustedStandardizedAssessment - 25000)

/-- Section 303.1. Uniform annually computed school tax rate. -/
def uniformSchoolTaxRateComplies (c : Context) (sameRateForTaxableImmovables computedAnnuallyUnderSection303_4 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (sameRateForTaxableImmovables ∧ computedAnnuallyUnderSection303_4)

/-- Section 303.2. Certified roll and factor certificate within 15 days after factor communicated. -/
def assessmentRollTransmissionComplies (c : Context) (certifiedCopyAndFactorCertificate sentToCentreWithOverlappingTerritory : Prop) (daysAfterFactorCommunicated : Nat) : Prop :=
  c.applicableEditionVerified ∧ (certifiedCopyAndFactorCertificate ∧ sentToCentreWithOverlappingTerritory ∧ daysAfterFactorCommunicated ≤ 15)

/-- Section 303.3. Centre submits April 1 roll information by May 1 in prescribed form. -/
def taxRateDataSubmissionComplies (c : Context) (sentToMinister prescribedForm basedOnApril1AssessmentRoll byMay1 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (sentToMinister ∧ prescribedForm ∧ basedOnApril1AssessmentRoll ∧ byMay1)

/-- Section 303.4. Local needs net of compensation, April 1 assessment denominator, per-$100 conversion and five-decimal rounding. -/
def taxRateComputationInputsComply (c : Context) (localNeedsComputedUnderRegulation compensationDeducted assessmentAsAtApril1 scaledAndRoundedAsRequired : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localNeedsComputedUnderRegulation ∧ compensationDeducted ∧ assessmentAsAtApril1 ∧ scaledAndRoundedAsRequired)

/-- Section 303.5. Sum of most recent compensation amounts. -/
def totalStandardizingCompensationComplies (c : Context) (latestCentreCompensationAmounts : List Nat) (total : Nat) : Prop :=
  c.applicableEditionVerified ∧ (total = latestCentreCompensationAmounts.sum)

/-- Section 303.6. Applies $0.35 cap in dollars per $100 scaled by 100,000. -/
def schoolTaxRateCapComplies (c : Context) (computedRateScaled appliedRateScaled : Nat) : Prop :=
  c.applicableEditionVerified ∧ (appliedRateScaled = min computedRateScaled 35000)

/-- Section 303.7. June 15 Gazette publication and notice to school centres and Montréal committee. -/
def taxRatePublicationAndNoticeComply (c : Context) (gazettePublication noticeToCentresAndMontrealCommittee byJune15 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (gazettePublication ∧ noticeToCentresAndMontrealCommittee ∧ byJune15)

/-- Section 304. Exclusive collection where owner's children attend one relevant centre. -/
def singleCentreCollectionExclusive (c : Context) (ownsTaxableImmovable childrenAdmittedToOneCentre centreHasTerritorialJurisdiction : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ownsTaxableImmovable ∧ childrenAdmittedToOneCentre ∧ centreHasTerritorialJurisdiction)

end QuebecLaw.PublicEducation.Provisions501To550
