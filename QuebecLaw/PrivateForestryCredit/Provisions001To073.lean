namespace QuebecLaw.PrivateForestryCredit.Provisions001To073

/-- C-78.1, s. 1. -/
def associationDefined
    (verifiedVersionApplicability : Prop) (qualifyingLegalForm forestDevelopmentMainObjectAndActivity professionalSyndicate : Prop) : Prop :=
  verifiedVersionApplicability ∧ ((qualifyingLegalForm ∧ forestDevelopmentMainObjectAndActivity) ∨ professionalSyndicate)

/-- C-78.1, s. 2. -/
def certificatePrerequisiteSatisfied (verifiedVersionApplicability : Prop) (agencyCertificateObtained beforeBorrowing : Prop) : Prop :=
  verifiedVersionApplicability ∧ (agencyCertificateObtained ∧ beforeBorrowing)

/-- C-78.1, s. 3. -/
def eligibleApplicantClass (verifiedVersionApplicability : Prop) (naturalPersonHarvester association qualifyingGroup : Prop) : Prop :=
  verifiedVersionApplicability ∧ (naturalPersonHarvester ∨ association ∨ qualifyingGroup)

/-- C-78.1, s. 4. -/
def corporateQuebecResidence
    (verifiedVersionApplicability : Prop) (headOfficeQuebec noNonResidentControl majoritySharesByNumberAndValueOwnedByResidents : Prop) : Prop :=
  verifiedVersionApplicability ∧ (headOfficeQuebec ∧ noNonResidentControl ∧ majoritySharesByNumberAndValueOwnedByResidents)

/-- C-78.1, s. 5. -/
def forestTenureConditionSatisfied
    (verifiedVersionApplicability : Prop) (exemptPermitManagerOrSyndicate ownerWithCompliantTenure conformingLease locationTicket : Prop) : Prop :=
  verifiedVersionApplicability ∧ (exemptPermitManagerOrSyndicate ∨ ownerWithCompliantTenure ∨ conformingLease ∨ locationTicket)

/-- C-78.1, s. 6. -/
def woodProcessingEligibility
    (verifiedVersionApplicability : Prop) (applicantProcessesBeyondSmallScale controlsOrHoldsMajorityInLargeScaleProcessor : Prop) : Prop :=
  verifiedVersionApplicability ∧ (¬ applicantProcessesBeyondSmallScale ∧ ¬ controlsOrHoldsMajorityInLargeScaleProcessor)

/-- C-78.1, s. 7. -/
def largeProcessorInterestCeiling
    (verifiedVersionApplicability : Prop) (forestationPlantPrimaryPurpose : Bool) (interestPercent : Nat) : Prop :=
  verifiedVersionApplicability ∧ (interestPercent ≤ (if forestationPlantPrimaryPurpose then 40 else 20))

/-- C-78.1, s. 8. -/
def agencyMayIssueCertificate
    (verifiedVersionApplicability : Prop) (financialAndMoralRepaymentCapacity schemeConsistentWithForestryAndForestNeeds : Prop) : Prop :=
  verifiedVersionApplicability ∧ (financialAndMoralRepaymentCapacity ∧ schemeConsistentWithForestryAndForestNeeds)

/-- C-78.1, s. 9. -/
def aggregateLoanOriginationCap (verifiedVersionApplicability : Prop) (amount : Nat) (section12Exception : Prop) : Prop :=
  verifiedVersionApplicability ∧ (amount ≤ 500000 ∨ section12Exception)

/-- C-78.1, s. 9.1. -/
def applicationReceiptWithinOriginationCutoff (verifiedVersionApplicability : Prop) (receiptDate : Nat) : Prop :=
  verifiedVersionApplicability ∧ (receiptDate ≤ 19960620)

/-- C-78.1, s. 10. -/
def loanGrantCompliance (verifiedVersionApplicability : Prop) (consistentWithCertificate requiredTitleExaminationCompleted : Prop) : Prop :=
  verifiedVersionApplicability ∧ (consistentWithCertificate ∧ requiredTitleExaminationCompleted)

/-- C-78.1, s. 11. -/
def ordinaryMovableSecurityLoanCap (verifiedVersionApplicability : Prop) (movableOnlyPortion appraisedMovableValue : Nat) : Prop :=
  verifiedVersionApplicability ∧ (movableOnlyPortion ≤ 200000 ∧ 100 * movableOnlyPortion ≤ 90 * appraisedMovableValue)

/-- C-78.1, s. 12. -/
def outstandingPrincipalCap (verifiedVersionApplicability : Prop) (balance : Nat) (excessFromSuccessionOrAgencyDisposition : Prop) : Prop :=
  verifiedVersionApplicability ∧ (balance ≤ 500000 ∨ excessFromSuccessionOrAgencyDisposition)

