namespace QuebecLaw.QuebecSalesTax.Provisions1221To1360

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- T-0.1, s. 388.3. Section 69 applies with necessary modifications. -/
def compensationImportsSection69 (compensationUnder388_2 : Prop) : Prop :=
  compensationUnder388_2

/-- T-0.1, s. 388.4. Prescribed municipal compensation years. -/
def historicMunicipalityCompensationYears (prescribedMunicipality : Prop) (year : Nat) : Prop :=
  prescribedMunicipality ∧ 2007 ≤ year ∧ year ≤ 2013

/-- T-0.1, s. 389. Prescribed person may calculate enumerated rebates by prescribed rules. -/
def prescribedRebateDetermination (prescribedPerson listedEntitlement appliesPrescribedRules : Prop) : Prop :=
  prescribedPerson ∧ listedEntitlement ∧ appliesPrescribedRules

/-- T-0.1, s. 394. Qualifying use in another selected body’s activities. -/
def otherPublicBodyPrimaryUse (selectedPublicServiceAcquirer propertyOrServiceAcquiredOrBroughtIntoQuebec primarilyForOtherSelectedBodyActivity : Prop) : Prop :=
  selectedPublicServiceAcquirer ∧ propertyOrServiceAcquiredOrBroughtIntoQuebec ∧ primarilyForOtherSelectedBodyActivity

/-- T-0.1, s. 395. Primary use in claimant’s qualifying public service body capacity. -/
def selectedCapacityPrimaryUse (acquiredOrBroughtIntoQuebec primarilyForOwnSelectedBodyCapacity : Prop) : Prop :=
  acquiredOrBroughtIntoQuebec ∧ primarilyForOwnSelectedBodyCapacity

/-- T-0.1, s. 396. Separate rebate application via authorized reporting branch. -/
def authorizedBranchRebateFiling (rebateEntitlement separateActivityBranch authorizationUnder475 : Prop) : Prop :=
  rebateEntitlement ∧ separateActivityBranch ∧ authorizationUnder475

/-- T-0.1, s. 397. Adapts sections 474 and 475 to eligible branch rebate claimants. -/
def separateBranchRebateAuthorization (rebateEntitlement separateActivityBranches no474Application : Prop) : Prop :=
  rebateEntitlement ∧ separateActivityBranches ∧ no474Application

/-- T-0.1, s. 397.1. Qualifying institutional responsibility for substantially all relevant tax deems all relevant tax so incurred. -/
def institutionalTaxResponsibilityDeeming (hospitalAuthorityFacilityOrExternalSupplier substantiallyAllRelevantTaxIncurredInThatCapacity : Prop) : Prop :=
  hospitalAuthorityFacilityOrExternalSupplier ∧ substantiallyAllRelevantTaxIncurredInThatCapacity

/-- T-0.1, s. 397.2. Special institutional rebate calculation threshold. -/
def institutionalSpecialRebateGate (hospitalAuthorityFacilityOperatorOrExternalSupplier particularAmountUnder386_2 : Prop) : Prop :=
  hospitalAuthorityFacilityOperatorOrExternalSupplier ∧ particularAmountUnder386_2

/-- T-0.1, s. 397.2.1. Disallows municipal rebate or refund from qualifying recovery-motivated transactions. -/
def municipalHistoricTaxRecoveryBar (rebatePossibleAfter2013 heldBefore2014 mainReasonRecoverPre2014Tax : Prop) : Prop :=
  rebatePossibleAfter2013 ∧ heldBefore2014 ∧ mainReasonRecoverPre2014Tax

/-- T-0.1, s. 397.3. Identifies covered Royal Canadian Legion entities. -/
def legionEntityDefinition (dominionCommand provincialCommand legionBranch : Prop) : Prop :=
  dominionCommand ∨ provincialCommand ∨ legionBranch

/-- T-0.1, s. 397.4. Tax rebate threshold for qualifying poppy or wreath acquisition or import. -/
def legionPoppyOrWreathRebateGate (legionEntity poppyOrWreathAcquiredOrBroughtIntoQuebec qualifyingTax : Prop) : Prop :=
  legionEntity ∧ poppyOrWreathAcquiredOrBroughtIntoQuebec ∧ qualifyingTax

/-- T-0.1, s. 397.5. Four-year application deadline from claim-period end. -/
def legionRebateDeadlineYears : Nat :=
  4

/-- T-0.1, s. 397.6. One application maximum per Legion claim period. -/
def legionOneApplicationPerPeriod (applications : Nat) : Prop :=
  applications ≤ 1

/-- T-0.1, s. 398. Threshold for charity or public institution export rebate. -/
def charityExportRebateGate (charityOrPublicInstitution supplyRecipient taxPaid takenOrShippedOutsideQuebec : Prop) : Prop :=
  charityOrPublicInstitution ∧ supplyRecipient ∧ taxPaid ∧ takenOrShippedOutsideQuebec

