import Std

namespace QuebecLaw.PrescriptionDrugInsurance.Provisions066To130

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 50. Last supplied address presumed accurate absent receipt of change notice. -/
def lastAddressPresumption (a : Applicability) (eligiblePerson memberProvidedAddress insurerOrAdministratorReceivedChangeNotice : Prop) : Prop :=
  a.verified ∧ (eligiblePerson ∧ memberProvidedAddress ∧ ¬ insurerOrAdministratorReceivedChangeNotice)

/-- Section 51. Medication policy pursues listed objectives subject to available resources. -/
def medicationsPolicyObjectives (a : Applicability) (policyDevelopedByMinister accessObjective optimalUseObjective informationAndTrainingObjective effectiveStrategyObjective : Prop) : Prop :=
  a.verified ∧ (policyDevelopedByMinister ∧ accessObjective ∧ optimalUseObjective ∧ informationAndTrainingObjective ∧ effectiveStrategyObjective)

/-- Section 52. Minister may establish advisory group and designate members. -/
def medicationsAdvisoryGroupPower (a : Applicability) (ministerEstablishesGroup forAdviceOnMedicationsPolicy : Prop) : Prop :=
  a.verified ∧ (ministerEstablishesGroup ∧ forAdviceOnMedicationsPolicy)

/-- Section 52.1. Permits three agreement classes with drug manufacturers. -/
def manufacturerMedicationAgreementPurpose (a : Applicability) (agreementWithManufacturer improvedMedicationUseFunding riskSharingForSpecificMedication compensatoryMeasuresForPriceIncrease : Prop) : Prop :=
  a.verified ∧ (agreementWithManufacturer ∧ (improvedMedicationUseFunding ∨ riskSharingForSpecificMedication ∨ compensatoryMeasuresForPriceIncrease))

/-- Section 57. Board recommends changes to Minister for already-listed medications. -/
def listedMedicationPriceRecommendationDuty (a : Applicability) (listedMedication recommendationConcernsPriceChange : Prop) : Prop :=
  a.verified ∧ (listedMedication ∧ recommendationConcernsPriceChange)

/-- Section 58. Board may request price information from accredited or applicant entities for section 57 purposes. -/
def listedMedicationPriceInformationPower (a : Applicability) (manufacturerOrWholesaler accredited appliedForAccreditation informationConcernsPricesOfOfferedMedication : Prop) : Prop :=
  a.verified ∧ (manufacturerOrWholesaler ∧ (accredited ∨ appliedForAccreditation) ∧ informationConcernsPricesOfOfferedMedication)

/-- Section 60. Ordinary list adoption and periodic update must consider Institute advice and applicable listing agreements. -/
def ordinaryMedicationListConditions (a : Applicability) (ministerActsByRegulation ordinaryListingRoute consideredInstituteRecommendation tookApplicableListingAgreementsIntoAccount : Prop) : Prop :=
  a.verified ∧ (ministerActsByRegulation ∧ ordinaryListingRoute ∧ consideredInstituteRecommendation ∧ tookApplicableListingAgreementsIntoAccount)

/-- Section 60.0.0.1. Minister may tender manufacturer contract for price and listing conditions. -/
def medicationManufacturerTenderPower (a : Applicability) (ministerIssuesTender accreditedManufacturer contractForListingPriceAndTerms : Prop) : Prop :=
  a.verified ∧ (ministerIssuesTender ∧ accreditedManufacturer ∧ contractForListingPriceAndTerms)

/-- Section 60.0.0.2. Qualifying wholesale supply contract is exclusive for supplying owner pharmacists. -/
def medicationWholesalerTenderExclusivity (a : Applicability) (medicationOrSupplyCoveredByManufacturerTenderContract accreditedWholesaler supplyContractAwarded : Prop) : Prop :=
  a.verified ∧ (medicationOrSupplyCoveredByManufacturerTenderContract ∧ accreditedWholesaler ∧ supplyContractAwarded)

