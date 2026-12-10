namespace QuebecLaw.ExecutiveCouncil.Provisions042To081

/-- M-30, s. 3.30. -/
def communityActionFundPurpose (verifiedApplicableVersion : Prop)
    (primaryIndependentCommunityAssistance subsidiaryInternationalHumanitarianAssistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (primaryIndependentCommunityAssistance ∧ subsidiaryInternationalHumanitarianAssistance)

/-- M-30, s. 3.32. -/
def communityActionFundAdministrator (verifiedApplicableVersion : Prop)
    (primeMinister alternateMinisterDesignatedUnderExecutivePowerAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (primeMinister ∨ alternateMinisterDesignatedUnderExecutivePowerAct)

inductive CommunityActionCredit where
  | qualifyingGiftLegacyOrContribution
  | financeAdvanceUnderFinancialAdministrationActSection54
  | ministerTransferFromDesignatedAppropriation

/-- M-30, s. 3.33. -/
def communityActionFundCrediting (verifiedApplicableVersion : Prop)
    (source : CommunityActionCredit) (credited : CommunityActionCredit → Prop) : Prop :=
  verifiedApplicableVersion ∧ (credited source)

/-- M-30, s. 3.35. -/
def communityActionFundBorrowingRestriction (verifiedApplicableVersion : Prop)
    (ministerActingForFund turnsToFinanceMinisterForFinancingFundSums : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerActingForFund → ¬ turnsToFinanceMinisterForFinancingFundSums)

/-- M-30, s. 3.36. -/
def communityActionFundHumanitarianAssistanceGate (verifiedApplicableVersion : Prop)
    (ministerActingForFund coveredInternationalHumanitarianAssistance moniesNotExclusivelyAllocatedToIndependentCommunityAction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerActingForFund ∧ coveredInternationalHumanitarianAssistance ∧ moniesNotExclusivelyAllocatedToIndependentCommunityAction)

/-- M-30, s. 3.37. -/
def communityActionFundDebitDuty (verifiedApplicableVersion : Prop)
    (paymentUnderSection3Point36 debitedFromFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentUnderSection3Point36 → debitedFromFund)

/-- M-30, s. 3.41. -/
def communityActionFundAssemblyReportDuty (verifiedApplicableVersion : Prop)
    (reportTabledForFiscalYear assemblyCommitteeDesignatesReviewCommittee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportTabledForFiscalYear ∧ assemblyCommitteeDesignatesReviewCommittee)

/-- M-30, s. 3.41.1. -/
def capitaleNationaleFundPurpose (verifiedApplicableVersion : Prop)
    (contributesToRegionalDynamismVitalityDevelopmentGrowthOrInfluence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contributesToRegionalDynamismVitalityDevelopmentGrowthOrInfluence)

/-- M-30, s. 3.41.2. -/
def capitaleNationaleFundAdministrator (verifiedApplicableVersion : Prop)
    (premier ministerDesignatedUnderExecutivePowerAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (premier ∨ ministerDesignatedUnderExecutivePowerAct)

/-- M-30, s. 3.41.3. -/
def capitaleNationaleFundCrediting (verifiedApplicableVersion : Prop)
    (fundPurposeGiftLegacyOrContribution ministerialTransferFromDesignatedParliamentaryAppropriation creditedToFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((fundPurposeGiftLegacyOrContribution ∨ ministerialTransferFromDesignatedParliamentaryAppropriation) → creditedToFund)

/-- M-30, s. 3.41.4. -/
def capitaleNationaleFundBorrowingRestriction (verifiedApplicableVersion : Prop)
    (ministerActingForRegionalFund seeksFinancingFundSumsFromFinanceMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerActingForRegionalFund → ¬ seeksFinancingFundSumsFromFinanceMinister)

/-- M-30, s. 3.41.5. -/
def capitaleNationaleAssistanceAndDebit (verifiedApplicableVersion : Prop)
    (regionalDevelopmentOrInfluencePurpose assistanceGranted fundsDebited : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regionalDevelopmentOrInfluencePurpose ∧ (assistanceGranted → fundsDebited))

/-- M-30, s. 3.41.5.1. -/
def capitaleNationaleFundDelegationGate (verifiedApplicableVersion : Prop)
    (agreementSetsRolesAndResponsibilities eligibleDelegate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementSetsRolesAndResponsibilities ∧ eligibleDelegate)

/-- M-30, s. 3.41.6. -/
def capitaleNationaleFundAnnualReportingDuty (verifiedApplicableVersion : Prop)
    (annualReportTabled detailedProjectsAmountsAndRecipients assemblyCommitteeDesignatesReviewCommittee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualReportTabled ∧ detailedProjectsAmountsAndRecipients ∧ assemblyCommitteeDesignatesReviewCommittee)

/-- M-30, s. 3.42. -/
def indigenousAffairsDivisionAdministrator (verifiedApplicableVersion : Prop)
    (primeMinister ministerDesignatedUnderExecutivePowerAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (primeMinister ∨ ministerDesignatedUnderExecutivePowerAct)

/-- M-30, s. 3.43. -/
def indigenousAffairsAgreementMission (verifiedApplicableVersion : Prop)
    (promotesHarmoniousRelationsAndDevelopment responsibleForIndigenousAffairsAgreements : Prop) : Prop :=
  verifiedApplicableVersion ∧ (promotesHarmoniousRelationsAndDevelopment ∧ responsibleForIndigenousAffairsAgreements)

/-- M-30, s. 3.44. -/
def indigenousAffairsPolicyDuty (verifiedApplicableVersion : Prop)
    (ministerDevelopsProposesAndImplementsPolicy policyFostersRelationsAndImprovesConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDevelopsProposesAndImplementsPolicy ∧ policyFostersRelationsAndImprovesConditions)

/-- M-30, s. 3.45. -/
def indigenousDevelopmentProgramApproval (verifiedApplicableVersion : Prop)
    (coveredDevelopmentAssistanceProgram governmentApproved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDevelopmentAssistanceProgram → governmentApproved)

/-- M-30, s. 3.46. -/
def indigenousAffairsAdviceAndCoordinationDuty (verifiedApplicableVersion : Prop)
    (advisesGovernment coordinatesAllGovernmentActionOnIndigenousAffairs : Prop) : Prop :=
  verifiedApplicableVersion ∧ (advisesGovernment ∧ coordinatesAllGovernmentActionOnIndigenousAffairs)

/-- M-30, s. 3.47. -/
def indigenousAffairsPublicInformationDuty (verifiedApplicableVersion : Prop)
    (providesGeneralInformationToIndigenousPeople informsPublicAboutGovernmentPolicies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (providesGeneralInformationToIndigenousPeople ∧ informsPublicAboutGovernmentPolicies)

/-- M-30, s. 3.48. -/
def indigenousAgreementNegotiationAndImplementationDuty (verifiedApplicableVersion : Prop)
    (agreementBetweenCoveredPublicAndIndigenousParties respectsOtherMinisterialResponsibilities ministerOverseesNegotiation ministerEnsuresImplementation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementBetweenCoveredPublicAndIndigenousParties → respectsOtherMinisterialResponsibilities ∧ ministerOverseesNegotiation ∧ ministerEnsuresImplementation)

/-- M-30, s. 3.49. -/
def indigenousAgreementApprovalAndSignature (verifiedApplicableVersion : Prop)
    (coveredSection3Point48Agreement valid governmentApproved ministerSigned authorizedDelegateSigned ministerAuthorizedDelegateInWriting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection3Point48Agreement ∧ valid → governmentApproved ∧ (ministerSigned ∨ (authorizedDelegateSigned ∧ ministerAuthorizedDelegateInWriting)))

/-- M-30, s. 3.50. -/
def indigenousAgreementOtherSignatoryDuty (verifiedApplicableVersion : Prop)
    (otherPersonEmpoweredByLaw noContraryGovernmentOrder agreementEffective otherPersonSigned : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherPersonEmpoweredByLaw ∧ noContraryGovernmentOrder ∧ agreementEffective → otherPersonSigned)

/-- M-30, s. 3.51. -/
def indigenousAgreementSoleMinisterSubstitution (verifiedApplicableVersion : Prop)
    (coveredAgreement otherPersonEmpoweredToConclude governmentAuthorizedMinisterAsSoleSignatory ministerSignatureEquivalent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgreement ∧ otherPersonEmpoweredToConclude ∧ governmentAuthorizedMinisterAsSoleSignatory → ministerSignatureEquivalent)

/-- M-30, s. 3.52. -/
def indigenousAgreementExemptionGate (verifiedApplicableVersion : Prop)
    (governmentDesignatesAgreementOrClass withinDeterminedExtent meetsGovernmentConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentDesignatesAgreementOrClass ∧ withinDeterminedExtent ∧ meetsGovernmentConditions)

/-- M-30, s. 3.53. -/
def indigenousAgreementOriginalDepositaryDuty (verifiedApplicableVersion : Prop)
    (coveredAgreement exemptionForTrueCopyOfIntergovernmentalOrInternationalAgreement ministerHoldsOriginal : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgreement ∧ ¬ exemptionForTrueCopyOfIntergovernmentalOrInternationalAgreement → ministerHoldsOriginal)

/-- M-30, s. 4. -/
def departmentAnnualActivitiesReportTabling (verifiedApplicableVersion : Prop)
    (assemblyInSession tabledWithinSixMonthsOfYearEnd tabledWithinThirtyDaysOfNextOpeningOrResumption : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((assemblyInSession → tabledWithinSixMonthsOfYearEnd) ∧ (¬ assemblyInSession → tabledWithinThirtyDaysOfNextOpeningOrResumption))

/-- M-30, s. 4.1. If the Assembly is not sitting, the deadline runs from resumption. -/
def intergovernmentalAndIndigenousReportsTabling (verifiedApplicableVersion : Prop)
    (assemblyInSession tabledWithinSixMonthsOfYearEnd tabledWithinThirtyDaysOfResumption : Prop) : Prop :=
  verifiedApplicableVersion ∧
    ((assemblyInSession → tabledWithinSixMonthsOfYearEnd) ∧
      (¬ assemblyInSession → tabledWithinThirtyDaysOfResumption))

end QuebecLaw.ExecutiveCouncil.Provisions042To081
