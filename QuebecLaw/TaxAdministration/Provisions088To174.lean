import Std

namespace QuebecLaw.TaxAdministration.Provisions088To174

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 17.4.1. Minister may take listed permit action if public interest requires. -/
def publicInterestPermitAction (a : Applicability) (permitRequiredUnderCoveredLaw publicInterestRequires : Prop) : Prop :=
  a.verified ∧ (permitRequiredUnderCoveredLaw ∧ publicInterestRequires)

/-- Section 17.5. Refusal power where an enumerated eligibility or compliance ground is verified. -/
def refuseRegistrationOrPermit (a : Applicability) (applicationWithinSection statutoryRefusalGround : Prop) : Prop :=
  a.verified ∧ (applicationWithinSection ∧ statutoryRefusalGround)

/-- Section 17.5.1. Registration refusal, suspension or revocation in specified applicant conditions. -/
def registrationActionForApplicantStatus (a : Applicability) (coveredRegistrationCertificate prescribedApplicantConditionAtApplication : Prop) : Prop :=
  a.verified ∧ (coveredRegistrationCertificate ∧ prescribedApplicantConditionAtApplication)

/-- Section 17.6. Minister may take specified action for listed permits or certificates on statutory ground. -/
def listedFiscalPermitAction (a : Applicability) (coveredTobaccoFuelPermitOrCertificate verifiedStatutoryGround : Prop) : Prop :=
  a.verified ∧ (coveredTobaccoFuelPermitOrCertificate ∧ verifiedStatutoryGround)

/-- Section 17.7. Non-renewal served personally or notified by registered mail in sixty days before expiry. -/
def nonRenewalNotice (a : Applicability) (daysBeforeExpiry : Nat)  (registeredMail personalService : Prop) : Prop :=
  a.verified ∧ (0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 60 ∧ (registeredMail ∨ personalService))

/-- Section 17.8. Suspension effective on notification using valid statutory or court-authorized mode. -/
def suspensionEffectiveDate (a : Applicability) (notificationDate effectiveDate : Nat)  (personallyServed registeredMail courtAuthorizedMethod : Prop) : Prop :=
  a.verified ∧ (notificationDate = effectiveDate ∧ (personallyServed ∨ registeredMail ∨ courtAuthorizedMethod))

/-- Section 17.9. Ordinary revocation effective from notification, subject to alternative route. -/
def ordinaryRevocationEffectiveDate (a : Applicability) (notificationDate effectiveDate : Nat)  (exceptionalSuspensionRoute : Prop) : Prop :=
  a.verified ∧ (¬ exceptionalSuspensionRoute ∧ notificationDate = effectiveDate)

/-- Section 17.9.1. Santé Québec notification triggers mandatory suspension for affected establishment. -/
def mandatoryTobaccoSuspension (a : Applicability) (receivedSanteQuebecNotice underTobaccoControl60 concernsRetailEstablishment : Prop) : Prop :=
  a.verified ∧ (receivedSanteQuebecNotice ∧ underTobaccoControl60 ∧ concernsRetailEstablishment)

/-- Section 18. Bar on judicial recourse for authorized or required withholding, deduction or collection. -/
def authorizedCollectionRecourseBar (a : Applicability) (withheldDeductedOrCollected authorizedOrRequiredUnderFiscalLaw : Prop) : Prop :=
  a.verified ∧ (withheldDeductedOrCollected ∧ authorizedOrRequiredUnderFiscalLaw)

/-- Section 18.1. Amount deemed received when withheld under covered law. -/
def withholdingDeemedReceipt (a : Applicability) (deductedOrWithheld underFiscalLawOrSupportAct : Prop) : Prop :=
  a.verified ∧ (deductedOrWithheld ∧ underFiscalLawOrSupportAct)

/-- Section 20. Deemed trust for the State, separate from own assets. -/
def deemedStateTrust (a : Applicability) (deductedWithheldOrCollected underFiscalLaw : Prop) : Prop :=
  a.verified ∧ (deductedWithheldOrCollected ∧ underFiscalLaw)

/-- Section 21. Refund where eligible payment qualifies and applicant complies with time and procedure. -/
def ordinaryRefundApplication (a : Applicability) (paidUnderEligibleFiscalLaw overpaidOrRefundEntitled previouslyAssessed timelyInPrescribedManner : Prop) : Prop :=
  a.verified ∧ (paidUnderEligibleFiscalLaw ∧ overpaidOrRefundEntitled ∧ ¬ previouslyAssessed ∧ timelyInPrescribedManner)

