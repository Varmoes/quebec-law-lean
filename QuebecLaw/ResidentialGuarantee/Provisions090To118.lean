namespace QuebecLaw.ResidentialGuarantee.Provisions090To118

/-- B-1.1, r. 8, s. 74.4. -/
def guaranteeFundCustodyDuty (verifiedApplicableVersion : Prop)
    (boardManagesFund sumsHeldInTrust depositedWithCaisseOnAgreedTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardManagesFund ∧ sumsHeldInTrust ∧ depositedWithCaisseOnAgreedTerms)

/-- B-1.1, r. 8, s. 74.5. -/
def guaranteeFundFeesDuty (verifiedApplicableVersion : Prop)
    (fundManagementFee paidByFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundManagementFee → paidByFund)

/-- B-1.1, r. 8, s. 74.6. -/
def managerFundClaimSubmissionGate (verifiedApplicableVersion : Prop)
    (authorizedOrBoardAppointedProvisionalManager forwardedClaimToBoard establishesExceptionalOrUnforeseeableMajorNature establishesSolvencyImpact justifiesAmountAgainstBeneficiaryClaims : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedOrBoardAppointedProvisionalManager ∧ forwardedClaimToBoard ∧ establishesExceptionalOrUnforeseeableMajorNature ∧ establishesSolvencyImpact ∧ justifiesAmountAgainstBeneficiaryClaims)

