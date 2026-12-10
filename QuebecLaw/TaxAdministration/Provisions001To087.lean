import Std.Internal.Rat

namespace QuebecLaw.TaxAdministration.Provisions001To087

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Captures ordinary Agency definition. -/
def agencyDefinition (c : Context) (isAgenceDuRevenuDuQuebec contextualException : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (isAgenceDuRevenuDuQuebec ∧ ¬ contextualException)

/-- Section 1.0.1. Captures medium-neutral statutory register category. -/
def mediumNeutralRegister (c : Context) (qualifyingDocument contextualException : Prop) : Prop :=
  c.sectionApplies "1.0.1" ∧
    (qualifyingDocument ∧ ¬ contextualException)

/-- Section 1.1. Captures prescribing authority for forms and their information. -/
def prescribedFormUsage (c : Context) (formOrFormInformation applicableMinisterialPrescription contextualException : Prop) : Prop :=
  c.sectionApplies "1.1" ∧
    (formOrFormInformation ∧ applicableMinisterialPrescription ∧ ¬ contextualException)

/-- Section 1.2. Captures corporation regardless of profit-making status. -/
def corporationIncludesLegalPersons (c : Context) (legalPerson : Prop) : Prop :=
  c.sectionApplies "1.2" ∧
    (legalPerson)

/-- Section 1.2.1. Captures the $10 million statutory threshold. -/
def largeCorporationAggregateThreshold (c : Context) (verifiedAggregatePaidUpCapitalDollars : Rat) : Prop :=
  c.sectionApplies "1.2.1" ∧
    (10000000 ≤ verifiedAggregatePaidUpCapitalDollars)

/-- Section 1.3. Captures incorporation for sections 14.4–14.7 and 33. -/
def incorporatedTaxationActRule (c : Context) (coveredSection : Prop) (adaptedI3Section221Applies : Prop) : Prop :=
  c.sectionApplies "1.3" ∧
    (coveredSection ∧ adaptedI3Section221Applies)

/-- Section 1.4. Captures public-body application subject to section 1.5. -/
def interestAndPenaltyBindingPublicBodies (c : Context) (stateMandataryOrBody fiscalInterestOrPenalty section15Exception : Prop) : Prop :=
  c.sectionApplies "1.4" ∧
    (stateMandataryOrBody ∧ fiscalInterestOrPenalty ∧ ¬ section15Exception)

/-- Section 1.5. Captures qualifying government nonapplication and retained division. -/
def governmentExclusionGate (c : Context) (governmentDepartmentOrMandatary qualifyingAmount divisionVIIIChapterIII : Prop) : Prop :=
  c.sectionApplies "1.5" ∧
    (governmentDepartmentOrMandatary ∧ qualifyingAmount ∧ ¬ divisionVIIIChapterIII)

/-- Section 2. Assigns administration of fiscal laws to Minister of Revenue. -/
def fiscalLawAdministration (c : Context) (ministerOfRevenueResponsible : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (ministerOfRevenueResponsible)

/-- Section 8.2. Captures common authenticity rule for photographic film and duplicate. -/
def photographicCopyAuthenticity (c : Context) (faithfulDirectiveCompliantCopy supervisingPersonAffidavitAttestsReliability : Prop) : Prop :=
  c.sectionApplies "8.2" ∧
    (faithfulDirectiveCompliantCopy ∧ supervisingPersonAffidavitAttestsReliability)

/-- Section 9. Captures ministerial agreement gates. -/
def generalAgreementAuthority (c : Context) (governmentAuthorization applicableLegislationFollowed verifiedCounterparty : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (governmentAuthorization ∧ applicableLegislationFollowed ∧ verifiedCounterparty)

/-- Section 9.0.1. Captures Canada agreement entrusting administration or application to Minister. -/
def canadaEntrustsAdministration (c : Context) (governmentAuthorization canadaAgreement entrustsMinisterAdministrationOrApplication : Prop) : Prop :=
  c.sectionApplies "9.0.1" ∧
    (governmentAuthorization ∧ canadaAgreement ∧ entrustsMinisterAdministrationOrApplication)

/-- Section 9.0.1.1. Captures reciprocal agreement entrusting administration to Canada. -/
def quebecEntrustsAdministrationToCanada (c : Context) (governmentAuthorization canadaAgreement entrustsCanadaAdministrationOrApplication : Prop) : Prop :=
  c.sectionApplies "9.0.1.1" ∧
    (governmentAuthorization ∧ canadaAgreement ∧ entrustsCanadaAdministrationOrApplication)

/-- Section 9.0.2. Captures authorization and statutory agreement subject matter. -/
def intergovernmentalTaxRemittanceAgreement (c : Context) (governmentAuthorization canadaAgreement concernsPaymentCollectionAndRemittance : Prop) : Prop :=
  c.sectionApplies "9.0.2" ∧
    (governmentAuthorization ∧ canadaAgreement ∧ concernsPaymentCollectionAndRemittance)

/-- Section 9.0.3. Captures application of payment, collection and remittance duty. -/
def coveredPublicBodyAgreementDuty (c : Context) (publicBodyAffectedBySection902Agreement : Prop) : Prop :=
  c.sectionApplies "9.0.3" ∧
    (publicBodyAffectedBySection902Agreement)

/-- Section 9.0.4. Captures one authorized agreement purpose. -/
def fuelAgreementFacilitation (c : Context) (governmentAuthorization agreementFacilitatesInternationalFuelTaxAgreement : Prop) : Prop :=
  c.sectionApplies "9.0.4" ∧
    (governmentAuthorization ∧ agreementFacilitatesInternationalFuelTaxAgreement)

/-- Section 9.0.5. Captures applicability of necessary implementing provisions subject to section 9.0.6. -/
def implementationSubjectToRegulation (c : Context) (implementationProvisionNecessary section906Override : Prop) : Prop :=
  c.sectionApplies "9.0.5" ∧
    (implementationProvisionNecessary ∧ ¬ section906Override)

/-- Section 9.0.6. Captures parliamentary examination trigger for agreement and implementing regulation. -/
def parliamentaryReviewOfMohawkAgreement (c : Context) (qualifyingMohawkFiscalAgreement implementingRegulationUnderSection906 : Prop) : Prop :=
  c.sectionApplies "9.0.6" ∧
    (qualifyingMohawkFiscalAgreement ∧ implementingRegulationUnderSection906)

/-- Section 9.2. Captures agreement power for payment terms to foster collection. -/
def recoveryPaymentAgreement (c : Context) (fiscalDebt paymentTermsAgreement : Prop) : Prop :=
  c.sectionApplies "9.2" ∧
    (fiscalDebt ∧ paymentTermsAgreement)

/-- Section 10. Captures power to accept real or personal security for fiscal debt. -/
def securityAcceptance (c : Context) (realOrPersonalSecurity securesFiscalDebt ministerAccepts : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (realOrPersonalSecurity ∧ securesFiscalDebt ∧ ministerAccepts)

/-- Section 10.1. Captures written request for repayment or return of qualifying security. -/
def writtenSecurityReturnApplication (c : Context) (securityGivenForSection1203DisputedAmount writtenApplication : Prop) : Prop :=
  c.sectionApplies "10.1" ∧
    (securityGivenForSection1203DisputedAmount ∧ writtenApplication)

/-- Section 11. Captures oath authority conditions. -/
def agencyEmployeeOathAuthority (c : Context) (agencyEmployee authorizedByMinister actingInFunctions : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (agencyEmployee ∧ authorizedByMinister ∧ actingInFunctions)

/-- Section 12. Captures classification as debt owed to the State. -/
def fiscalDebtToState (c : Context) (owedUnderFiscalLaw : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (owedUnderFiscalLaw)

/-- Section 12.0.0.1. Captures alternative notice routes. -/
def hypothecRegistrationNoticeRoute (c : Context) (fiscalDebtLegalHypothec servedOnDebtor notifiedAsPrescribed : Prop) : Prop :=
  c.sectionApplies "12.0.0.1" ∧
    (fiscalDebtLegalHypothec ∧ (servedOnDebtor ∨ notifiedAsPrescribed))

/-- Section 12.0.1. Captures less-than-$2 threshold for noncollection or nonreimbursement. -/
def smallDutiesDiscretion (c : Context) (amountCents : Nat) : Prop :=
  c.sectionApplies "12.0.1" ∧
    (amountCents < 200)

/-- Section 12.0.2. Captures stay through expiry of day 90 from sending of listed assessment. -/
def initialRecoveryStay (c : Context) (coveredUnpaidAssessment subjectToException : Prop) (sendingDay proposedRecoveryDay : Nat) : Prop :=
  c.sectionApplies "12.0.2" ∧
    (coveredUnpaidAssessment ∧ ¬ subjectToException ∧ sendingDay ≤ proposedRecoveryDay ∧ proposedRecoveryDay ≤ sendingDay + 90)

/-- Section 12.0.3. Captures ordinary pending-dispute recovery stay gate. -/
def disputeRecoveryStayGate (c : Context) (eligibleObjectionContestationOrAppeal pending statutoryException : Prop) : Prop :=
  c.sectionApplies "12.0.3" ∧
    (eligibleObjectionContestationOrAppeal ∧ pending ∧ ¬ statutoryException)

/-- Section 12.0.3.1. Captures authorized fee gate. -/
def regulatedCollectionOrHypothecFee (c : Context) (prescribedCasesAndConditions metListedInterventionOrApplication : Prop) : Prop :=
  c.sectionApplies "12.0.3.1" ∧
    (prescribedCasesAndConditions ∧ metListedInterventionOrApplication)

/-- Section 12.1. Captures once-only recovery charge at 10% with $50 floor and $10,000 ceiling. -/
def recoveryCharge (c : Context) (eligibleFirstRecoveryMeasure : Prop) (unpaidBalance charge : Rat) : Prop :=
  c.sectionApplies "12.1" ∧
    (eligibleFirstRecoveryMeasure ∧ charge = (if unpaidBalance / 10 < 50 then 50 else if 10000 < unpaidBalance / 10 then 10000 else unpaidBalance / 10))

/-- Section 12.2. Captures $35 fee trigger. -/
def insufficientFundsFee (c : Context) (instrumentReturnedForInsufficientFunds : Prop) (feeDollars : Nat) : Prop :=
  c.sectionApplies "12.2" ∧
    (instrumentReturnedForInsufficientFunds ∧ feeDollars = 35)

/-- Section 12.3. Captures lesser amount limit for continuing recovery measure. -/
def continuingRecoveryLimitAfterReassessment (c : Context) (existingQualifyingRecovery reassessmentChangedDebt : Prop) (originalAmount newAmount preservedRecoveryLimit : Rat) : Prop :=
  c.sectionApplies "12.3" ∧
    (existingQualifyingRecovery ∧ reassessmentChangedDebt ∧ preservedRecoveryLimit = (if originalAmount ≤ newAmount then originalAmount else newAmount))

/-- Section 13. Captures trigger for issuing certificate of exigibility and amount. -/
def unpaidExigibleAmountCertificate (c : Context) (amountExigibleUnderFiscalLaw unpaid : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (amountExigibleUnderFiscalLaw ∧ unpaid)

/-- Section 13.1. Captures Code of Civil Procedure Book VIII enforcement dependency. -/
def civilProcedureEnforcementDependency (c : Context) (judgmentAfterSection13Certificate appliesBookVIII : Prop) : Prop :=
  c.sectionApplies "13.1" ∧
    (judgmentAfterSection13Certificate ∧ appliesBookVIII)

/-- Section 14. Captures notice gate for covered administrators, excluding trustees in bankruptcy. -/
def preDistributionNotice (c : Context) (actsForOtherPersonOrCreditor trusteeInBankruptcy intendsToDistributeProperty prescribedNotice : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (actsForOtherPersonOrCreditor ∧ ¬ trusteeInBankruptcy ∧ intendsToDistributeProperty ∧ prescribedNotice)

/-- Section 14.0.0.1. Captures four-year assessment or reassessment window for covered distributor. -/
def distributionAssessmentWindow (c : Context) (qualifyingDistributor : Prop) (distributionDay fourYearAnniversary assessmentDay : Nat) : Prop :=
  c.sectionApplies "14.0.0.1" ∧
    (qualifyingDistributor ∧ distributionDay ≤ assessmentDay ∧ assessmentDay ≤ fourYearAnniversary)

/-- Section 14.0.1. Captures qualifying receiver branch of exception to section 14 fifth paragraph. -/
def salesTaxReceiverSpecialRule (c : Context) (offender isReceiverUnderQSTSection310 : Prop) : Prop :=
  c.sectionApplies "14.0.1" ∧
    (offender ∧ isReceiverUnderQSTSection310)

/-- Section 14.4. Captures lesser-of formula on verified transfer with positive value excess. -/
def transfereeLiabilityCap (c : Context) (qualifyingTransfer : Prop) (propertyValue considerationValue taxAmounts liability : Rat) : Prop :=
  c.sectionApplies "14.4" ∧
    (qualifyingTransfer ∧ considerationValue < propertyValue ∧ liability = (if propertyValue - considerationValue ≤ taxAmounts then propertyValue - considerationValue else taxAmounts))

/-- Section 14.5. Captures four-year assessment window from awareness. -/
def transferAssessmentWindow (c : Context) (eligibleTransferee : Prop) (knowledgeDay fourYearAnniversary assessmentDay : Nat) : Prop :=
  c.sectionApplies "14.5" ∧
    (eligibleTransferee ∧ knowledgeDay ≤ assessmentDay ∧ assessmentDay ≤ fourYearAnniversary)

/-- Section 14.6. Captures when transferor payment reduces transferee liability and to what amount. -/
def transferorPaymentReductionGate (c : Context) (transferorPaid : Prop) (remainingAggregate oldLiability newLiability : Rat) : Prop :=
  c.sectionApplies "14.6" ∧
    (transferorPaid ∧ remainingAggregate < oldLiability ∧ newLiability = remainingAggregate)

/-- Section 14.7. Captures zero valuation under section 14.4 on qualifying separation transfer. -/
def separationTransferDeemedZeroValue (c : Context) (spousalTransfer qualifyingCourtInstrumentOrWrittenAgreement spousesSeparatedForMarriageBreakdown : Prop) (deemedFairMarketValue : Rat) : Prop :=
  c.sectionApplies "14.7" ∧
    (spousalTransfer ∧ qualifyingCourtInstrumentOrWrittenAgreement ∧ spousesSeparatedForMarriageBreakdown ∧ deemedFairMarketValue = 0)

/-- Section 14.7.1. Captures paragraph a deemed non-arm’s-length relationship. -/
def deemedNonArmLengthAntiAvoidance (c : Context) (transferPartOfTransactionOrSeries partiesNonArmLengthWithinStatutoryWindow reasonableSolidaryLiabilityAvoidancePurpose : Prop) : Prop :=
  c.sectionApplies "14.7.1" ∧
    (transferPartOfTransactionOrSeries ∧ partiesNonArmLengthWithinStatutoryWindow ∧ reasonableSolidaryLiabilityAvoidancePurpose)

/-- Section 15. Captures payment obligation and notice predicates. -/
def thirdPartyPaymentNoticeGate (c : Context) (existingObligationToMakePayment statutoryNoticeServedOrRegisteredMail : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (existingObligationToMakePayment ∧ statutoryNoticeServedOrRegisteredMail)

/-- Section 15.2. Captures non-financial lending branch and notice. -/
def nonFinancialLenderNoticeGate (c : Context) (bankingOrFinancialInstitution qualifyingLoanOrAdvance statutoryNotice : Prop) : Prop :=
  c.sectionApplies "15.2" ∧
    (¬ bankingOrFinancialInstitution ∧ qualifyingLoanOrAdvance ∧ statutoryNotice)

/-- Section 15.2.1. Captures duration of binding notice. -/
def noticeValidUntilRelease (c : Context) (noticeUnder15Or152 ministerReleasedNotice : Prop) : Prop :=
  c.sectionApplies "15.2.1" ∧
    (noticeUnder15Or152 ∧ ¬ ministerReleasedNotice)

/-- Section 15.3. Captures lawfully seized money precondition. -/
def lawfullySeizedMoneyCollectionGate (c : Context) (moneyBelongsToFiscalDebtor moneyLawfullySeizedByPeaceOfficer : Prop) : Prop :=
  c.sectionApplies "15.3" ∧
    (moneyBelongsToFiscalDebtor ∧ moneyLawfullySeizedByPeaceOfficer)

/-- Section 15.3.0.1. Captures duty to send copy to fiscal debtor. -/
def sendDebtorCopyOfNotice (c : Context) (noticeUnder15Through153 copySentToFiscalDebtor : Prop) : Prop :=
  c.sectionApplies "15.3.0.1" ∧
    (noticeUnder15Through153 ∧ copySentToFiscalDebtor)

/-- Section 15.3.1. Captures transfer to State and priority trigger on receipt. -/
def noticeReceiptStatePriority (c : Context) (servedOrRegisteredMinisterialNotice received : Prop) : Prop :=
  c.sectionApplies "15.3.1" ∧
    (servedOrRegisteredMinisterialNotice ∧ received)

/-- Section 15.4. Captures discharge up to amount paid against Ministerial receipt. -/
def receiptDischargeAmount (c : Context) (qualifyingPayment ministerReceipt : Prop) (paid discharged : Rat) : Prop :=
  c.sectionApplies "15.4" ∧
    (qualifyingPayment ∧ ministerReceipt ∧ discharged = paid)

/-- Section 15.5. Captures trigger when a third party acts contrary to notice. -/
def failureToComplyWithPaymentNotice (c : Context) (noticeUnder15Or152 dischargesDebtDespiteNotice refusesRequiredDischarge : Prop) : Prop :=
  c.sectionApplies "15.5" ∧
    (noticeUnder15Or152 ∧ (dischargesDebtDespiteNotice ∨ refusesRequiredDischarge))

/-- Section 15.6. Captures incorporated Taxation Act rules for covered amounts. -/
def incorporatedCollectionLiability (c : Context) (coveredAmount verifiedAdaptationOfI3Sections1051And1052 : Prop) : Prop :=
  c.sectionApplies "15.6" ∧
    (coveredAmount ∧ verifiedAdaptationOfI3Sections1051And1052)

/-- Section 15.7. Captures conditions for business-name notice option. -/
def businessAliasNoticeGate (c : Context) (noticeUnder15Through153 carriesBusinessUnderAnotherName : Prop) : Prop :=
  c.sectionApplies "15.7" ∧
    (noticeUnder15Through153 ∧ carriesBusinessUnderAnotherName)

/-- Section 15.8. Captures priority of applicable Code exemption from seizure. -/
def seizureExemptionPriority (c : Context) (coveredRecoveryCodeProvision exemptionFromSeizureApplies : Prop) : Prop :=
  c.sectionApplies "15.8" ∧
    (coveredRecoveryCodeProvision ∧ exemptionFromSeizureApplies)

/-- Section 16.1. Captures agreement prerequisite to collection authorization. -/
def canadaCollectionAuthorization (c : Context) (canadaAgreementUnder9 concernsDutyCollection : Prop) : Prop :=
  c.sectionApplies "16.1" ∧
    (canadaAgreementUnder9 ∧ concernsDutyCollection)

/-- Section 16.2. Captures corporeal property brought into Québec branch. -/
def importedPropertyDutyGate (c : Context) (corporealPropertyBroughtIntoQuebec dutiesPayableUnderFiscalLaw : Prop) : Prop :=
  c.sectionApplies "16.2" ∧
    (corporealPropertyBroughtIntoQuebec ∧ dutiesPayableUnderFiscalLaw)

/-- Section 16.3. Captures permitted forms of sale. -/
def propertySaleModes (c : Context) (qualifyingDepositedProperty auctionOrNegotiatedSale : Prop) : Prop :=
  c.sectionApplies "16.3" ∧
    (qualifyingDepositedProperty ∧ auctionOrNegotiatedSale)

/-- Section 16.4. Captures application of proceeds. -/
def saleProceedsAllocation (c : Context) (section162DepositedPropertySold proceedsAppliedToDebtAndMaintenance : Prop) : Prop :=
  c.sectionApplies "16.4" ∧
    (section162DepositedPropertySold ∧ proceedsAppliedToDebtAndMaintenance)

/-- Section 16.5. Captures postponement based on security for qualifying deposit. -/
def securityPostponesDisposition (c : Context) (qualifyingDepositedProperty sufficientSecurityGiven : Prop) : Prop :=
  c.sectionApplies "16.5" ∧
    (qualifyingDepositedProperty ∧ sufficientSecurityGiven)

/-- Section 16.6. Captures required return after debt and maintenance payment. -/
def returnOfDepositedProperty (c : Context) (qualifyingDepositedProperty amountOwingPaid maintenancePaid : Prop) : Prop :=
  c.sectionApplies "16.6" ∧
    (qualifyingDepositedProperty ∧ amountOwingPaid ∧ maintenancePaid)

/-- Section 16.7. Captures duty to inform public by posting or another method. -/
def publicInformationDuty (c : Context) (publicInformedOfSections161Through166 : Prop) : Prop :=
  c.sectionApplies "16.7" ∧
    (publicInformedOfSections161Through166)

/-- Section 17. Captures reasonable-grounds trigger for collection safeguards. -/
def reasonableGroundsDepartureOrDisposition (c : Context) (reasonableGroundsDepartureOrPropertyDisposition toAvoidDuties : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (reasonableGroundsDepartureOrPropertyDisposition ∧ toAvoidDuties)

/-- Section 17.0.1. Captures judicial application gate for jeopardy recovery. -/
def jeopardyRecoveryCourtApplication (c : Context) (ministerAppliesToCompetentJudge collectionWouldBeJeopardized : Prop) : Prop :=
  c.sectionApplies "17.0.1" ∧
    (ministerAppliesToCompetentJudge ∧ collectionWouldBeJeopardized)

/-- Section 17.0.2. Captures discretion to authorize despite absence of sent assessment. -/
def authorizationWithoutPriorNotice (c : Context) (assessmentOrDeterminationNotSent judgeSatisfiedPriorReceiptWouldFurtherJeopardizeRecovery : Prop) : Prop :=
  c.sectionApplies "17.0.2" ∧
    (assessmentOrDeterminationNotSent ∧ judgeSatisfiedPriorReceiptWouldFurtherJeopardizeRecovery)

/-- Section 17.0.3. Captures requirement for reasons in allegations. -/
def affidavitReasons (c : Context) (section1701SupportingAffidavit allegationsContainReasons : Prop) : Prop :=
  c.sectionApplies "17.0.3" ∧
    (section1701SupportingAffidavit ∧ allegationsContainReasons)

/-- Section 17.0.4. Captures ordinary three-day notification deadline. -/
def ordinaryExParteNoticeDeadline (c : Context) (exParteAuthorization differentJudgeDeadline : Prop) (grantDay noticeDay : Nat) : Prop :=
  c.sectionApplies "17.0.4" ∧
    (exParteAuthorization ∧ ¬ differentJudgeDeadline ∧ grantDay ≤ noticeDay ∧ noticeDay ≤ grantDay + 3)

/-- Section 17.0.5. Captures ordinary 30-day review window from notification. -/
def authorizationReviewDeadline (c : Context) (exParteAuthorization : Prop) (noticeDay filingDay : Nat) : Prop :=
  c.sectionApplies "17.0.5" ∧
    (exParteAuthorization ∧ noticeDay ≤ filingDay ∧ filingDay ≤ noticeDay + 30)

/-- Section 17.1. Captures prerequisite for acquiring and disposing of debtor property for collection. -/
def collectionPropertyAcquisitionAndDisposalGate (c : Context) (fiscalDebt ministerHasStatutoryRightToProperty : Prop) : Prop :=
  c.sectionApplies "17.1" ∧
    (fiscalDebt ∧ ministerHasStatutoryRightToProperty)

/-- Section 17.2. Captures nonresident security gate subject to section 17.2.1. -/
def securityForQualifyingNonresident (c : Context) (section1721Exception verifiedNonresidentCriteria otherSection172Conditions : Prop) : Prop :=
  c.sectionApplies "17.2" ∧
    (¬ section1721Exception ∧ verifiedNonresidentCriteria ∧ otherSection172Conditions)

/-- Section 17.2.1. Captures obligation to give and maintain security on specified QST registration transition. -/
def crossRegistrationSecurity (c : Context) (registeredOrRequiredUnderVIII1DivisionII appliesUnderVIIIDivisionI givesAndMaintainsSection172Security : Prop) : Prop :=
  c.sectionApplies "17.2.1" ∧
    (registeredOrRequiredUnderVIII1DivisionII ∧ appliesUnderVIIIDivisionI ∧ givesAndMaintainsSection172Security)

/-- Section 17.3. Captures Ministerial security authority for qualifying permit or certificate. -/
def registrationOrPermitSecurityGate (c : Context) (qualifyingRegistrationCertificateOrPermit statutoryConditionsVerified : Prop) : Prop :=
  c.sectionApplies "17.3" ∧
    (qualifyingRegistrationCertificateOrPermit ∧ statutoryConditionsVerified)

/-- Section 17.4. Captures existing security shortfall criterion. -/
def additionalSecurityGate (c : Context) (existingSecurityValue presentlyFixableValue : Rat) : Prop :=
  c.sectionApplies "17.4" ∧
    (existingSecurityValue < presentlyFixableValue)

end QuebecLaw.TaxAdministration.Provisions001To087