/-- C-78.1, s. 13. -/
def loanBalanceComponents (verifiedVersionApplicability : Prop) (individualBalanceIncluded relativeJointBalanceIncluded : Prop) : Prop :=
  verifiedVersionApplicability ∧ (individualBalanceIncluded ∧ relativeJointBalanceIncluded)

/-- C-78.1, s. 14. -/
def loanPurposeEligibility (verifiedVersionApplicability : Prop) (certificateIssued relatedToForest statutoryPurpose : Prop) : Prop :=
  verifiedVersionApplicability ∧ (certificateIssued ∧ relatedToForest ∧ statutoryPurpose)

/-- C-78.1, s. 15. -/
def repaymentTermWithinCeiling (verifiedVersionApplicability : Prop) (movableHypothec : Bool) (termYears : Nat) : Prop :=
  verifiedVersionApplicability ∧ (termYears ≤ (if movableHypothec then 15 else 30))

/-- C-78.1, s. 16. -/
def periodicDemandAvailable
    (verifiedVersionApplicability : Prop) (loanLongerThanFive yearsAtFiveYearExpiry noticeMailedToBorrowerAndAgency : Prop) (noticeDays : Nat) : Prop :=
  verifiedVersionApplicability ∧ (loanLongerThanFive ∧ yearsAtFiveYearExpiry ∧ noticeMailedToBorrowerAndAgency ∧ 90 ≤ noticeDays)

/-- C-78.1, s. 17. -/
def ownerForestSecurityRankSatisfied
    (verifiedVersionApplicability : Prop) (firstHypothec immediatelyAfterAgencyOrLenderHypothec : Prop) : Prop :=
  verifiedVersionApplicability ∧ (firstHypothec ∨ immediatelyAfterAgencyOrLenderHypothec)

/-- C-78.1, s. 18. -/
def movableSecurityRequired (verifiedVersionApplicability : Prop) (borrowerOwnsForest appraisedForestSecurityInsufficient : Prop) : Prop :=
  verifiedVersionApplicability ∧ (¬ borrowerOwnsForest ∨ appraisedForestSecurityInsufficient)

/-- C-78.1, s. 19. -/
def additionalSecurityAvailable (verifiedVersionApplicability : Prop) (agencyDetermines mentionedInCertificate : Prop) : Prop :=
  verifiedVersionApplicability ∧ (agencyDetermines ∧ mentionedInCertificate)

/-- C-78.1, s. 20. -/
def substituteSecurityAvailable (verifiedVersionApplicability : Prop) (casePrescribed ensuresRepayment : Prop) : Prop :=
  verifiedVersionApplicability ∧ (casePrescribed ∧ ensuresRepayment)

/-- C-78.1, s. 21. -/
def lifeInsuranceAssignmentAvailable
    (verifiedVersionApplicability : Prop) (casePrescribed certificateRequiresAssignment safeguardsRepaymentOnDeath : Prop) : Prop :=
  verifiedVersionApplicability ∧ (casePrescribed ∧ certificateRequiresAssignment ∧ safeguardsRepaymentOnDeath)

/-- C-78.1, s. 22. -/
def loanInterestCapSatisfied (verifiedVersionApplicability : Prop) (rate regulatoryMaximum : Nat) : Prop :=
  verifiedVersionApplicability ∧ (rate ≤ regulatoryMaximum)

/-- C-78.1, s. 23. -/
def overduePaymentBearsInterest (verifiedVersionApplicability : Prop) (matured unpaid : Prop) : Prop :=
  verifiedVersionApplicability ∧ (matured ∧ unpaid)

/-- C-78.1, s. 24. -/
def advanceRepaymentAvailable (verifiedVersionApplicability : Prop) (borrowerOrSuccessor allOrPartOfLoan : Prop) : Prop :=
  verifiedVersionApplicability ∧ (borrowerOrSuccessor ∧ allOrPartOfLoan)

/-- C-78.1, s. 25. -/
def specialLoanConditionsStated (verifiedVersionApplicability : Prop) (agencyFixed statedInCertificate : Prop) : Prop :=
  verifiedVersionApplicability ∧ (agencyFixed ∧ statedInCertificate)

/-- C-78.1, s. 26. -/
def financialProgramRequirementAvailable (verifiedVersionApplicability : Prop) (casePrescribed prescribedModalitiesFollowed : Prop) : Prop :=
  verifiedVersionApplicability ∧ (casePrescribed ∧ prescribedModalitiesFollowed)