/-- Section 60.0.0.3. Provide manufacturer and wholesaler tenders under prescribed conditions and procedure. -/
def medicationTenderRegulatoryConditions (a : Applicability) (manufacturerOrWholesalerTender compliesWithRegulatedTenderConditions : Prop) : Prop :=
  a.verified ∧ (manufacturerOrWholesalerTender ∧ compliesWithRegulatedTenderConditions)

/-- Section 60.0.1. Statutory listed price excludes amounts paid under listing agreement. -/
def listingAgreementPriceIndependence (a : Applicability) (listingAgreementBeforeEntry manufacturerSumsPaid listedPriceReflectsPayment : Prop) : Prop :=
  a.verified ∧ (listingAgreementBeforeEntry ∧ manufacturerSumsPaid ∧ ¬ listedPriceReflectsPayment)

/-- Section 60.0.2. Temporary exclusion does not apply where authorization accepted before publication. -/
def listingNegotiationExclusionPriorAuthorizationException (a : Applicability) (authorizationAcceptedDay noticePublishedDay : Nat) (temporaryListingNegotiationExclusion : Prop) : Prop :=
  a.verified ∧ (temporaryListingNegotiationExclusion ∧ authorizationAcceptedDay < noticePublishedDay)

/-- Section 60.0.3. Annual aggregate sum reported only if at least three agreements with different manufacturers were in force. -/
def listingAgreementAnnualTotalPublicationThreshold (a : Applicability) (differentManufacturers : Nat) (qualifyingAgreementsInForceDuringFiscalYear : Prop) : Prop :=
  a.verified ∧ (qualifyingAgreementsInForceDuringFiscalYear ∧ 3 ≤ differentManufacturers)

/-- Section 60.0.4. Minister may suspend or end coverage or omit re-entry for specified noncompliance. -/
def coverageSuspensionForManufacturerNoncompliance (a : Applicability) (manufacturersMedicationOrSupply breachOfPrescribedCondition breachOfListingAgreement breachOfTenderContract : Prop) : Prop :=
  a.verified ∧ (manufacturersMedicationOrSupply ∧ (breachOfPrescribedCondition ∨ breachOfListingAgreement ∨ breachOfTenderContract))

/-- Section 60.0.5. Scarcity and serious shortage risk can trigger published procurement-rule suspension. -/
def shortageProcurementSuspensionPower (a : Applicability) (medicationListed ministerFindsStockScarce ministerFindsSeriousShortageRisk websiteNoticePosted : Prop) : Prop :=
  a.verified ∧ (medicationListed ∧ ministerFindsStockScarce ∧ ministerFindsSeriousShortageRisk ∧ websiteNoticePosted)

/-- Section 60.0.6. Provide requested stock/back-order information within 24 hours in requested format. -/
def stockInformationRequestDeadline (a : Applicability) (requestHour responseHour : Nat) (manufacturerOrWholesaler requestedByMinister inRequestedFormat : Prop) : Prop :=
  a.verified ∧ (manufacturerOrWholesaler ∧ requestedByMinister ∧ inRequestedFormat ∧ requestHour ≤ responseHour ∧ responseHour ≤ requestHour + 24)

/-- Section 60.1. CEO or substitute may temporarily authorize an alternative on notice of stockout. -/
def outOfStockAlternativeAuthorization (a : Applicability) (boardInformedOfListedMedicationStockout authorizedByCEO authorizedByDesigneeInCEOAbsence : Prop) : Prop :=
  a.verified ∧ (boardInformedOfListedMedicationStockout ∧ (authorizedByCEO ∨ authorizedByDesigneeInCEOAbsence))