/-- Section 21.0.1. Apply in writing for eligible portions of tax paid in dispute. -/
def repayPaidDisputedTax (a : Applicability) (paidOnSection1203Dispute coveredPortion writtenApplication : Prop) : Prop :=
  a.verified ∧ (paidOnSection1203Dispute ∧ coveredPortion ∧ writtenApplication)

/-- Section 21.1. Objection after expiry of 180 days following application mailing without response. -/
def unansweredRefundObjection (a : Applicability) (daysFromMailing : Nat)  (filedUnder21 noMinisterResponse : Prop) : Prop :=
  a.verified ∧ (filedUnder21 ∧ noMinisterResponse ∧ 180 < daysFromMailing)

/-- Section 23. Liability on failure to collect or withhold duties required by fiscal law. -/
def uncollectedDutyLiability (a : Applicability) (boundToCollectAsMandatary boundToWithhold failedCollection failedWithholding : Prop) : Prop :=
  a.verified ∧ ((boundToCollectAsMandatary ∧ failedCollection) ∨ (boundToWithhold ∧ failedWithholding))

/-- Section 24. Remit amounts to Minister at statutory payment date. -/
def remitAmountsWhenDue (a : Applicability) (deductedWithheldOrCollected underFiscalLaw remittedAtApplicableTime : Prop) : Prop :=
  a.verified ∧ (deductedWithheldOrCollected ∧ underFiscalLaw → remittedAtApplicableTime)

/-- Section 24.0.1. Directors may be liable solidarily for eligible corporate omission and related interest or penalties. -/
def directorSolidaryLiability (a : Applicability) (corporateOmission directorAtOmission verifiedCollectionOrInsolvencyCondition : Prop) : Prop :=
  a.verified ∧ (corporateOmission ∧ directorAtOmission ∧ verifiedCollectionOrInsolvencyCondition)

/-- Section 24.0.2. Section 24.0.1 exceptions for diligence or inability to know. -/
def directorDueDiligenceDefence (a : Applicability) (reasonableCareDispatchSkill couldNotHaveKnown : Prop) : Prop :=
  a.verified ∧ (reasonableCareDispatchSkill ∨ couldNotHaveKnown)

/-- Section 24.0.3. Withholding duties for third-party payment authority on eligible source payments. -/
def paymentAuthorityWithholdingDuty (a : Applicability) (canAuthorizeForAnother paymentSubjectToTaxation1015 withheldRequiredAmount : Prop) : Prop :=
  a.verified ∧ (canAuthorizeForAnother ∧ paymentSubjectToTaxation1015 → withheldRequiredAmount)

/-- Section 24.1. Substitute transferee for transferor upon transfer of eligible debt. -/
def transfereeSubstituted (a : Applicability) (transferredDebt includesUnpaidDuties termsOfFiscalLawVerified : Prop) : Prop :=
  a.verified ∧ (transferredDebt ∧ includesUnpaidDuties ∧ termsOfFiscalLawVerified)

/-- Section 25. Minister determines or redetermines liabilities or refund under fiscal law. -/
def ordinaryAssessmentAuthority (a : Applicability) (determinationOfFiscalDutiesInterestPenaltiesOrRefund byMinister withinApplicableLimit : Prop) : Prop :=
  a.verified ∧ (determinationOfFiscalDutiesInterestPenaltiesOrRefund ∧ byMinister ∧ withinApplicableLimit)

/-- Section 25.1. Specified misrepresentation, fraud, omitted filing or reporting, and waiver grounds for assessment outside ordinary limit. -/
def assessmentAfterOrdinaryLimit (a : Applicability) (negligentOrWilfulMisrepresentation fraud omittedRequiredFilingOrInformation filedValidWaiver : Prop) : Prop :=
  a.verified ∧ (negligentOrWilfulMisrepresentation ∨ fraud ∨ omittedRequiredFilingOrInformation ∨ filedValidWaiver)

/-- Section 25.1.1. Consequential assessment route following specified sales-tax or passenger-transport assessment. -/
def consequentialSalesTaxAssessment (a : Applicability) (priorCoveredAssessment consequentialAdjustmentConditions : Prop) : Prop :=
  a.verified ∧ (priorCoveredAssessment ∧ consequentialAdjustmentConditions)

