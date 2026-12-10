namespace QuebecLaw.QuebecSalesTax.Provisions691To810

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- T-0.1, s. 289.12. Revocation after the notice period, effective on a permitted fiscal-year start. -/
def pensionEmployerRevocationGate (daysSinceNoticeSent : Nat) (ministerNotSatisfiedAccountingCompliant firstFiscalDay notBeforeIntentDate : Prop) : Prop :=
  60 < daysSinceNoticeSent ∧ ministerNotSatisfiedAccountingCompliant ∧ firstFiscalDay ∧ notBeforeIntentDate

/-- T-0.1, s. 289.13. Three classes of excluded amount for master pension entity. -/
def excludedMasterPensionTax (ordinaryDeemedPaid entitledSpecifiedRebate qualifyingResidentialRebate : Prop) : Prop :=
  ordinaryDeemedPaid ∨ entitledSpecifiedRebate ∨ qualifyingResidentialRebate

/-- T-0.1, s. 289.14. Designation for sole entity or effective election among multiple entities. -/
def pensionEntityDesignation (soleEntity multiEntityWithEffectiveJointElection : Prop) : Prop :=
  soleEntity ∨ multiEntityWithEffectiveJointElection

/-- T-0.1, s. 289.15. Threshold for allocating master pension entity tax for rebate purposes. -/
def masterPensionAllocationGate (taxPayableOrPaidWithoutDue masterPensionEntity notExcluded : Prop) : Prop :=
  taxPayableOrPaidWithoutDue ∧ masterPensionEntity ∧ notExcluded

/-- T-0.1, s. 289.15.1. Payment date replaces original tax-payable date under three late-payment conditions. -/
def masterPensionLatePaymentDeeming (notChargedWithinTwoYears writtenSupplierAssessmentDisclosure paidAfterTwoYears : Prop) : Prop :=
  notChargedWithinTwoYears ∧ writtenSupplierAssessmentDisclosure ∧ paidAfterTwoYears

/-- T-0.1, s. 289.16. Joint designation election where at least two pension entities exist. -/
def masterPensionJointElection (masterAndEntityJointlyElected prescribedFiling : Prop) (entityCount : Nat) : Prop :=
  2 ≤ entityCount ∧ masterAndEntityJointlyElected ∧ prescribedFiling

/-- T-0.1, s. 289.17. Earliest expiry among four supplied dates. -/
def ordinaryElectionExpiryMin (masterEnds entityEnds replacementEffective revocationDate : Nat) : Nat :=
  min (min masterEnds entityEnds) (min replacementEffective revocationDate)

/-- T-0.1, s. 289.18. Voluntary joint revocation gate. -/
def jointPensionElectionRevocation (jointRevocation prescribedFormAndInformation specifiedEffectiveDate : Prop) : Prop :=
  jointRevocation ∧ prescribedFormAndInformation ∧ specifiedEffectiveDate

/-- T-0.1, s. 290. Threshold for taxable benefits supplied to individuals or related persons. -/
def taxableBenefitSupplyThreshold (registrant taxableNonzeroSupply eligibleIndividualOrRelatedRecipient coveredBenefitAmount : Prop) : Prop :=
  registrant ∧ taxableNonzeroSupply ∧ eligibleIndividualOrRelatedRecipient ∧ coveredBenefitAmount

/-- T-0.1, s. 292. One exception branch to section 290(1)(2). -/
def aircraftOrVehicleBenefitExceptionGate (registrantIndividualOrPartnership ownPassengerVehicleOrAircraft qualifiedUse : Prop) : Prop :=
  registrantIndividualOrPartnership ∧ ownPassengerVehicleOrAircraft ∧ qualifiedUse

/-- T-0.1, s. 293. Threshold for restriction on input tax refund for noncommercial lease. -/
def vehicleLeaseRestrictionGate (registrantNotFinancialInstitution qualifiedVehicleOrAircraftLease notPrimarilyCommercial : Prop) : Prop :=
  registrantNotFinancialInstitution ∧ qualifiedVehicleOrAircraftLease ∧ notPrimarilyCommercial

/-- T-0.1, s. 294. Four-quarter small-supplier thresholds with statutory gaming adjustment. -/
def fourQuarterSmallSupplierThreshold (consideration gamingAdjustments : Nat) (publicServiceBody : Bool) : Prop :=
  consideration ≤ gamingAdjustments + (if publicServiceBody then 50000 else 30000)

/-- T-0.1, s. 295. Current-quarter rule triggered when statutory threshold exceeded. -/
def currentQuarterSmallSupplierThresholdExceeded (consideration gamingAdjustments : Nat) (publicServiceBody : Bool) : Prop :=
  gamingAdjustments + (if publicServiceBody then 50000 else 30000) < consideration