/-- C-78.1, s. 27. -/
def repaymentReschedulingAvailable
    (verifiedVersionApplicability : Prop) (borrowerReportsInability priorAgencyAuthorization statutoryMaximumKept : Prop) : Prop :=
  verifiedVersionApplicability ∧ (borrowerReportsInability ∧ priorAgencyAuthorization ∧ statutoryMaximumKept)

/-- C-78.1, s. 28. -/
def loanRemediesTrigger
    (verifiedVersionApplicability : Prop) (falseApplication managementPlanBreach unauthorizedDisposal abnormalDeteriorationOrValueLoss disqualified misappliedFunds : Prop) : Prop :=
  verifiedVersionApplicability ∧ (falseApplication ∨ managementPlanBreach ∨ unauthorizedDisposal ∨ abnormalDeteriorationOrValueLoss ∨ disqualified ∨ misappliedFunds)

/-- C-78.1, s. 29. -/
def ongoingBorrowerEligibilitySatisfied (verifiedVersionApplicability : Prop) (duringLoan divisionIIEligible : Prop) : Prop :=
  verifiedVersionApplicability ∧ (duringLoan → divisionIIEligible)

/-- C-78.1, s. 30. -/
def managementPlanDefinition (verifiedVersionApplicability : Prop) (approvedByMinister productiveManagementPrescriptions : Prop) : Prop :=
  verifiedVersionApplicability ∧ (approvedByMinister ∧ productiveManagementPrescriptions)

/-- C-78.1, s. 31. -/
def forestSubjectToPlan
    (verifiedVersionApplicability : Prop) (loanNotRepaid qualifyingPurchasePurpose otherQualifyingPurposeAboveThreshold : Prop) : Prop :=
  verifiedVersionApplicability ∧ (loanNotRepaid ∧ (qualifyingPurchasePurpose ∨ otherQualifyingPurposeAboveThreshold))

/-- C-78.1, s. 32. -/
def managementPlanDeclarationCore (verifiedVersionApplicability : Prop) (planAttested identifiesImmovables identifiesOwner : Prop) : Prop :=
  verifiedVersionApplicability ∧ (planAttested ∧ identifiesImmovables ∧ identifiesOwner)

/-- C-78.1, s. 33. -/
def agencyDeclarationPrimaFacieProof (verifiedVersionApplicability : Prop) (agencyDeclarationOfManagementPlan : Prop) : Prop :=
  verifiedVersionApplicability ∧ (agencyDeclarationOfManagementPlan)

/-- C-78.1, s. 34. -/
def existingPlanExtendsToSubsequentLoan (verifiedVersionApplicability : Prop) (sameBorrowerOrDebtor sameForest planAttested : Prop) : Prop :=
  verifiedVersionApplicability ∧ (sameBorrowerOrDebtor ∧ sameForest ∧ planAttested)

/-- C-78.1, s. 35. -/
def managementPlanRegistrationCancellationRequest (verifiedVersionApplicability : Prop) (agencyRequests ministerConsents : Prop) : Prop :=
  verifiedVersionApplicability ∧ (agencyRequests ∧ ministerConsents)

/-- C-78.1, s. 36. -/
def managementPlanCuttingOffence (verifiedVersionApplicability : Prop) (borrowerOwnerOrOccupant cutsContraryToPlan : Prop) : Prop :=
  verifiedVersionApplicability ∧ (borrowerOwnerOrOccupant ∧ cutsContraryToPlan)

/-- C-78.1, s. 37. -/
def agencyBackstopLenderAvailable (verifiedVersionApplicability : Prop) (ordinaryLenderRefusedAllOrPart : Prop) : Prop :=
  verifiedVersionApplicability ∧ (ordinaryLenderRefusedAllOrPart)

/-- C-78.1, s. 38. -/
def overdueInterestSupportExcluded (verifiedVersionApplicability : Prop) (interestAccruesUnderSection23 : Prop) : Prop :=
  verifiedVersionApplicability ∧ (interestAccruesUnderSection23)

/-- C-78.1, s. 39. -/
def interestSupportForfeitureCommonGround
    (verifiedVersionApplicability : Prop) (supportObtainedByFalsehood loanProceedsMisused : Prop) : Prop :=
  verifiedVersionApplicability ∧ (supportObtainedByFalsehood ∨ loanProceedsMisused)

/-- C-78.1, s. 40. -/
def agencyMayRecoverInterestSupport (verifiedVersionApplicability : Prop) (section39Ground amountPreviouslyPaidOrReduced : Prop) : Prop :=
  verifiedVersionApplicability ∧ (section39Ground ∧ amountPreviouslyPaidOrReduced)