/-- Section 25.1.2. Suspend ordinary assessment limit while covered formal demand remains unresolved. -/
def assessmentLimitSuspension (a : Applicability) (formalDemandNotified underSection39SecondParagraph concernsTargetPerson endEventOccurred : Prop) : Prop :=
  a.verified ∧ (formalDemandNotified ∧ underSection39SecondParagraph ∧ concernsTargetPerson ∧ ¬ endEventOccurred)

/-- Section 25.2. Late reassessment under 25.1(a) constrained to permitted issues. -/
def lateReassessmentScope (a : Applicability) (afterOrdinaryLimit reliesOn251A withinPermittedIssue : Prop) : Prop :=
  a.verified ∧ (afterOrdinaryLimit ∧ reliesOn251A ∧ withinPermittedIssue)

/-- Section 25.3. No waiver-only reassessment after six-month date following proper revocation. -/
def waiverRevocationLimit (a : Applicability) (allowedOnlyByWaiver properRevocationFiled notAfterSixMonthDate : Prop) : Prop :=
  a.verified ∧ (allowedOnlyByWaiver ∧ properRevocationFiled → notAfterSixMonthDate)

/-- Section 27. Minister’s receipt discharges payer to extent of covered deduction or withholding. -/
def ministerReceiptDischarges (a : Applicability) (ministerReceipt amountDeductedOrWithheld underFiscalLaw : Prop) : Prop :=
  a.verified ∧ (ministerReceipt ∧ amountDeductedOrWithheld ∧ underFiscalLaw)

/-- Section 27.0.1. Outstanding assessed amount payable without delay upon sending notice, subject to statutory limits. -/
def amountDueOnSending (a : Applicability) (assessmentNoticeSent assessedAmountOutstanding : Prop) : Prop :=
  a.verified ∧ (assessmentNoticeSent ∧ assessedAmountOutstanding)

/-- Section 27.1. Minister payment uses stamped form date; financial institution payment uses date remitted. -/
def ordinaryRemittanceReceiptPresumption (a : Applicability) (agencyStamp institutionRemittance presumedReceiptDate : Nat)  (sentToMinister paidAtInstitution : Prop) : Prop :=
  a.verified ∧ ((sentToMinister ∧ presumedReceiptDate = agencyStamp) ∨ (paidAtInstitution ∧ presumedReceiptDate = institutionRemittance))

/-- Section 27.1.1. Honoured credit card remittance presumed received on stamped payment-form date. -/
def creditCardReceiptPresumption (a : Applicability) (agencyStamp presumedReceiptDate : Nat)  (creditCardHonouredByMinister : Prop) : Prop :=
  a.verified ∧ (creditCardHonouredByMinister ∧ agencyStamp = presumedReceiptDate)

/-- Section 27.2. At least $10,000 triggers sales-tax electronic payment or statutory bank fallback. -/
def salesTaxElectronicThreshold (a : Applicability) (amountCents : Nat)  (coveredSalesTaxPayment specialRegistration thirdPartyCollects : Prop) : Prop :=
  a.verified ∧ (1000000 ≤ amountCents ∧ coveredSalesTaxPayment ∧ ¬ specialRegistration ∧ ¬ thirdPartyCollects)

/-- Section 27.2.1. Over $10,000 triggers electronic payment for listed obligations absent reasonable inability. -/
def otherTaxElectronicThreshold (a : Applicability) (amountCents : Nat)  (enumeratedPayment canReasonablyPayElectronically : Prop) : Prop :=
  a.verified ∧ (1000000 < amountCents ∧ enumeratedPayment ∧ canReasonablyPayElectronically)

/-- Section 27.2.2. Specified electronic service payments to Minister. -/
def electronicPaymentDefinition (a : Applicability) (paidToMinister throughInstitutionElectronicService : Prop) : Prop :=
  a.verified ∧ (paidToMinister ∧ throughInstitutionElectronicService)

/-- Section 27.3. Ordinary ten-year prescription with verified start date, suspension and interruption. -/
def recoveryPrescription (a : Applicability) (tenYearsFromApplicableStart suspensionsOrInterruptionsAccountedFor recoveryPrescribed : Prop) : Prop :=
  a.verified ∧ (tenYearsFromApplicableStart ∧ suspensionsOrInterruptionsAccountedFor → recoveryPrescribed)