/-- T-0.1, s. 296.1. Two exclusions from section 294. -/
def ordinarySmallSupplierExclusion (registeredUnderVIII_1 coveredNonresidentAdmissions : Prop) : Prop :=
  registeredUnderVIII_1 ∨ coveredNonresidentAdmissions

/-- T-0.1, s. 297. Association at particular time defines associate for sections 294–295. -/
def associateForSmallSupplier (associatedAtRelevantTime : Prop) : Prop :=
  associatedAtRelevantTime

/-- T-0.1, s. 297.0.1. Gross revenue net of statutory reductions for charity small-supplier rule. -/
def charityGrossRevenue (statutoryGross statutoryReductions : Int) : Int :=
  statutoryGross - statutoryReductions

/-- T-0.1, s. 297.0.2. Charity/public institution gross-revenue computation over applicable fiscal years. -/
def charitySmallSupplierRevenueThreshold (qualifyingCharityOrPublicInstitution firstFiscalYear secondFiscalYear : Prop) (previousYearRevenue twoYearsAgoRevenue : Nat) : Prop :=
  qualifyingCharityOrPublicInstitution ∧ (firstFiscalYear ∨ (secondFiscalYear ∧ previousYearRevenue ≤ 250000) ∨ (¬ firstFiscalYear ∧ ¬ secondFiscalYear ∧ (previousYearRevenue ≤ 250000 ∨ twoYearsAgoRevenue ≤ 250000)))

/-- T-0.1, s. 297.0.2.1. Trigger for linked Québec election where specified federal group election exists. -/
def closelyRelatedGroupElectionThreshold (sameGroup listedFinancialInstitutionInGroup validFederalJointElection : Prop) : Prop :=
  sameGroup ∧ listedFinancialInstitutionInGroup ∧ validFederalJointElection

/-- T-0.1, s. 297.0.2.2. Joint-venture property or services may be excluded from the group election. -/
def jointVentureGroupElectionExclusion (propertyOrServicesInJointVenture qualifyingVentureCondition : Prop) : Prop :=
  propertyOrServicesInJointVenture ∧ qualifyingVentureCondition

/-- T-0.1, s. 297.0.2.3. Québec period starts January 1, 2013 or later federal election date. -/
def groupElectionStart (federalElectionEffectiveDate : Nat) : Nat :=
  max 20130101 federalElectionEffectiveDate

/-- T-0.1, s. 297.0.2.4. Credit unions deemed members of same closely related group. -/
def creditUnionsDeemedCloselyRelated (firstIsCreditUnion secondIsCreditUnion : Prop) : Prop :=
  firstIsCreditUnion ∧ secondIsCreditUnion

/-- T-0.1, s. 297.0.2.5. Mutual insurance group members deemed closely related. -/
def mutualInsurersDeemedCloselyRelated (sameMutualInsuranceGroup : Prop) : Prop :=
  sameMutualInsuranceGroup

/-- T-0.1, s. 297.0.2.6. Electing group corporation deemed a financial institution throughout effective period. -/
def groupMemberDeemedFinancialInstitution (memberMadeRequiredElection electionInEffect : Prop) : Prop :=
  memberMadeRequiredElection ∧ electionInEffect

/-- T-0.1, s. 297.0.3. Network commission classification threshold. -/
def networkCommissionThreshold (payableByPersonToOwnSalesRepresentative underQualifyingArrangement : Prop) : Prop :=
  payableByPersonToOwnSalesRepresentative ∧ underQualifyingArrangement

/-- T-0.1, s. 297.0.4. Consideration threshold for qualifying network seller fiscal year. -/
def qualifyingNetworkSellerThreshold (considerationSubstantiallyFromRequiredSupplies otherStatutoryConditions : Prop) : Prop :=
  considerationSubstantiallyFromRequiredSupplies ∧ otherStatutoryConditions

/-- T-0.1, s. 297.0.5. Applications for network regime begin on first day of fiscal year. -/
def networkApplicationThreshold (prescribedFormAndInformation qualifyingFirstFiscalDay : Prop) : Prop :=
  prescribedFormAndInformation ∧ qualifyingFirstFiscalDay

/-- T-0.1, s. 297.0.6. Joint election gate for network seller and representative. -/
def networkRepresentativeJointElection (coveredApplicantOrApprovedNetworkSeller itsRepresentative prescribedJointElection : Prop) : Prop :=
  coveredApplicantOrApprovedNetworkSeller ∧ itsRepresentative ∧ prescribedJointElection

/-- T-0.1, s. 297.0.7. Minister may approve or refuse and must notify in writing. -/
def networkApplicationNotice (applicationUnder297_0_5 : Prop) : Prop :=
  applicationUnder297_0_5

