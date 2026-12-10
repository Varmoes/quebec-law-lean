namespace QuebecLaw.ForestryCredit.Provisions001To064

/-- C-78 s. 1. Four borrower classes. -/
def forestryCreditBorrowerClass (forestOwner associationOfOwners permitHolder manager : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (forestOwner ∨ associationOfOwners ∨ permitHolder ∨ manager)

/-- C-78 s. 2. Loan-to-value and borrower caps for an eligible owner or association. -/
def agencyFirstHypothecLoanCore (amount forestValue : Nat) (forestOwner : Bool)
    (eligibleOwnerOrAssociation firstHypothec permittedPurpose : Prop) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (eligibleOwnerOrAssociation ∧ firstHypothec ∧ permittedPurpose ∧
    100 * amount ≤ 90 * forestValue ∧ amount ≤ (if forestOwner then 40000 else 500000))

/-- C-78 s. 3. Movable charge, 70% ceiling and borrower caps. -/
def agencyMovableHypothecLoanCore (amount hypothecatedPropertyValue : Nat) (naturalPerson : Bool)
    (eligibleBorrower movableHypothec permittedPurpose : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (eligibleBorrower ∧ movableHypothec ∧ permittedPurpose ∧ 100 *
    amount ≤ 70 * hypothecatedPropertyValue ∧ amount ≤ (if naturalPerson then 25000 else 100000))

/-- C-78 s. 3.1. Agency received-date cutoff, YYYYMMDD. -/
def agencyApplicationCutoffMet (receivedDate : Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (receivedDate ≤ 19840630)

/-- C-78 s. 4. Aggregate for sections 2 and 3. -/
def agencyForestryLoanAggregateWithinCap (amount : Nat) (naturalPerson : Bool)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (amount ≤ (if naturalPerson then 40000 else 500000))

/-- C-78 s. 5. Whole-year cap for sections 2 and 3. -/
def agencyForestryLoanTermWithinCap (termInYears : Nat) (section2Loan : Bool)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (termInYears ≤ (if section2Loan then 60 else 15))

/-- C-78 s. 6. Application date threshold for regulatory rate methods, adjustment and possible
    reduction. -/
def agencyForestryLoanRateUsesPost1980Rule (receivedDate : Nat) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (19801201 ≤ receivedDate)

/-- C-78 s. 7. Debts counted under aggregate cap and exceptions. -/
def agencyForestryLoanNetDebtWithinCap
    (principalAndApplicablePriorBalances excludedSuccessionOrAcquisitionDebt : Nat)
    (naturalPerson : Bool) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧
    excludedSuccessionOrAcquisitionDebt ≤ principalAndApplicablePriorBalances ∧
    principalAndApplicablePriorBalances - excludedSuccessionOrAcquisitionDebt ≤
      (if naturalPerson then 40000 else 500000)

/-- C-78 s. 8. Advance repayment. -/
def agencyForestryLoanPrepaymentPermitted (borrowerOrSuccessor fullOrPartialAdvancePayment : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (borrowerOrSuccessor ∧ fullOrPartialAdvancePayment)

/-- C-78 s. 9. Inspection authority. -/
def agencyForestrySecurityInspectionCore (designatedRepresentativeOrEmployee coveredSecurity
    reasonableTime necessityException : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (designatedRepresentativeOrEmployee ∧ coveredSecurity ∧
    (reasonableTime ∨ necessityException))

/-- C-78 s. 10. Consents for transfers and leases. -/
def agencyForestrySecurityTransferAuthorizationNeeded (securesCoveredAgencyLoan voluntaryTransfer
    immovableLeaseOverOneYear movableLease : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (securesCoveredAgencyLoan ∧ (voluntaryTransfer ∨
    immovableLeaseOverOneYear ∨ movableLease))

/-- C-78 s. 11. Agency notice gate for acceleration and cancellation. -/
def agencyForestryLoanAccelerationCore (statutoryDefault registeredMailToLastKnownAddress : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (statutoryDefault ∧ registeredMailToLastKnownAddress)

/-- C-78 s. 12. Additional life insurance security. -/
def agencyForestryLifeInsuranceRequirementAvailable (caseSpecifiedByRegulation securityForDeathRepayment
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (caseSpecifiedByRegulation ∧ securityForDeathRepayment)

/-- C-78 s. 13. Lender, purpose and amount gate. -/
def bankForestryLoanAmountWithinCap (amount : Nat) (naturalPerson : Bool) (bankOrCreditUnion
    eligibleBorrower section14Purpose : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (bankOrCreditUnion ∧ eligibleBorrower ∧ section14Purpose ∧ amount ≤
    (if naturalPerson then 25000 else 100000))

/-- C-78 s. 13.1. Lender received-date cutoff, YYYYMMDD. -/
def lenderApplicationCutoffMet (receivedDate : Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (receivedDate ≤ 19840630)

/-- C-78 s. 14. Six purpose categories. -/
def bankForestryLoanPurposeRecognized (seedsOrPlants machineryEquipmentOrImplements
    sugaryMaterialOrEquipment forestImprovement forestProtection buildings : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (seedsOrPlants ∨ machineryEquipmentOrImplements ∨
    sugaryMaterialOrEquipment ∨ forestImprovement ∨ forestProtection ∨ buildings)

/-- C-78 s. 15. Aggregate principal including succession. -/
def bankForestryLoanAggregateWithinCap (proposedPrincipal existingPrincipal successorDebt : Nat)
    (naturalPerson : Bool) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (proposedPrincipal + existingPrincipal + successorDebt ≤ (if
    naturalPerson then 25000 else 100000))

/-- C-78 s. 16. Earlier interest contribution route. -/
def forestryInterestLegacyFivePercentContributionRoute (loanDate : Nat) (qualifyingBankSubdivisionLoan :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (qualifyingBankSubdivisionLoan ∧ loanDate < 19810709)

/-- C-78 s. 17. Expert declaration prerequisite. -/
def bankForestryLoanExpertDeclarationCore (beforeLoan prescribedForm authorizedEngineerOrTechnician
    showsAppropriateness : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (beforeLoan ∧ prescribedForm ∧ authorizedEngineerOrTechnician ∧
    showsAppropriateness)

/-- C-78 s. 18. Two acceptable loan evidence forms. -/
def bankForestryLoanEvidenceComplies (prescribedNoteOrAcknowledgement deedOfLoan : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (prescribedNoteOrAcknowledgement ∨ deedOfLoan)

/-- C-78 s. 19. Whole-year term cap. -/
def bankForestryLoanTermComplies (termYears : Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (termYears ≤ 15)

/-- C-78 s. 20. Hypothec trigger. -/
def bankForestryLoanMovableHypothecRequired (propertyPurchasedWithLoanForSection14Paragraph2Or3 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (propertyPurchasedWithLoanForSection14Paragraph2Or3)

/-- C-78 s. 21. Inspection timing and scope. -/
def bankForestrySecurityInspectionAvailable (designatedRepresentativeOrEmployee section13Security
    reasonableTime necessityException : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (designatedRepresentativeOrEmployee ∧ section13Security ∧
    (reasonableTime ∨ necessityException))

/-- C-78 s. 22. Ordinary-course rate rule subject to maximum rate regulation. -/
def bankForestryOrdinaryInterestRateRuleApplies (coveredLoan regulatoryMaximumFixed : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredLoan ∧ ¬ regulatoryMaximumFixed)

/-- C-78 s. 23. Repayment structure. -/
def bankForestryPrincipalInstallmentsComply (equalConsecutivePayments agreedPermittedInterval : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (equalConsecutivePayments ∧ agreedPermittedInterval)

/-- C-78 s. 24. Prepayment despite inconsistent stipulation. -/
def bankForestryLoanAdvancePrincipalRepaymentPermitted (borrower fullOrPartialPrincipalRepayment : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (borrower ∧ fullOrPartialPrincipalRepayment)

/-- C-78 s. 25. Notice to both parties. -/
def bankForestryBorrowerChangeDisclosureComplies (coveredChange notifiedAgency notifiedLender : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredChange → notifiedAgency ∧ notifiedLender)

/-- C-78 s. 26. Eligibility for repayment. -/
def forestryInterestRepaymentInstallmentEligible (paymentsDueMade continuedEligibility interestOnArrears
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (paymentsDueMade ∧ continuedEligibility ∧ ¬ interestOnArrears)

/-- C-78 s. 27. Loss of interest repayment. -/
def forestryInterestRepaymentLostOnExtension (unpaidAtTermExpiry lenderGrantedExtension : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (unpaidAtTermExpiry ∧ lenderGrantedExtension)

/-- C-78 s. 28. Forfeiture and restitution triggers. -/
def forestryInterestRepaymentForfeited (obtainedThroughFalseDeclarationOrPretence
    managementPlanNoncompliance diversionOfProceeds : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (obtainedThroughFalseDeclarationOrPretence ∨
    managementPlanNoncompliance ∨ diversionOfProceeds)

/-- C-78 s. 29. Government guarantee date boundary. -/
def quebecForestryGuaranteeDateGate (loanDate : Nat) (qualifyingSection13Loan : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (qualifyingSection13Loan ∧ loanDate < 19780801)

/-- C-78 s. 30. Consent prerequisite following default reimbursement. -/
def forestryAdditionalLoanRequiresAgencyConsent (priorDefaultTriggeredSection29Reimbursement : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (priorDefaultTriggeredSection29Reimbursement)

/-- C-78 s. 31. Scope of rulemaking. -/
def bankForestryLoanSecondaryRulemakingCore (governmentRegulation
    coversPermittedAccessoryConditionsOrBorrowerShare : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (governmentRegulation ∧
    coversPermittedAccessoryConditionsOrBorrowerShare)

/-- C-78 s. 32. Acquisition power. -/
def agencyForestrySecurityAcquisitionAvailable (propertySecuresLoan protectionOfLoanRequiresAcquisition
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (propertySecuresLoan ∧ protectionOfLoanRequiresAcquisition)

/-- C-78 s. 33. Special procedure available subject to other recourse. -/
def forestrySpecialRecoveryProcedureAvailable (agencyEntitledToRealizeSecurityOrRecoverDebt
    debtorDefault : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (agencyEntitledToRealizeSecurityOrRecoverDebt ∧ debtorDefault)

/-- C-78 s. 34. Thirty-day registered demand. -/
def forestryRegisteredDemandComplies (registeredLetter lastKnownAddress addressedToDebtorOrSuccessor
    paymentRequiredWithinThirtyDaysFromMailing : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (registeredLetter ∧ lastKnownAddress ∧ addressedToDebtorOrSuccessor
    ∧ paymentRequiredWithinThirtyDaysFromMailing)

/-- C-78 s. 35. Venue, sworn proof and service. -/
def forestryExecutionApplicationCore (nonpaymentAfterDemandDeadline superiorCourtWhereSecuritySituated
    supportingAgencyAffidavit properServiceAndPresentationNotice : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (nonpaymentAfterDemandDeadline ∧ superiorCourtWhereSecuritySituated
    ∧ supportingAgencyAffidavit ∧ properServiceAndPresentationNotice)

/-- C-78 s. 36. Interruption on filing. -/
def forestryExecutionApplicationInterruptsPrescription (applicationFiledAtCourtOffice : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (applicationFiledAtCourtOffice)

/-- C-78 s. 37. Default route to Superior Court clerk. -/
def forestryExecutionApplicationMayBeHeardByClerk (debtorFailedToAppearAsNotified : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (debtorFailedToAppearAsNotified)

/-- C-78 s. 38. Discretionary written reply in summary procedure. -/
def forestryExecutionWrittenReplyAvailable (summaryProceeding judgeAuthorizedWrittenReply : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (summaryProceeding ∧ judgeAuthorizedWrittenReply)

/-- C-78 s. 39. Final judgment without appeal. -/
def forestryExecutionJudgmentUnappealable (judgmentOnCoveredApplication : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (judgmentOnCoveredApplication)

/-- C-78 s. 40. Execution order. -/
def forestryForcedExecutionOrderRequired (proofEstablishesApplicationWellFounded : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (proofEstablishesApplicationWellFounded)

/-- C-78 s. 41. Code of Civil Procedure applies subject to this Act. -/
def forestrySubsequentExecutionGeneralProcedureApplies (subsequentExecution noContraryActRule : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (subsequentExecution ∧ noContraryActRule)

/-- C-78 s. 42. Immovable execution without prior discussion of movables. -/
def forestryAgencyImmovableNoDiscussionApplies (agencySeizingParty hypothecatedImmovableInExecution :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (agencySeizingParty ∧ hypothecatedImmovableInExecution)

/-- C-78 s. 43. Rulemaking power. -/
def forestryCreditRegulationAuthorized (governmentRegulation facilitatingActApplication : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (governmentRegulation ∧ facilitatingActApplication)

/-- C-78 s. 44. Natural person business and control restrictions. -/
def forestryNaturalPersonPermitOrManagerActivityComplies (coveredNaturalPersonDuringLoanTerm
    commerciallyProcessesWood majorityOwnershipOrControlOfPlant : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredNaturalPersonDuringLoanTerm → ¬ commerciallyProcessesWood ∧
    ¬ majorityOwnershipOrControlOfPlant)

/-- C-78 s. 45. Basic management plan gate. -/
def forestryCreditManagementPlanRequired (forestSubjectOfLoanOrSecurity loanOutstanding
    section14SmallLoanException : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (forestSubjectOfLoanOrSecurity ∧ loanOutstanding ∧ ¬
    section14SmallLoanException)

/-- C-78 s. 46. Borrowing authorization. -/
def forestryAgencyBorrowingAuthorized (priorGovernmentAuthorization specifiedSecurityInstrument
    meetsGovernmentTerms : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (priorGovernmentAuthorization ∧ specifiedSecurityInstrument ∧
    meetsGovernmentTerms)

/-- C-78 s. 46.1. Substitution after written consent. -/
def forestryAgencyHypothecClaimSubstitutionPermitted (loanClaimAlreadyHypothecated
    replacementClaimFromSection2Or3 lenderWrittenConsent : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (loanClaimAlreadyHypothecated ∧ replacementClaimFromSection2Or3 ∧
    lenderWrittenConsent)

/-- C-78 s. 46.2. Sinking fund investment authority. -/
def forestryAgencyBondsEligibleSinkingFundInvestment (coveredMunicipalOrSchoolEntity bondsIssuedByAgency
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredMunicipalOrSchoolEntity ∧ bondsIssuedByAgency)

/-- C-78 s. 46.3. Guarantee and advance authority. -/
def forestryAgencyGovernmentFinancialSupportCore (governmentAuthorizes qualifyingGuaranteeOrAdvance
    satisfiesGovernmentTerms : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (governmentAuthorizes ∧ qualifyingGuaranteeOrAdvance ∧
    satisfiesGovernmentTerms)

/-- C-78 s. 46.4. Interest priority. -/
def forestryAgencyLoanInterestPriorityComplies (paidSection46InterestBefore46Point3Advances : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (paidSection46InterestBefore46Point3Advances)

/-- C-78 s. 46.5. Ninety-day remittance. -/
def forestryAgencyInvestmentSurplusPaymentTimely (daysAfterFiscalYearEnd : Nat)
    (paidInvestmentInterestAndSurplusIntoConsolidatedRevenueFund : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (daysAfterFiscalYearEnd ≤ 90 ∧
    paidInvestmentInterestAndSurplusIntoConsolidatedRevenueFund)

/-- C-78 s. 46.6. Sale authority. -/
def forestryAgencyLoanDebtSaleAuthorized (priorGovernmentAuthorization loanUnderSection2Or3
    governmentPriceAndConditions : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (priorGovernmentAuthorization ∧ loanUnderSection2Or3 ∧
    governmentPriceAndConditions)

/-- C-78 s. 46.7. Exception for listed Civil Code articles. -/
def forestryAgencyCivilCodeExemptionApplies (coveredClaimHypothecOrDebtSale listedCivilCodeArticle :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredClaimHypothecOrDebtSale ∧ listedCivilCodeArticle)

/-- C-78 s. 46.8. Permitted applications of borrowing or sale proceeds. -/
def forestryAgencyFinancingProceedsUseComplies (authorizedSection2Or3Loan
    qualifyingRepaymentOfBorrowedFunds : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (authorizedSection2Or3Loan ∨ qualifyingRepaymentOfBorrowedFunds)

/-- C-78 s. 47. Discretionary Finance payment. -/
def forestryAgencyDeficitContributionAvailable (agencyRequested
    qualifyingUncoveredShortfallLossOrExpense : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (agencyRequested ∧ qualifyingUncoveredShortfallLossOrExpense)

/-- C-78 s. 48. Working fund cap and purpose. -/
def forestryAgencyWorkingFundAuthorized (amount : Nat) (governmentEstablishesFromConsolidatedRevenueFund
    necessaryLoanProtectionOutlays : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (amount ≤ 500000 ∧ governmentEstablishesFromConsolidatedRevenueFund
    ∧ necessaryLoanProtectionOutlays)

/-- C-78 s. 49. Payment source for Government guarantee. -/
def quebecForestryGuaranteeUsesConsolidatedRevenueFund (amountDueUnderFirstParagraphOf29 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (amountDueUnderFirstParagraphOf29)

/-- C-78 s. 50. Fiscal year-end. -/
def forestryCreditFiscalYearEnd (month day : Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (month = 3 ∧ day = 31)

/-- C-78 s. 51. Report deadline and covered period. -/
def forestryCreditAgencyAnnualReportComplies (byJune30 sentToMinister coversPrecedingFiscalYear
    includesRequiredInfo : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (byJune30 ∧ sentToMinister ∧ coversPrecedingFiscalYear ∧
    includesRequiredInfo)

/-- C-78 s. 52. Audit duty. -/
def forestryCreditAgencyAuditComplies (accountsForActAdministration auditedByAuditorGeneral : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (accountsForActAdministration ∧ auditedByAuditorGeneral)

/-- C-78 s. 53. Statutory minister designation. -/
def forestryCreditStatutoryAdministrationAssigned (ministerOfNaturalResourcesAndWildlife : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerOfNaturalResourcesAndWildlife)

end QuebecLaw.ForestryCredit.Provisions001To064