/-- T-0.1, s. 399. Four-year export rebate filing deadline from relevant fiscal-year end. -/
def charityExportFilingDeadlineYears : Nat :=
  4

/-- T-0.1, s. 399.1. Government and designated bodies' tax rebate. -/
def quebecGovernmentRebateGate (governmentDepartmentOrPrescribedMandatary taxPaidOrPayable appliedInMinisterManner : Prop) : Prop :=
  governmentDepartmentOrPrescribedMandatary ∧ taxPaidOrPayable ∧ appliedInMinisterManner

/-- T-0.1, s. 400. Threshold for rebate of amounts paid in error or taken into account. -/
def amountPaidInErrorRebateGate (paidOrAccountedAsCoveredAmount notActuallyPayableOrRemittable : Prop) : Prop :=
  paidOrAccountedAsCoveredAmount ∧ notActuallyPayableOrRemittable

/-- T-0.1, s. 401. Two years from payment or remittance for section 400 claim. -/
def amountPaidInErrorDeadlineYears : Nat :=
  2

/-- T-0.1, s. 402. One section 400 application per calendar month in ordinary cases. -/
def ordinaryMonthlyRebateLimit (applications : Nat) : Prop :=
  applications ≤ 1

/-- T-0.1, s. 402.0.1. Allows qualifying separate-branch section 400 application. -/
def authorizedBranchErrorRebate (section400Entitled separateBranch authorizedSeparateReturns : Prop) : Prop :=
  section400Entitled ∧ separateBranch ∧ authorizedSeparateReturns

/-- T-0.1, s. 402.0.2. Special adapted authorization route for separately operating branches. -/
def errorRebateBranchSpecialAuthorization (section400Entitled separateBranch notAppliedUnder474 : Prop) : Prop :=
  section400Entitled ∧ separateBranch ∧ notAppliedUnder474

/-- T-0.1, s. 402.3. Threshold for used road vehicle valuation rebate. -/
def roadVehicleValueRebateThreshold (coveredUsedVehicle taxPaid qualifyingWrittenEstimate : Prop) : Prop :=
  coveredUsedVehicle ∧ taxPaid ∧ qualifyingWrittenEstimate

/-- T-0.1, s. 402.4. Subtracts recalculated tax from tax paid. -/
def roadVehicleValueRebate (taxPaid recalculatedTax : Int) : Int :=
  taxPaid - recalculatedTax

/-- T-0.1, s. 402.5. Four-year filing period for covered section 402.3 claim. -/
def roadVehicleValueRebateDeadlineYears : Nat :=
  4

/-- T-0.1, s. 402.6. Rebate threshold for accessible door opener and installation. -/
def accessibleDoorEquipmentRebateThreshold (taxPaidOnDoorOpenerAndInstallation intendedForIndividualWithQualifyingPhysicalDisability : Prop) : Prop :=
  taxPaidOnDoorOpenerAndInstallation ∧ intendedForIndividualWithQualifyingPhysicalDisability

/-- T-0.1, s. 402.7. Filing deadline and medical certificate requirement. -/
def doorOpenerRebateClaimGate (filedWithinFourYears medicalCertificate : Prop) : Prop :=
  filedWithinFourYears ∧ medicalCertificate

/-- T-0.1, s. 402.8. Threshold for retail motor vehicle rebate after reduction in consideration. -/
def retailVehicleReducedConsiderationGate (retailVehicleTaxPaidUnder473_1_1 considerationReduced : Prop) : Prop :=
  retailVehicleTaxPaidUnder473_1_1 ∧ considerationReduced

/-- T-0.1, s. 402.9. Threshold for supplier payment or credit of recipient’s vehicle rebate. -/
def supplierCreditsVehicleRebateThreshold (supplierMadeRetailVehicleSupply recipientAssignedRebate : Prop) : Prop :=
  supplierMadeRetailVehicleSupply ∧ recipientAssignedRebate

/-- T-0.1, s. 402.10. Supplier deduction follows application receipt and payment or credit. -/
def supplierVehicleCreditDeductionGate (supplierReceivedApplication paidOrCreditedEligibleRebate : Prop) : Prop :=
  supplierReceivedApplication ∧ paidOrCreditedEligibleRebate

/-- T-0.1, s. 402.11. Trigger for liability after ineligible or excessive assigned rebate. -/
def incorrectVehicleRebateCreditTrigger (supplierPaidOrCreditedUnder402_9 recipientIneligibleOrExcess : Prop) : Prop :=
  supplierPaidOrCreditedUnder402_9 ∧ recipientIneligibleOrExcess

/-- T-0.1, s. 402.12. Rebate for qualifying new vehicle bought via unregistered mandatary and shipped outside Québec. -/
def mandatedNewMotorVehicleRebateGate (newMotorVehicleRetailSale unregisteredMandatary prescribedTermsMet promptlyShippedOutsideQuebec filedWithinTwelveMonths : Prop) : Prop :=
  newMotorVehicleRetailSale ∧ unregisteredMandatary ∧ prescribedTermsMet ∧ promptlyShippedOutsideQuebec ∧ filedWithinTwelveMonths