/-- T-0.1, s. 297.0.8. Network seller must maintain satisfactory evidence of joint elections. -/
def networkElectionEvidenceDuty (networkSeller : Prop) : Prop :=
  networkSeller

/-- T-0.1, s. 297.0.9. Qualifying Québec service for network commission deemed not supplied. -/
def networkCommissionSupplyDisregarded (approvalInEffect payableNetworkCommission qualifyingNonzeroQuebecService : Prop) : Prop :=
  approvalInEffect ∧ payableNetworkCommission ∧ qualifyingNonzeroQuebecService

/-- T-0.1, s. 297.0.10. Approved network sales aid supply deemed not supplied. -/
def networkSalesAidSupplyDisregarded (approvalInEffect taxableQuebecSaleOfSalesAid toSameNetworkRepresentative : Prop) : Prop :=
  approvalInEffect ∧ taxableQuebecSaleOfSalesAid ∧ toSameNetworkRepresentative

/-- T-0.1, s. 297.0.11. Covered host service deemed not supplied or consideration. -/
def hostServiceDisregarded (approvalInEffect propertySuppliedForHosting eligiblePromotionalEvent : Prop) : Prop :=
  approvalInEffect ∧ propertySuppliedForHosting ∧ eligiblePromotionalEvent

/-- T-0.1, s. 297.0.12. Prompt notice to representative upon refusal. -/
def refusalNotifyRepresentative (ministerNotifiedRefusal jointElectionWithRepresentative : Prop) : Prop :=
  ministerNotifiedRefusal ∧ jointElectionWithRepresentative

/-- T-0.1, s. 297.0.13. Voluntary agency revocation at fiscal-year start with advance notice. -/
def networkApprovalRevocationGate (notifiedBeforeFiscalFirstDay enumeratedGround : Prop) : Prop :=
  notifiedBeforeFiscalFirstDay ∧ enumeratedGround

/-- T-0.1, s. 297.0.14. Deemed revocation on next fiscal-year start unless qualifying exception. -/
def networkDeemedRevocationGate (approvalInYear commercialExclusivityCeasedOrRegistrationCancelled nextYearRegisteredAndExpectedCommercial : Prop) : Prop :=
  approvalInYear ∧ commercialExclusivityCeasedOrRegistrationCancelled ∧ ¬ nextYearRegisteredAndExpectedCommercial

/-- T-0.1, s. 297.0.15. Subsequent approval cannot take effect earlier than qualifying fiscal-year start at least two years after revocation. -/
def networkReapprovalMinimumPeriod (fiscalFirstDay atLeastTwoYearsSinceRevocation : Prop) : Prop :=
  fiscalFirstDay ∧ atLeastTwoYearsSinceRevocation

/-- T-0.1, s. 297.0.16. Post-revocation commission deemed not supplied under specified ordinary revocation conditions. -/
def unknownRevocationCommissionDeeming (coveredCommission ordinaryRevocationOnly representativeNeitherNotifiedNorAware noTaxChargedOrCollected : Prop) : Prop :=
  coveredCommission ∧ ordinaryRevocationOnly ∧ representativeNeitherNotifiedNorAware ∧ noTaxChargedOrCollected

/-- T-0.1, s. 297.0.17. Different post-revocation commission gate for section 297.0.18 special grounds. -/
def unknownSpecialRevocationCommissionGate (coveredPostRevocationCommission specialRevocationGround representativeNeitherNotifiedNorAware noTaxChargedOrCollected : Prop) : Prop :=
  coveredPostRevocationCommission ∧ specialRevocationGround ∧ representativeNeitherNotifiedNorAware ∧ noTaxChargedOrCollected

/-- T-0.1, s. 297.0.18. Disapplies section 68 for covered post-revocation taxable service. -/
def relatedSupplySection68Disapplied (conditionsUnder297_0_17 : Prop) : Prop :=
  conditionsUnder297_0_17

/-- T-0.1, s. 297.0.19. Covered post-revocation sales aid sale deemed not supplied. -/
def unknownRevocationSalesAidDeeming (eligibleLocalAidSale considerationDueAfterRevocation representativeNeitherNotifiedNorAware noTaxChargedOrCollected : Prop) : Prop :=
  eligibleLocalAidSale ∧ considerationDueAfterRevocation ∧ representativeNeitherNotifiedNorAware ∧ noTaxChargedOrCollected

/-- T-0.1, s. 297.0.20. Threshold for special treatment of approved seller's qualifying inputs. -/
def networkNonselectInputRuleThreshold (registrantNetworkSeller approved acquiredOrImportedNonSelectPropertyOrService : Prop) : Prop :=
  registrantNetworkSeller ∧ approved ∧ acquiredOrImportedNonSelectPropertyOrService