/-- Section 28. Fiscal debt including interest and penalties bears regulatory rate. -/
def fiscalDebtBearsInterest (a : Applicability) (fiscalDebtOwedToState prescribedInterestRate : Prop) : Prop :=
  a.verified ∧ (fiscalDebtOwedToState → prescribedInterestRate)

/-- Section 28.0.1. Special interest treatment when debtor uses civil voluntary deposit. -/
def voluntaryDepositInterest (a : Applicability) (usesCivilProcedureVoluntaryDeposit appliesSpecifiedInterestRate : Prop) : Prop :=
  a.verified ∧ (usesCivilProcedureVoluntaryDeposit → appliesSpecifiedInterestRate)

/-- Section 28.1. Fiscal interest capitalized daily. -/
def dailyCapitalization (a : Applicability) (interestPayableUnderFiscalLawOrRegulation capitalizedDaily : Prop) : Prop :=
  a.verified ∧ (interestPayableUnderFiscalLawOrRegulation → capitalizedDaily)

/-- Section 28.2. Special interest computation following covered payment after assessment notice. -/
def applyPaymentToAssessedInterest (a : Applicability) (paidMinisterOrInstitution afterAssessmentNotice satisfiesSpecialTimingRoute : Prop) : Prop :=
  a.verified ∧ (paidMinisterOrInstitution ∧ afterAssessmentNotice ∧ satisfiesSpecialTimingRoute)

/-- Section 29. Fiscal refund interest debited from Tax Administration Fund. -/
def refundInterestFundCharge (a : Applicability) (ministerRefundInterest debitedFromTaxAdministrationFund : Prop) : Prop :=
  a.verified ∧ (ministerRefundInterest → debitedFromTaxAdministrationFund)

/-- Section 30. Interest payable on refund or eligible allocated amount per prescribed rate and time. -/
def interestOnRefundOrAllocation (a : Applicability) (fiscalRefundOrSection31Allocation applicablePeriod prescribedRate : Prop) : Prop :=
  a.verified ∧ (fiscalRefundOrSection31Allocation ∧ applicablePeriod ∧ prescribedRate)

/-- Section 30.0.1. Discretionary payment reallocation on written request. -/
def reallocateAppliedPayment (a : Applicability) (paymentAllocatedToFiscalDebt writtenRequest eligibleReallocation : Prop) : Prop :=
  a.verified ∧ (paymentAllocatedToFiscalDebt ∧ writtenRequest ∧ eligibleReallocation)

/-- Section 30.1. Minister may withhold refund pending required returns and reports. -/
def holdRefundForMissingReturns (a : Applicability) (amountRequiredToBeRepaid requiredReturnsOrReportsMissing : Prop) : Prop :=
  a.verified ∧ (amountRequiredToBeRepaid ∧ requiredReturnsOrReportsMissing)

/-- Section 30.2. No interest while statutory withholding remains valid and binding. -/
def noInterestWhileValidlyWithheld (a : Applicability) (underSection301 withholdingValidAndBinding interestAccruesDuringWithholding : Prop) : Prop :=
  a.verified ∧ (underSection301 ∧ withholdingValidAndBinding → ¬ interestAccruesDuringWithholding)

/-- Section 30.3. Special treatment of fiscal refunds and returns in covered insolvency proceedings. -/
def insolvencyReturnsAndRefundScope (a : Applicability) (bankrupt proposalOrNoticeFiled withinStatutoryScope : Prop) : Prop :=
  a.verified ∧ ((bankrupt ∨ proposalOrNoticeFiled) ∧ withinStatutoryScope)

/-- Section 30.4. Special remittance rule when collector files proposal or notice. -/
def insolventCollectorFiscalRule (a : Applicability) (requiredToDeductWithholdCollectOrPay proposalOrNoticeFiled coveredRemittance : Prop) : Prop :=
  a.verified ∧ (requiredToDeductWithholdCollectOrPay ∧ proposalOrNoticeFiled ∧ coveredRemittance)

/-- Section 30.5. Apply covered rebates or refunds before relevant sales-tax assessment. -/
def salesTaxPreAssessmentAllocation (a : Applicability) (coveredSalesTaxAmount assessedUnderAct verifiedRebateOrRefundAllocationRequired : Prop) : Prop :=
  a.verified ∧ (coveredSalesTaxAmount ∧ assessedUnderAct ∧ verifiedRebateOrRefundAllocationRequired)