/-- T-0.1, s. 402.13. Incorporates federal definition of active member. -/
def pensionActiveMemberIncorporation (activeMemberUnderFederal8500_1 : Prop) : Prop :=
  activeMemberUnderFederal8500_1

/-- T-0.1, s. 402.14. Pension rebate less deductions for employer elections. -/
def pensionEntityNetRebate (pensionRebate employerElectionDeductions : Int) : Int :=
  pensionRebate - employerElectionDeductions

/-- T-0.1, s. 402.16. Two-year deadline runs from return due date for registrant or claim-period end otherwise. -/
def pensionClaimAnchorDate (registrant : Bool) (returnDueDate claimPeriodEnd : Nat) : Nat :=
  if registrant then returnDueDate else claimPeriodEnd

/-- T-0.1, s. 402.16.1. Application indicates aggregate of qualifying eligible amounts. -/
def pensionApplicationEligibleAmountTotal (eligibleAmountsExcludingStatutoryExceptions : List Nat) : Nat :=
  eligibleAmountsExcludingStatutoryExceptions.sum

/-- T-0.1, s. 402.16.2. Special rules for qualifying deemed pension tax amounts. -/
def specialPensionEligibleAmountThreshold (eligibleAmount taxDeemedUnderEnumeratedProvision : Prop) : Prop :=
  eligibleAmount ∧ taxDeemedUnderEnumeratedProvision

/-- T-0.1, s. 402.17. One pension rebate application maximum per claim period. -/
def pensionOneApplicationPerClaimPeriod (applications : Nat) : Prop :=
  applications ≤ 1

/-- T-0.1, s. 402.18. First qualifying entity election where every employer is exclusively commercial and federal election is valid. -/
def qualifyingPensionEmployerElectionThreshold (qualifiesOnLastDay jointlyWithAllQualifyingEmployers allExclusiveCommercial validFederal261_01_5Election : Prop) : Prop :=
  qualifiesOnLastDay ∧ jointlyWithAllQualifyingEmployers ∧ allExclusiveCommercial ∧ validFederal261_01_5Election

/-- T-0.1, s. 402.19. Alternate employer election when an employer is not exclusively commercial and federal election is valid. -/
def alternateQualifyingPensionEmployerElectionThreshold (qualifiesOnLastDay jointlyWithAllQualifyingEmployers someNotExclusiveCommercial validFederal261_01_6Election : Prop) : Prop :=
  qualifiesOnLastDay ∧ jointlyWithAllQualifyingEmployers ∧ someNotExclusiveCommercial ∧ validFederal261_01_6Election

/-- T-0.1, s. 402.19.1. Employer deduction gateway for nonqualifying pension entity. -/
def nonqualifyingPensionEmployerElectionThreshold (nonqualifyingOnLastDay jointlyWithAllQualifyingEmployers : Prop) : Prop :=
  nonqualifyingOnLastDay ∧ jointlyWithAllQualifyingEmployers

/-- T-0.1, s. 402.20. All versus substantially-all commercial use for employer status. -/
def commercialEmployerActivityTest (financialInstitutionDuringPeriod allCommercial substantiallyAllCommercial : Prop) : Prop :=
  (financialInstitutionDuringPeriod ∧ allCommercial) ∨ (¬ financialInstitutionDuringPeriod ∧ substantiallyAllCommercial)

/-- T-0.1, s. 402.21. Prescribed form and entity filing for sections 402.18–402.19 elections. -/
def pensionJointElectionFilingGate (prescribedFormAndInformation timelyFilingByPensionEntity : Prop) : Prop :=
  prescribedFormAndInformation ∧ timelyFilingByPensionEntity

/-- T-0.1, s. 402.22. Solidary liability for qualifying improper employer deduction. -/
def pensionEmployerIncorrectDeductionLiability (qualifyingEmployerJointElection deductedUnderCoveredProvision eitherPartyKnewOrOughtKnowIneligibleOrExcess : Prop) : Prop :=
  qualifyingEmployerJointElection ∧ deductedUnderCoveredProvision ∧ eitherPartyKnewOrOughtKnowIneligibleOrExcess

/-- T-0.1, s. 402.23. Financial institution rebate threshold. -/
def financialInstitutionRebateGate (listedParagraph6Or9 notSelectedListed relevantQuebecTaxPayable : Prop) : Prop :=
  listedParagraph6Or9 ∧ notSelectedListed ∧ relevantQuebecTaxPayable

/-- T-0.1, s. 402.24. Timely claim, one-month limit and circumstances for section 402.23 rebate. -/
def financialInstitutionRebateFilingGate (filedWithinOneYear noPriorApplicationSameMonth requiredCircumstances : Prop) : Prop :=
  filedWithinOneYear ∧ noPriorApplicationSameMonth ∧ requiredCircumstances