/-- T-0.1, s. 297.0.21. Threshold for appropriation of qualifying property by approved seller. -/
def networkNonselectAppropriationThreshold (registrantNetworkSeller approved acquiredInCommercialActivities : Prop) : Prop :=
  registrantNetworkSeller ∧ approved ∧ acquiredInCommercialActivities

/-- T-0.1, s. 297.0.22. Special rule when a representative ceases registration during approval. -/
def networkRepresentativeDeregistrationThreshold (networkApprovalInEffect representativeCeasesRegistration : Prop) : Prop :=
  networkApprovalInEffect ∧ representativeCeasesRegistration

/-- T-0.1, s. 297.0.23. Section 55 disapplied to covered host supply. -/
def networkHostSection55Disapplied (coveredHostSupplyUnder297_0_11 : Prop) : Prop :=
  coveredHostSupplyUnder297_0_11

/-- T-0.1, s. 297.0.25. Federal approval eliminates application requirement and gives matching approval. -/
def federalNetworkApprovalDeemed (registeredNetworkSeller federalApprovalUnder178_5 : Prop) : Prop :=
  registeredNetworkSeller ∧ federalApprovalUnder178_5

/-- T-0.1, s. 297.1. Direct seller definition. -/
def directSellerDefinition (sellsOwnExclusiveProductsToOwnIndependentSalesContractors : Prop) : Prop :=
  sellsOwnExclusiveProductsToOwnIndependentSalesContractors

/-- T-0.1, s. 297.1.1. Solo application to apply statutory direct selling regime. -/
def registeredDirectSellerApplication (directSeller registrant appliedInPrescribedForm : Prop) : Prop :=
  directSeller ∧ registrant ∧ appliedInPrescribedForm

/-- T-0.1, s. 297.1.2. Joint application for registered direct seller and distributor. -/
def directSellerDistributorJointApplication (directSellerAndItsDistributor bothRegistered prescribedJointApplication : Prop) : Prop :=
  directSellerAndItsDistributor ∧ bothRegistered ∧ prescribedJointApplication

/-- T-0.1, s. 297.1.3. Written approval and notice on direct seller application. -/
def directSellerApprovalNotice (applicationUnder297_1_1 approvedByMinister : Prop) : Prop :=
  applicationUnder297_1_1 ∧ approvedByMinister

/-- T-0.1, s. 297.1.4. Written decision and notification route for joint application. -/
def distributorJointApprovalNotice (applicationUnder297_1_2 approvedByMinister : Prop) : Prop :=
  applicationUnder297_1_2 ∧ approvedByMinister

/-- T-0.1, s. 297.1.5. Distributor’s effective approval can sustain direct seller approval. -/
def associatedApprovalContinuity (sellerApprovalWouldNotOtherwiseApply effectiveDistributorApproval : Prop) : Prop :=
  sellerApprovalWouldNotOtherwiseApply ∧ effectiveDistributorApproval

/-- T-0.1, s. 297.1.6. Revocation gate absent effective distributor approval. -/
def directSellerRevocationGate (noDistributorApproval applicableGround : Prop) : Prop :=
  noDistributorApproval ∧ applicableGround

/-- T-0.1, s. 297.1.7. Two grounds for distributor approval revocation. -/
def distributorRevocationGate (distributorNoncompliance writtenJointRevocationRequest : Prop) : Prop :=
  distributorNoncompliance ∨ writtenJointRevocationRequest

/-- T-0.1, s. 297.1.8. Earliest statutory date of seller approval cessation when dates supplied. -/
def directSellerApprovalEndDate (deregistered lastDistributorApprovalEnds revocationEffective : Nat) : Nat :=
  min deregistered (min lastDistributorApprovalEnds revocationEffective)

/-- T-0.1, s. 297.1.9. Earliest statutory end of distributor approval among supplied dates. -/
def distributorApprovalEndDate (sellerDeregistered distributorDeregistered revocationEffective : Nat) : Nat :=
  min sellerDeregistered (min distributorDeregistered revocationEffective)

/-- T-0.1, s. 297.1.10. Matching Québec approval under qualifying federal direct seller approval. -/
def federalSoloApprovalDeemed (registeredDirectSeller federalSoloApproval : Prop) : Prop :=
  registeredDirectSeller ∧ federalSoloApproval

/-- T-0.1, s. 297.1.11. Matching Québec approval under qualifying federal joint approval. -/
def federalJointApprovalDeemed (registeredSellerAndDistributor federalJointApproval : Prop) : Prop :=
  registeredSellerAndDistributor ∧ federalJointApproval