/-- Section 30.6. Subsequent allocation of eligible refund after section 30.5. -/
def salesTaxRefundAfterAllocation (a : Applicability) (refundDeterminedUnderSalesTaxAct priorAllocationHandled applyEligibleRemainingRefund : Prop) : Prop :=
  a.verified ∧ (refundDeterminedUnderSalesTaxAct ∧ priorAllocationHandled → applyEligibleRemainingRefund)

/-- Section 30.7. Adapt sections 30.5 and 30.6 to passenger transportation assessment. -/
def passengerTransportAllocationImport (a : Applicability) (liabilityUnderPassengerTransport288 usesNecessaryAdaptations : Prop) : Prop :=
  a.verified ∧ (liabilityUnderPassengerTransport288 ∧ usesNecessaryAdaptations)

/-- Section 31. Minister may allocate refund against current or forthcoming fiscal debt. -/
def offsetFiscalRefund (a : Applicability) (entitledFiscalRefund debtorOrAboutToBecomeFiscalDebtor : Prop) : Prop :=
  a.verified ∧ (entitledFiscalRefund ∧ debtorOrAboutToBecomeFiscalDebtor)

/-- Section 31.1. Apply remaining eligible refund after section 31 allocation. -/
def offsetRemainingSpecifiedRefund (a : Applicability) (section31AppliedIfApplicable hasEligibleRemainder eligibleDestinationDebt : Prop) : Prop :=
  a.verified ∧ (section31AppliedIfApplicable ∧ hasEligibleRemainder ∧ eligibleDestinationDebt)

/-- Section 31.1.0.1. Additional specified refund allocation after prior allocations. -/
def offsetOtherCoveredRefund (a : Applicability) (sections31And311Handled prescribedConditions eligibleRemainder : Prop) : Prop :=
  a.verified ∧ (sections31And311Handled ∧ prescribedConditions ∧ eligibleRemainder)

/-- Section 31.1.1. Offset eligible public-body payment against exigible debt. -/
def offsetPublicBodyPayment (a : Applicability) (fiscalDebtExigible amountPayableByDefinedPublicBody permittedUnder3113 : Prop) : Prop :=
  a.verified ∧ (fiscalDebtExigible ∧ amountPayableByDefinedPublicBody ∧ permittedUnder3113)

/-- Section 31.1.2. Body or agent notifies Minister of covered payment. -/
def publicBodyPaymentNotification (a : Applicability) (coveredPublicBodyPayment publicBodyOrAgentInformedMinister : Prop) : Prop :=
  a.verified ∧ (coveredPublicBodyPayment → publicBodyOrAgentInformedMinister)

/-- Section 31.1.3. Exclude seizure-exempt or other specified protected payments from allocation. -/
def protectedPaymentExcluded (a : Applicability) (seizureExempt protectedIndemnityOrReimbursement : Prop) : Prop :=
  a.verified ∧ (seizureExempt ∨ protectedIndemnityOrReimbursement)

/-- Section 31.1.4. Selected public bodies for withholding and offsetting rules. -/
def publicBodyDefinition (a : Applicability) (governmentOrDepartment generalVocationalCollege : Prop) : Prop :=
  a.verified ∧ (governmentOrDepartment ∨ generalVocationalCollege)

/-- Section 31.1.5. Regulatory authority on covered allocation machinery after privacy commission opinion. -/
def publicBodyAllocationRegulation (a : Applicability) (governmentRegulation commissionOpinionObtained authorizedConditions : Prop) : Prop :=
  a.verified ∧ (governmentRegulation ∧ commissionOpinionObtained ∧ authorizedConditions)

/-- Section 31.1.6. Identify body, transfer interval and intended use of covered files. -/
def fileTransferRecord (a : Applicability) (fileTransferredUnderListedSections agencyNamed frequencyRecorded useRecorded : Prop) : Prop :=
  a.verified ∧ (fileTransferredUnderListedSections → agencyNamed ∧ frequencyRecorded ∧ useRecorded)

/-- Section 32. Recover excess refund or allocation resulting from error or inaccurate or incomplete information. -/
def recoverExcessRefund (a : Applicability) (actualRefund correctRefund excess : Nat)  (errorOrInaccurateOrIncompleteInformation : Prop) : Prop :=
  a.verified ∧ (errorOrInaccurateOrIncompleteInformation ∧ correctRefund < actualRefund ∧ excess = actualRefund - correctRefund)