/-- T-0.1, s. 402.25. Election allowing insurer to pay or credit fund rebates. -/
def insurerSegregatedFundElectionGate (insurerAndOwnFund electedInPrescribedForm : Prop) : Prop :=
  insurerAndOwnFund ∧ electedInPrescribedForm

/-- T-0.1, s. 402.26. Insurer forwards qualifying fund application to Minister with required return. -/
def insurerTransmitsFundApplication (fundSubmittedApplication section402_25ConditionsMet : Prop) : Prop :=
  fundSubmittedApplication ∧ section402_25ConditionsMet

/-- T-0.1, s. 402.27. Knowledge threshold on improper fund rebate credit. -/
def insurerRebateKnowledgeThreshold (insurerDeductedFundRebateUnder455_0_1 knewOrOughtKnowIneligible : Prop) : Prop :=
  insurerDeductedFundRebateUnder455_0_1 ∧ knewOrOughtKnowIneligible

/-- T-0.1, s. 403. General rebate filing and form rule outside excluded subdivisions. -/
def ordinaryRebateApplicationForm (coveredDivisionRebate prescribedFormAndInformation filedAsMinisterPrescribes : Prop) : Prop :=
  coveredDivisionRebate ∧ prescribedFormAndInformation ∧ filedAsMinisterPrescribes

/-- T-0.1, s. 404. Prior repayment bars duplicate rebate to extent covered. -/
def duplicateRecoveryRebateBar (alreadyRebatedRefundedOrRemitted : Prop) : Prop :=
  alreadyRebatedRefundedOrRemitted

/-- T-0.1, s. 404.0.1. Threshold for restricted input-tax rebate rule. -/
def restrictedInputTaxRebateThreshold (registrant unableToIncludeEntireTaxBecause206_1 : Prop) : Prop :=
  registrant ∧ unableToIncludeEntireTaxBecause206_1

/-- T-0.1, s. 404.1. Rebate bar for vehicles acquired only for nongift resale or qualifying long lease. -/
def motorVehicleResaleOrLeaseRebateBar (vehicleAcquiredBySale onlyToResellUnlikeGift onlyToLeaseForAtLeastOneYear : Prop) : Prop :=
  vehicleAcquiredBySale ∧ (onlyToResellUnlikeGift ∨ onlyToLeaseForAtLeastOneYear)

/-- T-0.1, s. 404.2. Bars rebate of qualifying retail vehicle seller payment not payable under section 422, subject to section 402.12. -/
def retailVehicleSupplierTaxRebateBar (taxPaidUnder16ToRetailSeller notPayableUnder422 section402_12Applies : Prop) : Prop :=
  taxPaidUnder16ToRetailSeller ∧ notPayableUnder422 ∧ ¬ section402_12Applies

/-- T-0.1, s. 404.3. Business-use rebate bar for selected listed financial institutions. -/
def listedFinancialInstitutionBusinessRebateBar (selectedListedInstitution qualifyingTax businessUse statutoryException : Prop) : Prop :=
  selectedListedInstitution ∧ qualifyingTax ∧ businessUse ∧ ¬ statutoryException

/-- T-0.1, s. 406.1. Imports section 433.15.1 definitions. -/
def investmentPlanDefinitionsIncorporated (investmentPlanOrManagerTerm : Prop) : Prop :=
  investmentPlanOrManagerTerm

/-- T-0.1, s. 406.2. Manager filing duty gated by operative investment-plan election. -/
def investmentPlanManagerReturnGate (selectedListedInvestmentPlan validJointElectionInEffect : Prop) : Prop :=
  selectedListedInvestmentPlan ∧ validJointElectionInEffect

/-- T-0.1, s. 406.3. Positive amount payable and negative amount rebate magnitude. -/
def investmentPlanAmountTreatment (amount : Int) : Int × Int :=
  (max amount 0, max (-amount) 0)

/-- T-0.1, s. 406.4. Manager return form and filing requirements. -/
def managerReturnFilingGate (prescribedFormAndInformation filedInMinisterManner : Prop) : Prop :=
  prescribedFormAndInformation ∧ filedInMinisterManner

/-- T-0.1, s. 407. Ordinary registration duty with three exceptions. -/
def ordinaryRegistrationRequired (taxableSupplyInQuebec quebecCommercialActivity smallSupplier onlyNonbusinessImmovableSales nonresidentNotDoingBusiness : Prop) : Prop :=
  taxableSupplyInQuebec ∧ quebecCommercialActivity ∧ ¬ smallSupplier ∧ ¬ onlyNonbusinessImmovableSales ∧ ¬ nonresidentNotDoingBusiness

/-- T-0.1, s. 407.1. Small supplier taxi registration override. -/
def taxiSmallSupplierRegistration (smallSupplier taxiBusiness : Prop) : Prop :=
  smallSupplier ∧ taxiBusiness

/-- T-0.1, s. 407.2. Tobacco retailer registration override. -/
def tobaccoRetailRegistration (retailTobaccoSaleActivity : Prop) : Prop :=
  retailTobaccoSaleActivity