/-- Section 60.2. Board must correct list and set effective date on specified changes or errors. -/
def medicationListCorrectionDuty (a : Applicability) (boardInformedOfPriceDrop informedOfListedIdentifierOrClassificationChange observedClericalOrFormError : Prop) : Prop :=
  a.verified ∧ (boardInformedOfPriceDrop ∨ informedOfListedIdentifierOrClassificationChange ∨ observedClericalOrFormError)

/-- Section 60.3. Annual publication before April 1 must include list website. -/
def annualMedicationListGazetteNoticeDeadline (a : Applicability) (publicationDay aprilFirst : Nat) (gazettePart2Notice includesListWebAddress : Prop) : Prop :=
  a.verified ∧ (gazettePart2Notice ∧ includesListWebAddress ∧ publicationDay < aprilFirst)

/-- Section 60.4. Statutory fee bar subject to specified regulation or agreement exception. -/
def coverageApplicationFeeProhibition (a : Applicability) (chargesOrReceivesFeeForCoveredMedicationAuthorizationApplication prescribedException agreementException : Prop) : Prop :=
  a.verified ∧ (chargesOrReceivesFeeForCoveredMedicationAuthorizationApplication ∧ ¬ prescribedException ∧ ¬ agreementException)

/-- Section 62. Minister may accredit qualifying entities for list purposes. -/
def manufacturerOrWholesalerAccreditationPower (a : Applicability) (manufacturerOrWholesaler regulatoryConditionsSatisfied ministerConsidersAccreditationAdvisable : Prop) : Prop :=
  a.verified ∧ (manufacturerOrWholesaler ∧ regulatoryConditionsSatisfied ∧ ministerConsidersAccreditationAdvisable)

/-- Section 62.1. Industry rules require agreed mechanics and dispute resolution. -/
def commercialPracticesRulesContents (a : Applicability) (manufacturerAndWholesalerRules mutuallyAgreedAdministration includesDisputeResolution : Prop) : Prop :=
  a.verified ∧ (manufacturerAndWholesalerRules ∧ mutuallyAgreedAdministration ∧ includesDisputeResolution)

/-- Section 63. Temporary withdrawal requires Board recommendation and regulatory noncompliance. -/
def temporaryAccreditationWithdrawalGate (a : Applicability) (boardRecommends eligibleManufacturerOrWholesaler failsRegulatoryConditionsOrCommitments : Prop) : Prop :=
  a.verified ∧ (boardRecommends ∧ eligibleManufacturerOrWholesaler ∧ failsRegulatoryConditionsOrCommitments)

/-- Section 64. Pay qualifying price differences and expenses before temporary withdrawal ends. -/
def temporaryWithdrawalRepaymentDeadline (a : Applicability) (repaymentDay withdrawalEndDay : Nat) (withdrawalUnder63 requiredRepaymentMade : Prop) : Prop :=
  a.verified ∧ (withdrawalUnder63 ∧ requiredRepaymentMade ∧ repaymentDay < withdrawalEndDay)

/-- Section 65. Permanent withdrawal may follow two temporary withdrawals within five years and renewed noncompliance. -/
def permanentWithdrawalRecurrenceGate (a : Applicability) (previousTemporaryWithdrawalsInFiveYears : Nat) (boardRecommends renewedFailureToComply : Prop) : Prop :=
  a.verified ∧ (2 ≤ previousTemporaryWithdrawalsInFiveYears ∧ boardRecommends ∧ renewedFailureToComply)

/-- Section 66. Permanent withdrawal does not bar application, but renewed recognition requires compliance and prior repayment. -/
def withdrawnAccreditationReapplicationConditions (a : Applicability) (permanentlyWithdrawn appliedAgain prescribedConditionsSatisfied requiredRepaymentBeforeRecognition : Prop) : Prop :=
  a.verified ∧ (permanentlyWithdrawn ∧ appliedAgain ∧ prescribedConditionsSatisfied ∧ requiredRepaymentBeforeRecognition)