/-- T-0.1, s. 297.2. Threshold for direct seller tax treatment of qualifying sales. -/
def directSellerExclusiveSupplyThreshold (sellerApprovalInEffect taxableNonzeroQuebecSale qualifyingExclusiveProductSupply : Prop) : Prop :=
  sellerApprovalInEffect ∧ taxableNonzeroQuebecSale ∧ qualifyingExclusiveProductSupply

/-- T-0.1, s. 297.5. Threshold for statutory treatment of contractor’s covered sale. -/
def contractorExclusiveSupplyThreshold (sellerApprovalInEffect particularIndependentContractor coveredSale : Prop) : Prop :=
  sellerApprovalInEffect ∧ particularIndependentContractor ∧ coveredSale

/-- T-0.1, s. 297.6. Threshold for post-sale adjustment when a prior amount entered net tax. -/
def directSellerTaxAdjustmentThreshold (exclusiveProductSupply additionPreviouslyRequiredUnder297_2 : Prop) : Prop :=
  exclusiveProductSupply ∧ additionPreviouslyRequiredUnder297_2

/-- T-0.1, s. 297.7. Temporal gate for direct seller deduction. -/
def directSellerPaidCreditPeriod (qualifyingPaidOrCreditedAmount reportingPeriodOfPaymentOrCredit : Prop) : Prop :=
  qualifyingPaidOrCreditedAmount ∧ reportingPeriodOfPaymentOrCredit

/-- T-0.1, s. 297.7.0.1. Timing and recipient for direct seller bad-debt deduction. -/
def directSellerBadDebtDeductionTiming (qualifyingCreditOrPayment toIndependentContractor inClaimedReportingPeriod : Prop) : Prop :=
  qualifyingCreditOrPayment ∧ toIndependentContractor ∧ inClaimedReportingPeriod

/-- T-0.1, s. 297.7.0.2. Exact recovered-amount addback ratio for prior bad-debt deduction. -/
def directSellerBadDebtRecoveryRatio (addback recovered supplyTax totalWithTax : Nat) : Prop :=
  0 < totalWithTax ∧ addback * totalWithTax = recovered * supplyTax

/-- T-0.1, s. 297.7.1. Threshold for distributor tax treatment of qualifying sales. -/
def distributorExclusiveSaleThreshold (distributorApprovalInEffect taxableNonzeroQuebecSale qualifyingExclusiveProductSupply : Prop) : Prop :=
  distributorApprovalInEffect ∧ taxableNonzeroQuebecSale ∧ qualifyingExclusiveProductSupply

/-- T-0.1, s. 297.7.2. Threshold for approved distributor’s contractor transaction. -/
def distributorContractorSaleThreshold (distributorApprovalInEffect particularIndependentContractor coveredSale : Prop) : Prop :=
  distributorApprovalInEffect ∧ particularIndependentContractor ∧ coveredSale

/-- T-0.1, s. 297.7.3. Threshold for distributor post-sale adjustment after prior addition. -/
def distributorTaxAdjustmentThreshold (exclusiveProductSupply additionPreviouslyRequiredUnder297_7_1 : Prop) : Prop :=
  exclusiveProductSupply ∧ additionPreviouslyRequiredUnder297_7_1

/-- T-0.1, s. 297.7.4. Temporal gate for distributor deduction. -/
def distributorPaidCreditPeriod (qualifyingPaidOrCreditedAmount reportingPeriodOfPaymentOrCredit : Prop) : Prop :=
  qualifyingPaidOrCreditedAmount ∧ reportingPeriodOfPaymentOrCredit

/-- T-0.1, s. 297.7.4.1. Timing and recipient for distributor bad-debt deduction. -/
def distributorBadDebtDeductionTiming (qualifyingCreditOrPayment toIndependentContractor inClaimedReportingPeriod : Prop) : Prop :=
  qualifyingCreditOrPayment ∧ toIndependentContractor ∧ inClaimedReportingPeriod

/-- T-0.1, s. 297.7.4.2. Distributor’s exact proportional bad-debt recovery addback. -/
def distributorBadDebtRecoveryRatio (addback recovered supplyTax totalWithTax : Nat) : Prop :=
  directSellerBadDebtRecoveryRatio addback recovered supplyTax totalWithTax

/-- T-0.1, s. 297.7.5. Post-July 1995 trigger for approved seller's contractor transitional inventory rules. -/
def sellerApprovalEntryDateGate (activationDate : Nat) (qualifiedRegisteredContractor : Prop) : Prop :=
  19950731 < activationDate ∧ qualifiedRegisteredContractor

/-- T-0.1, s. 297.7.6. Distributor deemed sale of inventory just before distributor-only cessation. -/
def distributorOnlyApprovalEndsInventory (distributorApprovalEnds sellerApprovalContinues inventoryExclusiveProduct : Prop) : Prop :=
  distributorApprovalEnds ∧ sellerApprovalContinues ∧ inventoryExclusiveProduct