/-- T-0.1, s. 407.3. Small supplier alcohol registration subject to event exception. -/
def alcoholSmallSupplierRegistration (smallSupplier suppliesAlcohol qualifyingEventPermitException : Prop) : Prop :=
  smallSupplier ∧ suppliesAlcohol ∧ ¬ qualifyingEventPermitException

/-- T-0.1, s. 407.4. Fuel retail small supplier registration. -/
def fuelSmallSupplierRegistration (smallSupplier retailFuelActivity : Prop) : Prop :=
  smallSupplier ∧ retailFuelActivity

/-- T-0.1, s. 407.5. Threshold for retail tire and road vehicle registration override. -/
def tireAndVehicleRegistrationThreshold (smallSupplierOrCoveredNonresident coveredNewTireOrVehicleSale : Prop) : Prop :=
  smallSupplierOrCoveredNonresident ∧ coveredNewTireOrVehicleSale

/-- T-0.1, s. 407.6. Registration under any of three specified financial institution routes. -/
def selectedListedInstitutionRegistration (selectedListedInstitution federalRegistration activeStandaloneElectionNoGroupElection exitGroupWithStandaloneElection : Prop) : Prop :=
  selectedListedInstitution ∧ (federalRegistration ∨ activeStandaloneElectionNoGroupElection ∨ exitGroupWithStandaloneElection)

/-- T-0.1, s. 407.6.1. Qualifying group registers and members deemed registrants without separate registration. -/
def groupRegistrationAndMemberDeeming (specifiedGroup : Prop) : Prop :=
  specifiedGroup

/-- T-0.1, s. 407.7. Required registration through digital regime cross-reference. -/
def requiredDigitalRegistrationCrossReference (requiredBy477_18_3 : Prop) : Prop :=
  requiredBy477_18_3

/-- T-0.1, s. 408. Federal application triggers corresponding Québec registration obligation. -/
def smallSupplierFederalApplicationEffect (smallSupplier federalSection240_3Application : Prop) : Prop :=
  smallSupplier ∧ federalSection240_3Application

/-- T-0.1, s. 409. Registration threshold for deemed Québec business from covered solicitation. -/
def solicitationDeemedQuebecRegistrationThreshold (coveredSolicitationOfOrders linkedQualifyingSupplies smallSupplier : Prop) : Prop :=
  coveredSolicitationOfOrders ∧ linkedQualifyingSupplies ∧ ¬ smallSupplier

/-- T-0.1, s. 409.1. Canadian non-Québec resident solicitation registration threshold. -/
def canadianNonQuebecSolicitationRegistration (canadianButNonresidentOfQuebec noQuebecBusiness notSmallSupplier coveredBusinessSolicitation : Prop) : Prop :=
  canadianButNonresidentOfQuebec ∧ noQuebecBusiness ∧ notSmallSupplier ∧ coveredBusinessSolicitation

/-- T-0.1, s. 410. Admission suppliers entering Québec must register before first supply absent exception. -/
def admissionEntrantMustRegister (enteredQuebecForTaxableAdmissionSupplies alreadyRegisteredUnderSpecifiedDivision : Prop) : Prop :=
  enteredQuebecForTaxableAdmissionSupplies ∧ ¬ alreadyRegisteredUnderSpecifiedDivision

/-- T-0.1, s. 410.1. Taxi business application lead time. -/
def taxiRegistrationBeforeCommencement (subjectToTaxiRegistration appliesBeforeBusinessStart : Prop) : Prop :=
  subjectToTaxiRegistration ∧ appliesBeforeBusinessStart

/-- T-0.1, s. 411. Necessary status for ordinary voluntary registration. -/
def voluntaryRegistrationThreshold (noIndividualRegistrationDuty noGroupInclusionDuty : Prop) : Prop :=
  noIndividualRegistrationDuty ∧ noGroupInclusionDuty

/-- T-0.1, s. 411.0.1. Special voluntary registration threshold based on agreement. -/
def contractRelatedVoluntaryRegistrationThreshold (canadianNonQuebecResident notRequiredToRegister otherwiseCannotApplyUnder411 qualifyingAgreement : Prop) : Prop :=
  canadianNonQuebecResident ∧ notRequiredToRegister ∧ otherwiseCannotApplyUnder411 ∧ qualifyingAgreement

/-- T-0.1, s. 411.1. Small taxi supplier may request broader commercial registration. -/
def taxiRegistrationExpansionRequest (smallTaxiSupplier filedPrescribedRequest : Prop) : Prop :=
  smallTaxiSupplier ∧ filedPrescribedRequest

/-- T-0.1, s. 412. Required form and manner for registration and group additions. -/
def registrationApplicationFormGate (prescribedFormAndInformation filedInMinisterManner : Prop) : Prop :=
  prescribedFormAndInformation ∧ filedInMinisterManner

/-- T-0.1, s. 415. Application-based registration and number/certificate formalities. -/
def individualRegistrationCertificateGate (personApplies assignedRegistrationNumber writtenCertificate : Prop) : Prop :=
  personApplies ∧ assignedRegistrationNumber ∧ writtenCertificate