/-- B-1.1, r. 8, s. 74.7. -/
def fundClaimDecisionProcedure (verifiedApplicableVersion : Prop)
    (boardDecidesClaim managerGivenOpportunityToBeHeard paymentMade toManagerReserveAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((boardDecidesClaim → managerGivenOpportunityToBeHeard) ∧ (paymentMade → toManagerReserveAccount))

/-- B-1.1, r. 8, s. 74.8. -/
def guaranteeFundPaymentRecoveryAndSubrogation (verifiedApplicableVersion : Prop)
    (managerCompensated attemptsRecoveryFromResponsiblePersons boardSubrogatedForAmountsPaid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (managerCompensated → attemptsRecoveryFromResponsiblePersons ∧ boardSubrogatedForAmountsPaid)

/-- B-1.1, r. 8, s. 74.9. -/
def fundThresholdCollectionSuspension (verifiedApplicableVersion : Prop)
    (dollars : Nat) (boardInformedManagers managersSuspendedCertificateCollection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (100000000 ≤ dollars → boardInformedManagers ∧ managersSuspendedCertificateCollection)

/-- B-1.1, r. 8, s. 75. -/
def guaranteePlanStandards (verifiedApplicableVersion : Prop)
    (planIncludesChapterTwoRequirements includesDivisionsOneThroughThreeStandards : Prop) : Prop :=
  verifiedApplicableVersion ∧ (planIncludesChapterTwoRequirements ∧ includesDivisionsOneThroughThreeStandards)

/-- B-1.1, r. 8, s. 76. -/
def guaranteeContractOfferGate (verifiedApplicableVersion : Prop)
    (contractOffered compliantWithDivisionFour boardApproved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contractOffered → compliantWithDivisionFour ∧ boardApproved)

/-- B-1.1, r. 8, s. 77. -/
def guaranteeContractChangeGate (verifiedApplicableVersion : Prop)
    (changeMade compliesWithDivisionFour : Prop) : Prop :=
  verifiedApplicableVersion ∧ (changeMade → compliesWithDivisionFour)

/-- B-1.1, r. 8, s. 77.1. -/
def guaranteePlanPublicityDuty (verifiedApplicableVersion : Prop)
    (publicity separatesCompulsoryFromOtherPlans mentionsBoardApproval mentionsPartialFinancialProtection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicity → separatesCompulsoryFromOtherPlans ∧ mentionsBoardApproval ∧ mentionsPartialFinancialProtection)

/-- B-1.1, r. 8, s. 78. -/
def accreditationApplicationCoreGate (verifiedApplicableVersion : Prop)
    (managerFormFiled meetsDivisionConditions signedScheduleTwoAgreement holdsFraudAndMisappropriationSecurity : Prop) (securityDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (managerFormFiled ∧ meetsDivisionConditions ∧ signedScheduleTwoAgreement ∧ holdsFraudAndMisappropriationSecurity ∧ securityDollars = 20000)

/-- B-1.1, r. 8, s. 79. -/
def corporateChangeNoticeDuty (verifiedApplicableVersion : Prop)
    (enumeratedEntityChange notifiedManager : Prop) (daysAfterEvent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (enumeratedEntityChange → notifiedManager ∧ daysAfterEvent ≤ 30)

/-- B-1.1, r. 8, s. 80. -/
def accreditationCertificateIssuanceDuty (verifiedApplicableVersion : Prop)
    (allChapterConditionsMet managerIssuesCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allChapterConditionsMet → managerIssuesCertificate)

/-- B-1.1, r. 8, s. 81. -/
def accreditationCertificateNontransferability (verifiedApplicableVersion : Prop)
    (managerRemainsOwner holderTransfers : Prop) : Prop :=
  verifiedApplicableVersion ∧ (managerRemainsOwner ∧ ¬ holderTransfers)

/-- B-1.1, r. 8, s. 82. -/
def accreditationCertificateDisplayDuty (verifiedApplicableVersion : Prop)
    (holdsValidCertificate prominentlyDisplayedAtPrincipalQuebecEstablishment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holdsValidCertificate → prominentlyDisplayedAtPrincipalQuebecEstablishment)

/-- B-1.1, r. 8, s. 83. -/
def accreditationEntitlementLossNotice (verifiedApplicableVersion : Prop)
    (entitlementEnded notifiedManagerInWriting : Prop) (daysAfterEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (entitlementEnded → notifiedManagerInWriting ∧ daysAfterEnd ≤ 30)

/-- B-1.1, r. 8, s. 84. -/
def typeASecurityRule (verifiedApplicableVersion : Prop)
    (lessThanFourYearsInResidentialConstruction approvedSecurityForm : Prop) (holdsSubclassOneOneTwo : Bool) (securityDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (lessThanFourYearsInResidentialConstruction ∧ approvedSecurityForm ∧ (if holdsSubclassOneOneTwo then 100000 else 70000) ≤ securityDollars)

/-- B-1.1, r. 8, s. 85. -/
def typeBSecurityRule (verifiedApplicableVersion : Prop)
    (atLeastFourYearsInResidentialConstruction approvedSecurityForm : Prop) (holdsSubclassOneOneTwo : Bool) (securityDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (atLeastFourYearsInResidentialConstruction ∧ approvedSecurityForm ∧ (if holdsSubclassOneOneTwo then 70000 else 55000) ≤ securityDollars)

/-- B-1.1, r. 8, s. 87. -/
def largerDividedCoownershipAdditionalRecordsDuty (verifiedApplicableVersion : Prop)
    (plannedMultifamilyWorkInDividedCoownership requiredSupplementalRecordsSupplied : Prop) (privatePortions : Nat) : Prop :=
  verifiedApplicableVersion ∧ (plannedMultifamilyWorkInDividedCoownership ∧ 5 < privatePortions → requiredSupplementalRecordsSupplied)

/-- B-1.1, r. 8, s. 88. -/
def alternativeAccreditationConditionsGate (verifiedApplicableVersion : Prop)
    (requirementsNotMet financialCriteriaUnderSection84ImpossibleToCalculate technicalCompetenceConsidered : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((requirementsNotMet ∨ financialCriteriaUnderSection84ImpossibleToCalculate) ∧ technicalCompetenceConsidered)

/-- B-1.1, r. 8, s. 88.1. -/
def managerSupplementalInformationGate (verifiedApplicableVersion : Prop)
    (managerConsidersAppropriateBasedOnComplaintsOrFinancialCondition requestedInformationInListedCategory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (managerConsidersAppropriateBasedOnComplaintsOrFinancialCondition ∧ requestedInformationInListedCategory)

/-- B-1.1, r. 8, s. 89. -/
def contractorMembershipTerm (verifiedApplicableVersion : Prop)
    (years : Nat) : Prop :=
  verifiedApplicableVersion ∧ (years = 1)

/-- B-1.1, r. 8, s. 90. -/
def contractorMembershipEffectiveDate (verifiedApplicableVersion : Prop)
    (appropriateBoardLicenceIssued : Prop) (licenceIssueDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (appropriateBoardLicenceIssued ∧ effectiveDate = licenceIssueDate)

/-- B-1.1, r. 8, s. 91. -/
def contractorMembershipRenewalGate (verifiedApplicableVersion : Prop)
    (renewalApplicationSentToManager demonstratesAccreditationConditions paysRequiredFees : Prop) (daysBeforeExpiry : Nat) : Prop :=
  verifiedApplicableVersion ∧ (renewalApplicationSentToManager ∧ demonstratesAccreditationConditions ∧ paysRequiredFees ∧ 30 ≤ daysBeforeExpiry)

/-- B-1.1, r. 8, s. 92. -/
def lateContractorRenewalGate (verifiedApplicableVersion : Prop)
    (filedAfterOrdinaryDeadline beforeMembershipExpiry validReasonDemonstrated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (filedAfterOrdinaryDeadline ∧ beforeMembershipExpiry ∧ validReasonDemonstrated)

/-- B-1.1, r. 8, s. 93. -/
def membershipCancellationGrounds (verifiedApplicableVersion : Prop)
    (noLongerAccreditationEligible withholdingOrFalseDeclaration unpaidRequiredFees inadequateConstructionQuality requiredWorkOrRepairsIncomplete managerPaidDueToCoveredContractorDefault unlicensedSubcontractor coveredPriorAccreditedEntityDefault missingRequiredDocumentsGuaranteesOrSecurity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noLongerAccreditationEligible ∨ withholdingOrFalseDeclaration ∨ unpaidRequiredFees ∨ inadequateConstructionQuality ∨ requiredWorkOrRepairsIncomplete ∨ managerPaidDueToCoveredContractorDefault ∨ unlicensedSubcontractor ∨ coveredPriorAccreditedEntityDefault ∨ missingRequiredDocumentsGuaranteesOrSecurity)

/-- B-1.1, r. 8, s. 94. -/
def membershipEndsWithAppropriateLicenceLoss (verifiedApplicableVersion : Prop)
    (noLongerHoldsAppropriateLicence membershipEnded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noLongerHoldsAppropriateLicence → membershipEnded)

/-- B-1.1, r. 8, s. 95. -/
def postDeathBusinessContinuationGate (verifiedApplicableVersion : Prop)
    (certificateHolderDied statutorySuccessorOrRepresentative : Prop) (daysAfterDeath : Nat) : Prop :=
  verifiedApplicableVersion ∧ (certificateHolderDied ∧ statutorySuccessorOrRepresentative ∧ daysAfterDeath ≤ 90)

end QuebecLaw.ResidentialGuarantee.Provisions090To118