/-- T-0.1, s. 297.7.7. Deemed inventory receipt immediately after simultaneous cessation. -/
def simultaneousCessationInventory (bothApprovalsEndTogether qualifiedContractor inventoryExclusiveProduct : Prop) : Prop :=
  bothApprovalsEndTogether ∧ qualifiedContractor ∧ inventoryExclusiveProduct

/-- T-0.1, s. 297.7.8. Ordinary seller-only approval cessation triggers contractor inventory deeming. -/
def aloneCessationInventory (sellerApprovalEnds section297_7_7Applies inventoryExclusiveProduct : Prop) : Prop :=
  sellerApprovalEnds ∧ ¬ section297_7_7Applies ∧ inventoryExclusiveProduct

/-- T-0.1, s. 297.10. Deems qualifying approved direct-seller aid sale not a supply. -/
def directSellerAidSaleDisregarded (sellerApprovalInEffect madeBySellerOrContractor taxableQuebecSaleOfOwnAid recipientIndependentContractor : Prop) : Prop :=
  sellerApprovalInEffect ∧ madeBySellerOrContractor ∧ taxableQuebecSaleOfOwnAid ∧ recipientIndependentContractor

/-- T-0.1, s. 297.10.1. Volume payment to covered contractor deemed not consideration for supply. -/
def directSellerVolumePaymentDisregarded (sellerApprovalInEffect qualifyingContractorPayment basedOnVolume productOrAidPrice : Prop) : Prop :=
  sellerApprovalInEffect ∧ qualifyingContractorPayment ∧ basedOnVolume ∧ ¬ productOrAidPrice

/-- T-0.1, s. 297.11. Covered promotional host service deemed neither supplied nor consideration. -/
def directSellerHostServiceDisregarded (sellerApprovalInEffect contractorNotApprovedDistributor propertyGivenForHosting qualifyingPromotionalOccasion : Prop) : Prop :=
  sellerApprovalInEffect ∧ contractorNotApprovedDistributor ∧ propertyGivenForHosting ∧ qualifyingPromotionalOccasion

/-- T-0.1, s. 297.12. Threshold for tax treatment of qualifying acquired or imported inputs. -/
def directSellerNonexclusiveInputThreshold (registeredApprovedSellerOrItsDistributor qualifiesOtherThanExclusiveProduct : Prop) : Prop :=
  registeredApprovedSellerOrItsDistributor ∧ qualifiesOtherThanExclusiveProduct

/-- T-0.1, s. 297.13. Threshold for qualifying appropriation under direct selling rules. -/
def directSellerNonexclusiveAppropriationThreshold (registeredApprovedSellerOrItsDistributor appropriatesQualifiedNonexclusiveProperty : Prop) : Prop :=
  registeredApprovedSellerOrItsDistributor ∧ appropriatesQualifiedNonexclusiveProperty

/-- T-0.1, s. 297.14. Special section 209 exception when independent contractor deregisters. -/
def directContractorDeregistrationGate (sellerApprovalInEffect independentContractorCeasesRegistration : Prop) : Prop :=
  sellerApprovalInEffect ∧ independentContractorCeasesRegistration

/-- T-0.1, s. 297.15. Section 55 exception for specifically referenced direct-seller supplies. -/
def directHostSection55Disapplied (coveredSupplyUnder297_7_297_7_4Or297_11 : Prop) : Prop :=
  coveredSupplyUnder297_7_297_7_4Or297_11

/-- T-0.1, s. 298. Deemed supply of property transferred in qualifying claim settlement. -/
def insurerClaimTransferDeeming (transferredToInsurer inClaimSettlement : Prop) (transferDate : Nat) : Prop :=
  transferredToInsurer ∧ inClaimSettlement ∧ 19920701 < transferDate

/-- T-0.1, s. 299. Ordinary insurer resale gate excludes past sections 300–300.2 events. -/
def insurerSubsequentSupplyGate (priorTransferUnder298 nonexemptSupply priorChangeOfUse : Prop) : Prop :=
  priorTransferUnder298 ∧ nonexemptSupply ∧ ¬ priorChangeOfUse

/-- T-0.1, s. 300. Deemed acquisition or use when insurer starts other use of immovable. -/
def insurerImmovableNonSupplyUse (immovableTransferredUnder298 startsUseOtherwiseThanSupply : Prop) : Prop :=
  immovableTransferredUnder298 ∧ startsUseOtherwiseThanSupply

/-- T-0.1, s. 300.1. Early movable property transition on insurer’s change of use. -/
def insurerEarlyMovableNonSupplyUse (movableTransferredUnder298 startsUseOtherwiseThanSupply : Prop) (transferDate : Nat) : Prop :=
  movableTransferredUnder298 ∧ startsUseOtherwiseThanSupply ∧ transferDate < 19940101