/-- T-0.1, s. 415.0.1. Retail tobacco certificate deemed issued per qualifying establishment. -/
def tobaccoCertificateEstablishmentDeeming (tobaccoRetailerCertificate retailerUsesEstablishment : Prop) : Prop :=
  tobaccoRetailerCertificate ∧ retailerUsesEstablishment

/-- T-0.1, s. 415.0.2. Minister can register eligible financial institution group on application. -/
def financialGroupRegistrationGate (appliesToMinister qualifyingSelectedInstitutionGroup : Prop) : Prop :=
  appliesToMinister ∧ qualifyingSelectedInstitutionGroup

/-- T-0.1, s. 415.0.3. Minister may add qualifying institution to group registration. -/
def financialGroupAdditionGate (filedUnder410_1SpecifiedClause selectedListedInstitution : Prop) : Prop :=
  filedUnder410_1SpecifiedClause ∧ selectedListedInstitution

/-- T-0.1, s. 415.0.4. Minister notice of intent to register on grounds of unfulfilled duty. -/
def forcedRegistrationIntentNoticeGate (unregistered reasonableBeliefRequired reasonablyBelievedFailedApplication : Prop) : Prop :=
  unregistered ∧ reasonableBeliefRequired ∧ reasonablyBelievedFailedApplication

/-- T-0.1, s. 415.0.5. Respond to notice by applying or establishing no obligation. -/
def intentNoticeResponseGate (receivedIntentNotice appliedOrEstablishedNoRequirement : Prop) : Prop :=
  receivedIntentNotice ∧ appliedOrEstablishedNoRequirement

/-- T-0.1, s. 415.0.6. Minister may register after 60 days following notice where statutory conditions remain. -/
def ministerRegistrationWithoutApplication (daysAfterNoticeSent : Nat) (notApplied notSatisfiedOfNoDuty : Prop) : Prop :=
  60 < daysAfterNoticeSent ∧ notApplied ∧ notSatisfiedOfNoDuty

/-- T-0.1, s. 415.1. Default taxi registration limited absent broader approval. -/
def ordinaryTaxiRegistrationLimitedScope (smallTaxiSupplier approvalUnder411_1InEffect : Prop) : Prop :=
  smallTaxiSupplier ∧ ¬ approvalUnder411_1InEffect

/-- T-0.1, s. 416. Discretionary cancellation with reasonable written notice and no registration duty. -/
def discretionaryCancellationGate (reasonableWrittenNotice agencySatisfiedRegistrationUnnecessary : Prop) : Prop :=
  reasonableWrittenNotice ∧ agencySatisfiedRegistrationUnnecessary

/-- T-0.1, s. 416.1. Mandatory cancellation branch with federal application exception. -/
def ordinaryMandatoryCancellationGate (reasonableNotice noQuebecDuty noFederal240Registration federalApplicationException : Prop) : Prop :=
  reasonableNotice ∧ noQuebecDuty ∧ noFederal240Registration ∧ ¬ federalApplicationException

/-- T-0.1, s. 416.2. Discretionary group cancellation with reasonable written notice. -/
def financialGroupDiscretionaryCancellationGate (writtenNoticeToGroupManagerAndMembers statutoryGround : Prop) : Prop :=
  writtenNoticeToGroupManagerAndMembers ∧ statutoryGround

/-- T-0.1, s. 416.3. Mandatory group cancellation for enumerated election circumstances. -/
def financialGroupMandatoryCancellationGate (groupElectionUnder470_5 coveredCancellationCircumstance : Prop) : Prop :=
  groupElectionUnder470_5 ∧ coveredCancellationCircumstance

/-- T-0.1, s. 416.4. Discretionary removal of group member on notice. -/
def financialGroupMemberRemovalGate (writtenNoticeToManagerAndMember statutoryGround : Prop) : Prop :=
  writtenNoticeToManagerAndMember ∧ statutoryGround

/-- T-0.1, s. 417. Qualifying small supplier cancellation on request. -/
def smallSupplierCancellationRequestThreshold (smallSupplier outsideMandatoryCategories dulyRequested : Prop) : Prop :=
  smallSupplier ∧ outsideMandatoryCategories ∧ dulyRequested

/-- T-0.1, s. 417.0.1. Historical financial service supplier cancellation request duty. -/
def historicFinancialServiceCancellationRequest (financialServiceSupplierAndRegistrantJan1_2013 notRegisteredUnderSpecifiedFederalDivision : Prop) : Prop :=
  financialServiceSupplierAndRegistrantJan1_2013 ∧ notRegisteredUnderSpecifiedFederalDivision

/-- T-0.1, s. 417.0.2. Historical cancellation duty for specified nonresident registrants. -/
def historicNonresidentCancellationRequest (nonresidentCanadaAndRegistrantJan1_2013 registeredUnder411_0_1 noSpecifiedFederalRegistration : Prop) : Prop :=
  nonresidentCanadaAndRegistrantJan1_2013 ∧ registeredUnder411_0_1 ∧ noSpecifiedFederalRegistration