/-- Section 32.1. Repayment consequences for refund interest if underlying disputed tax later payable. -/
def recoverDisputedAmountInterest (a : Applicability) (interestPaidOnSection2101Refund relatedTaxLaterPayable : Prop) : Prop :=
  a.verified ∧ (interestPaidOnSection2101Refund ∧ relatedTaxLaterPayable)

/-- Section 33. Ordinary refund protected from alienation and seizure. -/
def refundProtection (a : Applicability) (fiscalRefund statutoryException inalienable unseizable : Prop) : Prop :=
  a.verified ∧ (fiscalRefund ∧ ¬ statutoryException → inalienable ∧ unseizable)

/-- Section 34. Keep fiscal registers including annual inventory under applicable conditions. -/
def keepFiscalRegisters (a : Applicability) (businessOrFiscalWithholdingDuty maintainsRegisters annualInventory : Prop) : Prop :=
  a.verified ∧ (businessOrFiscalWithholdingDuty → maintainsRegisters ∧ annualInventory)

/-- Section 34.1. Electronic records must preserve original and change history. Legal compliance only. -/
def preserveOriginalRecordAndChanges (a : Applicability) (coveredElectronicFiscalRecords altersData preservesOriginalAndChanges : Prop) : Prop :=
  a.verified ∧ (coveredElectronicFiscalRecords ∧ altersData → preservesOriginalAndChanges)

/-- Section 34.1, marked second paragraph. The presumption depends on verified
commencement and the statutory premises and ordinary-component exceptions. -/
def electronicRecordPresumption (a : Applicability)
    (markedTextCommenced coveredElectronicRecords prohibitedFunctionAtCoveredPremises
      inherentOperatingComponent : Prop) : Prop :=
  a.verified ∧ markedTextCommenced ∧ coveredElectronicRecords ∧
    prohibitedFunctionAtCoveredPremises ∧ ¬ inherentOperatingComponent

/-- Section 34.2. Prohibition on supplying or servicing a legally prohibited record-alteration product. -/
def prohibitedRecordAlterationProduct (a : Applicability) (regulatedProduct prohibitedRecordAlterationCapability coveredSupplyOrServiceConduct : Prop) : Prop :=
  a.verified ∧ (regulatedProduct ∧ prohibitedRecordAlterationCapability ∧ coveredSupplyOrServiceConduct)

/-- Section 34.3. Transaction documents must correspond to actual transaction. -/
def accurateTransactionDocuments (a : Applicability) (makesIssuesOffersOrSupplies invoiceReceiptOrOtherDocument accuratelyReflectsTransaction : Prop) : Prop :=
  a.verified ∧ (makesIssuesOffersOrSupplies ∧ invoiceReceiptOrOtherDocument → accuratelyReflectsTransaction)

/-- Section 35. Minister may require specified registers by valid written notice. -/
def registerKeepingDirection (a : Applicability) (registersInadequate writtenDirection registeredMail personalService : Prop) : Prop :=
  a.verified ∧ (registersInadequate ∧ writtenDirection ∧ (registeredMail ∨ personalService))

/-- Section 35.1. Preserve fiscal registers and supporting materials for six years after last relevant year. -/
def ordinaryRecordRetention (a : Applicability) (registerDuty preservedRegistersAndSupport fullSixYearsAfterLastRelatedYear : Prop) : Prop :=
  a.verified ∧ (registerDuty → preservedRegistersAndSupport ∧ fullSixYearsAfterLastRelatedYear)

/-- Section 35.2. Regulation may prescribe different retention period for specified records. -/
def regulatoryRetentionException (a : Applicability) (specifiedDocuments differentPeriodPrescribed : Prop) : Prop :=
  a.verified ∧ (specifiedDocuments ∧ differentPeriodPrescribed)

/-- Section 35.2.1. Preserve supporting tax-relief documentation six years after last relevant year. -/
def retainTaxReliefSupport (a : Applicability) (obtainedFiscalRelief preservedSupportingDocuments fullSixYearsAfterLastRelatedYear : Prop) : Prop :=
  a.verified ∧ (obtainedFiscalRelief → preservedSupportingDocuments ∧ fullSixYearsAfterLastRelatedYear)