/-- T-0.1, s. 300.2. Later movable property transition on insurer’s change of use. -/
def insurerLaterMovableNonSupplyUse (movableTransferredUnder298 startsUseOtherwiseThanSupply : Prop) (transferDate : Nat) : Prop :=
  movableTransferredUnder298 ∧ startsUseOtherwiseThanSupply ∧ 19940101 ≤ transferDate

/-- T-0.1, s. 301. Threshold for insurer sale input tax rules. -/
def insurerTaxableMovableSaleThreshold (movableTransferredUnder298 qualifyingTaxableSale : Prop) : Prop :=
  movableTransferredUnder298 ∧ qualifyingTaxableSale

/-- T-0.1, s. 301.1. Excludes qualifying outside-Québec or zero-rated insurer supply under age/value limb. -/
def insurerSection301Exception (outsideQuebecOrZeroRated pre1994OrHighValueSpecifiedMovable : Prop) : Prop :=
  outsideQuebecOrZeroRated ∧ pre1994OrHighValueSpecifiedMovable

/-- T-0.1, s. 301.2. Threshold for alternative insurer supply refund rule. -/
def insurerQualifyingLaterSupplyThreshold (movableTransferredUnder298 qualifyingTaxableSupply : Prop) : Prop :=
  movableTransferredUnder298 ∧ qualifyingTaxableSupply

/-- T-0.1, s. 301.3. Parallel outside-Québec or zero-rated insurer exception under age/value limb. -/
def insurerSection301_2Exception (outsideQuebecOrZeroRated pre1994OrHighValueSpecifiedMovable : Prop) : Prop :=
  outsideQuebecOrZeroRated ∧ pre1994OrHighValueSpecifiedMovable

/-- T-0.1, s. 301.4. Surety regime on bonded taxable Québec immovable construction. -/
def constructionSuretyRegimeApplies (performanceBond taxableQuebecImmovableConstruction carriesOutBondObligation entitledContractPayment : Prop) : Prop :=
  performanceBond ∧ taxableQuebecImmovableConstruction ∧ carriesOutBondObligation ∧ entitledContractPayment

/-- T-0.1, s. 301.5. Surety deemed to make taxable Québec construction supply. -/
def suretyTaxableConstructionDeeming (coveredSurety carriesOnParticularConstruction : Prop) : Prop :=
  coveredSurety ∧ carriesOnParticularConstruction

/-- T-0.1, s. 301.6. Threshold for special commercial-use determination of surety inputs. -/
def suretyInputUseThreshold (surety acquiresOrImportsPropertyOrService : Prop) : Prop :=
  surety ∧ acquiresOrImportsPropertyOrService

/-- T-0.1, s. 301.7. Special direct input threshold in deemed surety construction. -/
def directSuretyInputGate (deemedTaxableConstructionSupply acquiredOrImportedForDirectUse : Prop) : Prop :=
  deemedTaxableConstructionSupply ∧ acquiredOrImportedForDirectUse

/-- T-0.1, s. 301.8. Lesser of ordinary refund and positive contract-payment tax excess. -/
def suretyDirectInputRefundCap (ordinaryRefund contractPaymentTax nonPayableInputRefundEquivalent : Nat) : Nat :=
  min ordinaryRefund (contractPaymentTax - nonPayableInputRefundEquivalent)

/-- T-0.1, s. 301.9. Shared construction work input threshold. -/
def sharedConstructionInputThreshold (acquiredOrImportedForExclusiveDirectConstructionUse workIncludesParticularConstruction : Prop) : Prop :=
  acquiredOrImportedForExclusiveDirectConstructionUse ∧ workIncludesParticularConstruction

/-- T-0.1, s. 301.10. Status threshold for special registrant input rule. -/
def ordinaryRegistrantTaxRefundScope (taxBecomesPayableByRegistrant notListedFinancialInstitution notOtherExcludedPerson : Prop) : Prop :=
  taxBecomesPayableByRegistrant ∧ notListedFinancialInstitution ∧ notOtherExcludedPerson

/-- T-0.1, s. 301.10.1. Operating corporation definition combines property-use and relation or control. -/
def operatingCorporationClassification (propertySubstantiallyAllExclusivelyCommercial qualifiedRelationOrControl : Prop) : Prop :=
  propertySubstantiallyAllExclusivelyCommercial ∧ qualifiedRelationOrControl

/-- T-0.1, s. 301.11. Threshold for special parent registrant treatment. -/
def parentRegistrantInputThreshold (parentRegistrantCanadianCorporationPartnershipOrTrust coveredInput : Prop) : Prop :=
  parentRegistrantCanadianCorporationPartnershipOrTrust ∧ coveredInput