/-- C-78.1, s. 41. -/
def securityInspectorIdentificationDuty
    (verifiedVersionApplicability : Prop) (designated requested identified certificateProduced : Prop) : Prop :=
  verifiedVersionApplicability ∧ (designated ∧ (requested → identified ∧ certificateProduced))

/-- C-78.1, s. 42. -/
def lenderMayPreserveSecurity (verifiedVersionApplicability : Prop) (securedProperty maintenanceDefault deteriorated : Prop) : Prop :=
  verifiedVersionApplicability ∧ (securedProperty ∧ (maintenanceDefault ∨ deteriorated))

/-- C-78.1, s. 43. -/
def securedAssetDispositionApprovals
    (verifiedVersionApplicability : Prop) (coveredDisposition lenderApproves agencyApproves agencyWaivesItsApproval : Prop) : Prop :=
  verifiedVersionApplicability ∧ (coveredDisposition ∧ lenderApproves ∧ (agencyApproves ∨ agencyWaivesItsApproval))

/-- C-78.1, s. 44. -/
def agencyApprovalNeededForCoveredTransaction
    (verifiedVersionApplicability : Prop) (coveredLease coveredCorporateTransaction coveredGroupInstrumentAmendment : Prop) : Prop :=
  verifiedVersionApplicability ∧ (coveredLease ∨ coveredCorporateTransaction ∨ coveredGroupInstrumentAmendment)

/-- C-78.1, s. 45. -/
def transactionAuthorizationByDelegate
    (verifiedVersionApplicability : Prop) (authorizationUnder43Or44 personDesignatedByAgency : Prop) : Prop :=
  verifiedVersionApplicability ∧ (authorizationUnder43Or44 ∧ personDesignatedByAgency)

/-- C-78.1, s. 46. -/
def securedImmovableProceedsApplyToDebt (verifiedVersionApplicability : Prop) (qualifyingProceeds agencyDecidesOtherwise : Prop) : Prop :=
  verifiedVersionApplicability ∧ (qualifyingProceeds ∧ ¬ agencyDecidesOtherwise)

/-- C-78.1, s. 47. -/
def movableSecurityChangeWithoutPrepaymentAvailable
    (verifiedVersionApplicability : Prop) (securedByMovableHypothec prescribedCaseAndConditions : Prop) : Prop :=
  verifiedVersionApplicability ∧ (securedByMovableHypothec ∧ prescribedCaseAndConditions)

/-- C-78.1, s. 48. -/
def agencyMayRequestProtectiveDocuments
    (verifiedVersionApplicability : Prop) (deemedNecessaryToProtectSecurityOrCoveredPurpose : Prop) : Prop :=
  verifiedVersionApplicability ∧ (deemedNecessaryToProtectSecurityOrCoveredPurpose)

/-- C-78.1, s. 49. -/
def borrowerDocumentProductionRequired (verifiedVersionApplicability : Prop) (agencyRequestsSection48Information : Prop) : Prop :=
  verifiedVersionApplicability ∧ (agencyRequestsSection48Information)

/-- C-78.1, s. 51. -/
def regulatoryLenderDesignationAvailable
    (verifiedVersionApplicability : Prop) (governmentRegulation designatesAdditionalInstitution : Prop) : Prop :=
  verifiedVersionApplicability ∧ (governmentRegulation ∧ designatesAdditionalInstitution)

/-- C-78.1, s. 52. -/
def creditorClaimsTransactionSharedGate
    (verifiedVersionApplicability : Prop) (agencyAuthorization mandateToOriginalLender statutoryPowersPreserved : Prop) : Prop :=
  verifiedVersionApplicability ∧ (agencyAuthorization ∧ mandateToOriginalLender ∧ statutoryPowersPreserved)

/-- C-78.1, s. 53. -/
def agencyMarketBorrowingAvailable
    (verifiedVersionApplicability : Prop) (priorGovernmentAuthorization termsFixedByGovernment qualifyingSecurity : Prop) : Prop :=
  verifiedVersionApplicability ∧ (priorGovernmentAuthorization ∧ termsFixedByGovernment ∧ qualifyingSecurity)

/-- C-78.1, s. 54. -/
def agencyHypothecAvailable (verifiedVersionApplicability : Prop) (securesSection53Obligation fromListedLoan : Prop) : Prop :=
  verifiedVersionApplicability ∧ (securesSection53Obligation ∧ fromListedLoan)