/-- T-0.1, s. 417.1. Small taxi supplier may request registration limited to taxi activity. -/
def taxiRegistrationVariationThreshold (smallTaxiSupplier prescribedRequestToLimitToTaxi : Prop) : Prop :=
  smallTaxiSupplier ∧ prescribedRequestToLimitToTaxi

/-- T-0.1, s. 417.2. Threshold for direct seller contractor registration cancellation. -/
def directSalesContractorCancellationThreshold (directSellerApprovalInEffect contractorWouldBeSmallSupplierWithoutApproval : Prop) : Prop :=
  directSellerApprovalInEffect ∧ contractorWouldBeSmallSupplierWithoutApproval

/-- T-0.1, s. 417.2.1. Threshold for network representative registration cancellation. -/
def networkRepresentativeCancellationThreshold (networkSellerApprovalInEffect qualifyingSmallSupplierCounterfactual : Prop) : Prop :=
  networkSellerApprovalInEffect ∧ qualifyingSmallSupplierCounterfactual

/-- T-0.1, s. 417.3. Corresponding Québec treatment after federal variation or cancellation request. -/
def federalSmallSupplierCancellationThreshold (smallSupplier federalVariationOrCancellationRequest notOverridden407_2To407_5 : Prop) : Prop :=
  smallSupplier ∧ federalVariationOrCancellationRequest ∧ notOverridden407_2To407_5

/-- T-0.1, s. 418. Written notice of cancellation or variation and effective date. -/
def registrationChangeNoticeDuty (registrationCancelledOrVaried : Prop) : Prop :=
  registrationCancelledOrVaried

/-- T-0.1, s. 418.1. Historical cancellation or variation transition threshold. -/
def historicSmallSupplierRequestThreshold (requestUnder417Or417_1 smallSupplierAugust1_1995 qualifyingRevenueComposition : Prop) : Prop :=
  requestUnder417Or417_1 ∧ smallSupplierAugust1_1995 ∧ qualifyingRevenueComposition

/-- T-0.1, s. 422. Supplier generally collects section 16 tax as Minister’s mandatary. -/
def ordinarySupplierCollectionDuty (taxableSupply taxPayableUnder16 statutoryException : Prop) : Prop :=
  taxableSupply ∧ taxPayableUnder16 ∧ ¬ statutoryException

/-- T-0.1, s. 423. Exception to supplier collection for qualifying immovable sale. -/
def immovableSellerCollectionException (taxableImmovableSale nonPrescribedSupplier qualifyingRecipientOrResidency : Prop) : Prop :=
  taxableImmovableSale ∧ nonPrescribedSupplier ∧ qualifyingRecipientOrResidency

/-- T-0.1, s. 423.1. Nonprescribed seller need not collect QST on taxable emission allowance supply. -/
def emissionAllowanceCollectionException (taxableEmissionAllowanceSupply prescribedSupplier : Prop) : Prop :=
  taxableEmissionAllowanceSupply ∧ ¬ prescribedSupplier

/-- T-0.1, s. 424. Threshold for carrier’s transport declaration rule. -/
def carrierDeclarationThreshold (coveredTransportSupply shipperSuppliedRequiredDeclaration otherStatutoryCondition : Prop) : Prop :=
  coveredTransportSupply ∧ shipperSuppliedRequiredDeclaration ∧ otherStatutoryCondition

/-- T-0.1, s. 424.1. Tax treatment trigger for sale or assignment of supply receivable. -/
def assignedReceivableTaxDeemingGate (taxableSupplyCreatesReceivable debtSoldOrAssigned : Prop) : Prop :=
  taxableSupplyCreatesReceivable ∧ debtSoldOrAssigned

/-- T-0.1, s. 425. Supplier discloses tax in prescribed or transaction documentation. -/
def ordinaryTaxDisclosureDuty (registrant taxableNonzeroSupply collectorDuty : Prop) : Prop :=
  registrant ∧ taxableNonzeroSupply ∧ collectorDuty

/-- T-0.1, s. 425.0.1. Section 425 disclosure exception absent collector obligation. -/
def ordinaryTaxDisclosureException (registrantNotRequiredToCollectTax : Prop) : Prop :=
  registrantNotRequiredToCollectTax

/-- T-0.1, s. 425.1. Retail motor vehicle transaction tax disclosure duty. -/
def vehicleTaxDisclosureGate (registrant retailMotorVehicleSale notSection20_1 : Prop) : Prop :=
  registrant ∧ retailMotorVehicleSale ∧ notSection20_1

/-- T-0.1, s. 425.1.1. Specified supplies require tax disclosure on designated invoice. -/
def specifiedInvoiceDisclosureGate (registrant enumeratedSupply : Prop) : Prop :=
  registrant ∧ enumeratedSupply