/-- T-0.1, s. 301.12. Special use deeming for inputs related to qualifying voting share acquisition. -/
def purchaserShareAcquisitionInputGate (corporateRegistrantResidentCanada relatedToSubstantiallyAllVotingShares acquisitionPeriodCommercialAssets : Prop) : Prop :=
  corporateRegistrantResidentCanada ∧ relatedToSubstantiallyAllVotingShares ∧ acquisitionPeriodCommercialAssets

/-- T-0.1, s. 301.13. Special treatment of intercorporate units and indebtedness for sections 301.11–301.12. -/
def operatingCorpInterestsDeeming (operatingCorporationRelation specifiedUnitsOrDebt : Prop) : Prop :=
  operatingCorporationRelation ∧ specifiedUnitsOrDebt

/-- T-0.1, s. 302. Triggers bankruptcy division on bankruptcy day. -/
def bankruptcyDivisionTrigger (personBecomesBankrupt : Prop) : Prop :=
  personBecomesBankrupt

/-- T-0.1, s. 302.1. Deemed consideration for trustee's service to bankrupt. -/
def trusteeFeeDeemedConsideration (amountDueInTrusteeCapacity : Prop) : Prop :=
  amountDueInTrusteeCapacity

/-- T-0.1, s. 303. Estate deemed neither trust nor succession. -/
def bankruptEstateNotTrustOrSuccession (bankruptEstate : Prop) : Prop :=
  bankruptEstate

/-- T-0.1, s. 304. Bankruptcy order or assignment does not deem these assets transferred to trustee for tax purposes. -/
def bankruptPropertyVestingNotDeemedTransfer (propertyOrMoneyImmediatelyBeforeBankruptcy : Prop) : Prop :=
  propertyOrMoneyImmediatelyBeforeBankruptcy

/-- T-0.1, s. 304.1. Continues registration for bankruptcy-related activities. -/
def bankruptRegistrationContinues (registeredOnBankruptcyDay activityRelatedToBankruptcy : Prop) : Prop :=
  registeredOnBankruptcyDay ∧ activityRelatedToBankruptcy

/-- T-0.1, s. 304.2. Unrelated new activities deemed separate. -/
def postBankruptcySeparateActivities (startedOnOrAfterBankruptcyDay activitiesUnrelated : Prop) : Prop :=
  startedOnOrAfterBankruptcyDay ∧ activitiesUnrelated

/-- T-0.1, s. 305. Otherwise ordinary reporting period dates remain. -/
def ordinaryBankruptcyReportingContinuity (exceptionUnder306Or307 : Prop) : Prop :=
  ¬ exceptionUnder306Or307

/-- T-0.1, s. 306. Existing reporting period ends on bankruptcy day. -/
def bankruptcyPeriodEndsOnEvent (bankruptcyDay : Nat) : Nat :=
  bankruptcyDay

/-- T-0.1, s. 307. Bankruptcy-related reporting period ends on trustee discharge order. -/
def trusteeDischargePeriodEnd (dischargeOrderDay : Nat) : Nat :=
  dischargeOrderDay

/-- T-0.1, s. 309. Scope of post-discharge deeming for trustee-held assets. -/
def absoluteDischargePropertyGate (heldByTrusteeOnAbsoluteDischargeDay : Prop) : Prop :=
  heldByTrusteeOnAbsoluteDischargeDay

/-- T-0.1, s. 310. Division applies when receiver gains specified authority. -/
def receivershipDivisionTrigger (receiverVestedWithCoveredBusinessOrAssetAuthority : Prop) : Prop :=
  receiverVestedWithCoveredBusinessOrAssetAuthority

/-- T-0.1, s. 311. Receiver is deemed mandatary and relevant acts or supplies attributed under provision. -/
def receiverActsAsMandataryGate (receiverActionOrSupply concernsRelevantAssets : Prop) : Prop :=
  receiverActionOrSupply ∧ concernsRelevantAssets

/-- T-0.1, s. 289.15. The factor is supplied as an exact numerator and denominator. -/
def masterPensionDeemedTaxRatio (deemedTax particularTax excludedRecoveries factorNumerator
    factorDenominator : Nat) (statutoryZeroBranch : Bool) : Prop :=
  0 < factorDenominator ∧
  deemedTax * factorDenominator =
    (if statutoryZeroBranch then 0 else particularTax - excludedRecoveries) * factorNumerator

/-- T-0.1, s. 297.0.4(3). A representative-level threshold within the substantial-all test. -/
def networkRepresentativeCommissionLimit (commissionDollars fiscalYearDays : Nat) : Prop :=
  365 * commissionDollars ≤ 30000 * fiscalYearDays

end QuebecLaw.QuebecSalesTax.Provisions691To810