/-- Section 35.3. Six-year retention from actual filing for late covered mining or income tax returns. -/
def lateFiscalReturnRetention (a : Applicability) (subjectToDivision prescribedMiningOrIncomeTaxReturnNotFiledOnTime keptSixYearsAfterActualFiling : Prop) : Prop :=
  a.verified ∧ (subjectToDivision ∧ prescribedMiningOrIncomeTaxReturnNotFiledOnTime → keptSixYearsAfterActualFiling)

/-- Section 35.4. Dispute retention duties for related documentation. -/
def disputeRecordRetention (a : Applicability) (coveredObjectionContestationOrAppeal retainsRelevantDocuments : Prop) : Prop :=
  a.verified ∧ (coveredObjectionContestationOrAppeal → retainsRelevantDocuments)

/-- Section 35.5. Minister may require longer or specified retention through prescribed notice. -/
def ministerExtendedRetention (a : Applicability) (personUnder351 authorizedServiceMode specifiedDocumentsAndPeriod : Prop) : Prop :=
  a.verified ∧ (personUnder351 ∧ authorizedServiceMode ∧ specifiedDocumentsAndPeriod)

/-- Section 35.6. Early fiscal document disposal authorized by Minister in writing. -/
def earlyDocumentDisposition (a : Applicability) (recordsOtherwiseMustBeKept ministerWrittenAuthorization : Prop) : Prop :=
  a.verified ∧ (recordsOtherwiseMustBeKept ∧ ministerWrittenAuthorization)

/-- Section 36. Minister may extend applicable filing or information deadline. -/
def extendFilingTime (a : Applicability) (fiscalReturnReportOrInformation subjectTo3601 ministerExtends : Prop) : Prop :=
  a.verified ∧ (fiscalReturnReportOrInformation ∧ subjectTo3601 ∧ ministerExtends)

/-- Section 36.0.1. Special form deadline extension requires written request within one year with the required form and attachments. -/
def extendSpecialPrescribedForm (a : Applicability) (listedFormAndInformation writtenApplication withinYearAfterOtherwiseApplicableDeadline formAndRequiredAttachments : Prop) : Prop :=
  a.verified ∧ (listedFormAndInformation ∧ writtenApplication ∧ withinYearAfterOtherwiseApplicableDeadline ∧ formAndRequiredAttachments)

/-- Section 36.1. Conditional ministerial waiver for otherwise required filing. -/
def waiveDocumentFiling (a : Applicability) (otherwiseRequiredFormOrInformationOrDocument ministerWaiver prescribedConditionsMet : Prop) : Prop :=
  a.verified ∧ (otherwiseRequiredFormOrInformationOrDocument ∧ ministerWaiver ∧ prescribedConditionsMet)

/-- Section 37.1. Permitted technological filing in cases and under conditions set by Minister. -/
def technologicalFilingPermission (a : Applicability) (ministerDeterminedCase ministerConditionsMet filedByTechnologicalMeans : Prop) : Prop :=
  a.verified ∧ (ministerDeterminedCase ∧ ministerConditionsMet ∧ filedByTechnologicalMeans)

/-- Section 37.1.1. Mandatory electronic information returns above prescribed threshold. -/
def mandatoryTechnologicalReturns (a : Applicability) (numberOfReturns prescribedThreshold : Nat)  (prescribedReturnType filedBySpecifiedMeans : Prop) : Prop :=
  a.verified ∧ (prescribedReturnType ∧ prescribedThreshold < numberOfReturns → filedBySpecifiedMeans)

/-- Section 37.1.2. Prescribed corporations file required income tax return electronically. -/
def prescribedCorporationElectronicReturn (a : Applicability) (prescribedCorporation requiredIncomeTaxReturn filedByTechnologicalMeans : Prop) : Prop :=
  a.verified ∧ (prescribedCorporation ∧ requiredIncomeTaxReturn → filedByTechnologicalMeans)

/-- Section 37.1.3. Prescribed persons file section 468 return electronically for covered periods. -/
def prescribedSalesTaxElectronicReturn (a : Applicability) (prescribedPersonOrClass reportingPeriod requiredSalesTax468Return filedByTechnologicalMeans : Prop) : Prop :=
  a.verified ∧ (prescribedPersonOrClass ∧ reportingPeriod ∧ requiredSalesTax468Return → filedByTechnologicalMeans)

end QuebecLaw.TaxAdministration.Provisions088To174