/-- Section 67. At least thirty days’ prior notice of alleged acts before withdrawal. -/
def accreditationWithdrawalPriorNotice (a : Applicability) (noticeDay decisionDay : Nat) (noticeAllegedActs : Prop) : Prop :=
  a.verified ∧ (noticeAllegedActs ∧ noticeDay + 30 ≤ decisionDay)

/-- Section 68. Contestation within sixty days of notification. -/
def accreditationWithdrawalContestDeadline (a : Applicability) (notificationDay contestDay : Nat) (withdrawalUnder63Or65 : Prop) : Prop :=
  a.verified ∧ (withdrawalUnder63Or65 ∧ notificationDay ≤ contestDay ∧ contestDay ≤ notificationDay + 60)

/-- Section 69. Withdrawal effective and temporary period counted from Gazette notice. -/
def accreditationWithdrawalEffectivePublication (a : Applicability) (gazettePublicationDay effectiveDay : Nat) (noticeContainsWithdrawalDecision : Prop) : Prop :=
  a.verified ∧ (noticeContainsWithdrawalDecision ∧ effectiveDay = gazettePublicationDay)

/-- Section 70. Publication barred before contest period expires or, if contested, until tribunal decides. -/
def withdrawalNoticePublicationPrerequisites (a : Applicability) (appealWindowExpired decisionContested tribunalDecided : Prop) : Prop :=
  a.verified ∧ (appealWindowExpired ∧ (¬ decisionContested ∨ tribunalDecided))

/-- Section 70.0.1. Regulatory monetary administrative penalty maximum $2,500. -/
def manufacturerOrWholesalerPenaltyCap (a : Applicability) (penalty : Nat) (statutoryNoncompliance amountPrescribedByRegulation : Prop) : Prop :=
  a.verified ∧ (statutoryNoncompliance ∧ amountPrescribedByRegulation ∧ penalty ≤ 2500)

/-- Section 70.0.2. Apply incorporated Health Insurance Act procedures to decision with necessary adaptations. -/
def penaltyProcedureImportedRules (a : Applicability) (decisionUnder70_0_1 proceduralRuleFromHealthInsuranceAct22_2Or22_3 : Prop) : Prop :=
  a.verified ∧ (decisionUnder70_0_1 ∧ proceduralRuleFromHealthInsuranceAct22_2Or22_3)

/-- Section 70.1. Covered insurer/administrator sends Board complete current contract or plan list. -/
def groupInsurancePlanInventoryDisclosure (a : Applicability) (groupInsurer employeeBenefitAdministrator providedFullCurrentContractOrPlanList : Prop) : Prop :=
  a.verified ∧ ((groupInsurer ∨ employeeBenefitAdministrator) ∧ providedFullCurrentContractOrPlanList)

/-- Section 70.2. Covered amendment transferring eligible people to public plan requires Board notification. -/
def publicPlanTransferAmendmentNotice (a : Applicability) (groupInsurerOrAdministrator contractOrPlanAmendment causesEligibleMembersTransferToPublicPlan : Prop) : Prop :=
  a.verified ∧ (groupInsurerOrAdministrator ∧ contractOrPlanAmendment ∧ causesEligibleMembersTransferToPublicPlan)

/-- Section 70.3. Board may require current group insurance or employee plan and explanatory records. -/
def groupInsuranceRecordsProductionPower (a : Applicability) (regulatedInsurerRepresentativeOrAdministrator requestForCurrentContractsPlansOrRelevantExplanations : Prop) : Prop :=
  a.verified ∧ (regulatedInsurerRepresentativeOrAdministrator ∧ requestForCurrentContractsPlansOrRelevantExplanations)

/-- Section 78. Government may regulate equivalent-coverage classes after Board consultation. -/
def equivalentCoverageRegulationGate (a : Applicability) (governmentMadeRegulation consultedBoard determinesClassesWithEquivalentCoverage : Prop) : Prop :=
  a.verified ∧ (governmentMadeRegulation ∧ consultedBoard ∧ determinesClassesWithEquivalentCoverage)