/-- C-78.1, s. 55. -/
def agencyBondsEligibleForSinkingFunds (verifiedVersionApplicability : Prop) (eligibleInvestor sinkingFund agencyBond : Prop) : Prop :=
  verifiedVersionApplicability ∧ (eligibleInvestor ∧ sinkingFund ∧ agencyBond)

/-- C-78.1, s. 56. -/
def governmentAgencyGuaranteeAvailable
    (verifiedVersionApplicability : Prop) (qualifyingAgencyBorrowingOrObligation governmentConditionsSatisfied : Prop) : Prop :=
  verifiedVersionApplicability ∧ (qualifyingAgencyBorrowingOrObligation ∧ governmentConditionsSatisfied)

/-- C-78.1, s. 57. -/
def interestCollectionsPriority (verifiedVersionApplicability : Prop) (firstSection53InterestPaid thenSection56InterestPaid : Prop) : Prop :=
  verifiedVersionApplicability ∧ (firstSection53InterestPaid ∧ thenSection56InterestPaid)

/-- C-78.1, s. 58. -/
def unusedFundsTransferTimely (verifiedVersionApplicability : Prop) (coveredRevenueOrSurplus : Prop) (daysFromFiscalYearEnd : Nat) : Prop :=
  verifiedVersionApplicability ∧ (coveredRevenueOrSurplus ∧ daysFromFiscalYearEnd ≤ 90)

/-- C-78.1, s. 59. -/
def agencyLoanDebtSaleAvailable
    (verifiedVersionApplicability : Prop) (section37Paragraph7Debt priorGovernmentAuthorization governmentPriceAndConditions : Prop) : Prop :=
  verifiedVersionApplicability ∧ (section37Paragraph7Debt ∧ priorGovernmentAuthorization ∧ governmentPriceAndConditions)

/-- C-78.1, s. 60. -/
def civilCodeProvisionDisapplied (verifiedVersionApplicability : Prop) (qualifyingSection54Or59Transaction : Prop) (article : Nat) : Prop :=
  verifiedVersionApplicability ∧ (qualifyingSection54Or59Transaction ∧ article ∈ [1641, 1643, 2710, 2712, 2956, 3003, 3004, 3014])

/-- C-78.1, s. 61. -/
def agencyProceedsUseCompliant
    (verifiedVersionApplicability : Prop) (fromCoveredBorrowingOrSale fundsAgencyLoan repaysSection53Or56Debt : Prop) : Prop :=
  verifiedVersionApplicability ∧ (fromCoveredBorrowingOrSale ∧ (fundsAgencyLoan ∨ repaysSection53Or56Debt))

/-- C-78.1, s. 62. -/
def agencyInterestShortfallPaymentAvailable
    (verifiedVersionApplicability : Prop) (agencyRequests : Prop) (interestPayable interestReceived : Nat) : Prop :=
  verifiedVersionApplicability ∧ (interestReceived < interestPayable ∧ agencyRequests)

/-- C-78.1, s. 63. -/
def workingFundCap (verifiedVersionApplicability : Prop) (amount : Nat) : Prop :=
  verifiedVersionApplicability ∧ (amount ≤ 1000000)

/-- C-78.1, s. 64. -/
def initialAdministrationFundSource
    (verifiedVersionApplicability : Prop) (fiscalYearStart : Nat) (consolidatedRevenueFundUsed : Prop) : Prop :=
  verifiedVersionApplicability ∧ (fiscalYearStart = 1983 ∧ consolidatedRevenueFundUsed)

/-- C-78.1, s. 67. -/
def agencyAdministersAct (verifiedVersionApplicability : Prop) (isFinanciereAgricoleDuQuebec : Prop) : Prop :=
  verifiedVersionApplicability ∧ (isFinanciereAgricoleDuQuebec)

/-- C-78.1, s. 68. -/
def agencyAccountsAuditRequired (verifiedVersionApplicability : Prop) (annualAudit governmentRequiresAdditionalAudit : Prop) : Prop :=
  verifiedVersionApplicability ∧ (annualAudit ∨ governmentRequiresAdditionalAudit)

/-- C-78.1, s. 69. -/
def annualAdministrationReportCompliant (verifiedVersionApplicability : Prop) (sentByJune30 includesPrescribedInformation : Prop) : Prop :=
  verifiedVersionApplicability ∧ (sentByJune30 ∧ includesPrescribedInformation)

/-- C-78.1, s. 70. -/
def ministerResponsibleForAct (verifiedVersionApplicability : Prop) (isDesignatedNaturalResourcesAndWildlifeMinister : Prop) : Prop :=
  verifiedVersionApplicability ∧ (isDesignatedNaturalResourcesAndWildlifeMinister)

end QuebecLaw.PrivateForestryCredit.Provisions001To073