/-- T-0.1, s. 425.2. Deficiency payable for omitted or understated vehicle tax; separate 15% penalty. -/
def retailVehicleDisclosureDeficiency (taxPayable taxPaidUnder473_1_1 : Nat) : Nat :=
  taxPayable - taxPaidUnder473_1_1

/-- T-0.1, s. 426. Supplier promptly provides written particulars on request. -/
def supplyParticularsOnRequest (taxableSupply recipientRequestsSubstantiation : Prop) : Prop :=
  taxableSupply ∧ recipientRequestsSubstantiation

/-- T-0.1, s. 427. Threshold for supplier’s recovery action against recipient. -/
def supplierClaimAgainstRecipientGate (taxableSupply obligedToCollect compliantDisclosure accountedOrRemitted : Prop) : Prop :=
  taxableSupply ∧ obligedToCollect ∧ compliantDisclosure ∧ accountedOrRemitted

/-- T-0.1, s. 427.2. Inventory classification for shipping certificate division. -/
def shippingInventoryClassification (corporealMovable acquiredInOrBroughtIntoQuebec ordinarilyForSale : Prop) : Prop :=
  corporealMovable ∧ acquiredInOrBroughtIntoQuebec ∧ ordinarilyForSale

/-- T-0.1, s. 427.3. Application and paired 90% thresholds on statutory expected consideration for shipping certificates. -/
def shippingCertificateAuthorizationThreshold (divisionIRegistrant appliedForAuthorization : Prop) (eligibleAcquisitionConsideration totalAcquisitionConsideration eligibleExportConsideration totalSupplyConsideration : Nat) : Prop :=
  divisionIRegistrant ∧ appliedForAuthorization ∧ 90 * totalAcquisitionConsideration ≤ 100 * eligibleAcquisitionConsideration ∧ 90 * totalSupplyConsideration ≤ 100 * eligibleExportConsideration

/-- T-0.1, s. 427.4. Prescribed form and filing for shipping certificate. -/
def shippingCertificateApplicationForm (prescribedFormAndInformation filedInMinisterManner : Prop) : Prop :=
  prescribedFormAndInformation ∧ filedInMinisterManner

/-- T-0.1, s. 427.5. Written notice contains authorization, effective date, expiry and assigned number. -/
def shippingCertificateWrittenNoticeDuty (ministerAuthorizedRegistrant : Prop) : Prop :=
  ministerAuthorizedRegistrant

/-- T-0.1, s. 427.6. Noncompliance ground for Minister to revoke shipping certificate authorization. -/
def shippingCertificateBreachRevocationGround (breachedAuthorizationConditionOrTitle : Prop) : Prop :=
  breachedAuthorizationConditionOrTitle

/-- T-0.1, s. 427.7. Exact cross-multiplication of ratios for deemed revocation. -/
def shippingCertificateFractionRevocation (aAmount bAmount cAmount dAmount : Nat) : Prop :=
  0 < bAmount ∧ 0 < dAmount ∧ cAmount * bAmount < aAmount * dAmount

/-- T-0.1, s. 427.8. Earlier of revocation or three-year expiry. -/
def shippingAuthorizationExpiry (revocationEffective threeYearExpiry : Nat) : Nat :=
  min revocationEffective threeYearExpiry

/-- T-0.1, s. 427.9. Two-year minimum before reauthorization on breach revocation. -/
def shippingBreachReauthorizationWaitYears : Nat :=
  2

/-- T-0.1, s. 428. Net tax is signed difference of statutory additions and deductions. -/
def netTaxAmount (additions deductions : Int) : Int :=
  additions - deductions

/-- T-0.1, s. 429. No repeat inclusion in net tax A to the extent previously included. -/
def excludePriorNetTaxAddition (alreadyIncludedInEarlierA : Prop) : Prop :=
  alreadyIncludedInEarlierA

/-- T-0.1, s. 430. No double counting in net tax B. -/
def excludePriorInputTaxDeduction (alreadyClaimedOrIncludedInEarlierB : Prop) : Prop :=
  alreadyClaimedOrIncludedInEarlierB

/-- T-0.1, s. 430.1. Allows subsequent deduction after missing documentation, subject to reporting rule. -/
def lateSupportedInputTaxAmountGate (priorIneligibilitySolelySection201ProofLate section430_2Satisfied : Prop) : Prop :=
  priorIneligibilitySolelySection201ProofLate ∧ section430_2Satisfied

/-- T-0.1, s. 430.2. Written prior-period error report due by current filing date. -/
def priorInputTaxErrorReportingDuty (currentReturnClaimsAmount priorAmountNotDisallowed : Prop) : Prop :=
  currentReturnClaimsAmount ∧ priorAmountNotDisallowed

/-- T-0.1, s. 425.2. Exact penalty relation before applicable currency rounding. -/
def retailVehicleDisclosurePenalty (taxDeficiency penalty : Nat) : Prop :=
  100 * penalty = 15 * taxDeficiency

end QuebecLaw.QuebecSalesTax.Provisions1221To1360