/-- Section 80. Minister may set accreditation conditions. -/
def accreditationConditionsRegulation (a : Applicability) (ministerialRegulation establishesManufacturerOrWholesalerAccreditationConditions : Prop) : Prop :=
  a.verified ∧ (ministerialRegulation ∧ establishesManufacturerOrWholesalerAccreditationConditions)

/-- Section 80.1. Bar specified exclusive agreements for listed pharmacy products. -/
def exclusivePharmacySupplyAgreementBar (a : Applicability) (accreditedManufacturer accreditedWholesalerOrIntermediary exclusiveAgreementForSupplyingPharmacy listedMedicationOrSupply : Prop) : Prop :=
  a.verified ∧ (accreditedManufacturer ∧ accreditedWholesalerOrIntermediary ∧ exclusiveAgreementForSupplyingPharmacy ∧ listedMedicationOrSupply)

/-- Section 80.2. Covered price subsidy prohibited except as permitted by regulation. -/
def basicPlanCoveredPriceReimbursementBar (a : Applicability) (accreditedManufacturerWholesalerOrIntermediary paysOrReimbursesCoveredPricePart recipientCoveredByBasicPlan regulatoryAllowance : Prop) : Prop :=
  a.verified ∧ (accreditedManufacturerWholesalerOrIntermediary ∧ paysOrReimbursesCoveredPricePart ∧ recipientCoveredByBasicPlan ∧ ¬ regulatoryAllowance)

/-- Section 80.3. Bars covered parties from transferring listed drug-related benefits to prescribers or covered residence operators/employees. -/
def prescriberAndResidenceBenefitBar (a : Applicability) (regulatedGiver listedBasicPlanMedicationSaleOrPurchase directOrIndirectBenefit recipientPrescriberOrCoveredResidenceOperatorOrEmployee : Prop) : Prop :=
  a.verified ∧ (regulatedGiver ∧ listedBasicPlanMedicationSaleOrPurchase ∧ directOrIndirectBenefit ∧ recipientPrescriberOrCoveredResidenceOperatorOrEmployee)

/-- Section 80.4. Board may seek repayment and consider authorized penalty for qualifying contravention in preceding sixty months. -/
def prohibitedBenefitRecoveryAndPenaltyGate (a : Applicability) (monthsAgo : Nat) (investigated boardBelievesCoveredContravention regulatedManufacturerWholesalerOrIntermediary : Prop) : Prop :=
  a.verified ∧ (investigated ∧ boardBelievesCoveredContravention ∧ regulatedManufacturerWholesalerOrIntermediary ∧ monthsAgo ≤ 60)

/-- Section 80.5. Statutory fine range for listed offences. -/
def pharmacistAndWholesalerOffenceFine (a : Applicability) (fine : Nat) (pharmacistContravenedListedProvision accreditedWholesalerContravened8_1_1ThirdParagraph : Prop) : Prop :=
  a.verified ∧ ((pharmacistContravenedListedProvision ∨ accreditedWholesalerContravened8_1_1ThirdParagraph) ∧ 2500 ≤ fine ∧ fine ≤ 25000)

/-- Section 81. Offence fine range for covered inaccurate statement with unauthorized benefit purpose. -/
def inaccurateStatementOffenceFine (a : Applicability) (fine : Nat) (madeStatementKnewOrShouldKnowWasIncompleteFalseOrMisleading unentitledServiceMedicationPaymentOrReimbursementPurpose : Prop) : Prop :=
  a.verified ∧ (madeStatementKnewOrShouldKnowWasIncompleteFalseOrMisleading ∧ unentitledServiceMedicationPaymentOrReimbursementPurpose ∧ 1000 ≤ fine ∧ fine ≤ 10000)

end QuebecLaw.PrescriptionDrugInsurance.Provisions066To130
