namespace QuebecLaw.PetroleumProducts.Provisions060To118

/-- P-30.01, s. 67. -/
def belowCostFuelRetailPresumption
    (verifiedEditionApplicability : Prop) (coveredZoneAndRetailProduct : Prop) (retailPrice ramp transport taxes applicableOperatingCosts : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredZoneAndRetailProduct ∧ retailPrice < ramp + transport + taxes + applicableOperatingCosts)

/-- P-30.01, s. 67.1. -/
def merchantPricePublicationRequired
    (verifiedEditionApplicability : Prop) (coveredMerchant northOf55 onAnticosti otherRegulatoryExemption : Prop) (annualLitres : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredMerchant ∧ 500000 ≤ annualLitres ∧ ¬ (northOf55 ∨ onAnticosti ∨ otherRegulatoryExemption))

/-- P-30.01, s. 68. -/
def petroleumPriceOrderAvailable
    (verifiedEditionApplicability : Prop) (governmentFindsPublicInterest byOrderInCouncil federalTaxOrDutyComponent : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentFindsPublicInterest ∧ byOrderInCouncil ∧ ¬ federalTaxOrDutyComponent)

/-- P-30.01, s. 69. -/
def petroleumContractPriceAmendmentRequired
    (verifiedEditionApplicability : Prop) (coveredContract : Prop) (contractPrice orderMaximum : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredContract ∧ orderMaximum < contractPrice)

/-- P-30.01, s. 70. -/
def petroleumInformationOrderAvailable
    (verifiedEditionApplicability : Prop) (ministerIssues coversSalesOrDistribution excludesGasoline : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerIssues ∧ coversSalesOrDistribution ∧ excludesGasoline)

/-- P-30.01, s. 71. -/
def ministerialOrderCompliance (verifiedEditionApplicability : Prop) (orderGiven orderCompliedWith : Prop) : Prop :=
  verifiedEditionApplicability ∧ (orderGiven → orderCompliedWith)

/-- P-30.01, s. 72. -/
def ministerialOrderReplyProhibited
    (verifiedEditionApplicability : Prop) (replyToMinisterialOrder falseOrMisleadingMadeOrConsented : Prop) : Prop :=
  verifiedEditionApplicability ∧ (replyToMinisterialOrder ∧ falseOrMisleadingMadeOrConsented)

/-- P-30.01, s. 73. -/
def petroleumTransactionOverCeilingProhibited
    (verifiedEditionApplicability : Prop) (coveredQuebecSaleOrDistribution : Prop) (price orderMaximum : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredQuebecSaleOrDistribution ∧ orderMaximum < price)

/-- P-30.01, s. 74. -/
def petroleumDocumentInterferenceProhibited
    (verifiedEditionApplicability : Prop) (relatesToCoveredSaleOrDistribution destroyedAlteredMutilatedOrConcealed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (relatesToCoveredSaleOrDistribution ∧ destroyedAlteredMutilatedOrConcealed)

/-- P-30.01, s. 75. -/
def falseEntryProhibited (verifiedEditionApplicability : Prop) (falseOrMisleadingEntry madeOrConsented : Prop) : Prop :=
  verifiedEditionApplicability ∧ (falseOrMisleadingEntry ∧ madeOrConsented)

/-- P-30.01, s. 76. -/
def requiredEntryOmissionProhibited (verifiedEditionApplicability : Prop) (entryInRegisterOrAccounts omittedOrConsented : Prop) : Prop :=
  verifiedEditionApplicability ∧ (entryInRegisterOrAccounts ∧ omittedOrConsented)

/-- P-30.01, s. 87. -/
def petroleumInspectionDesignationAuthorized
    (verifiedEditionApplicability : Prop) (forSection671 : Bool) (regieChairWrittenDesignation ministerStaffDesignation ministerWrittenOutsideAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (if forSection671 then regieChairWrittenDesignation else ministerStaffDesignation ∨ ministerWrittenOutsideAuthorization)

/-- P-30.01, s. 88. -/
def petroleumInspectorEntryAvailable
    (verifiedEditionApplicability : Prop) (compliancePurpose reasonableTime qualifyingLocation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (compliancePurpose ∧ reasonableTime ∧ qualifyingLocation)

/-- P-30.01, s. 89. -/
def petroleumInspectorIdentityDuty (verifiedEditionApplicability : Prop) (requested identified signedCertificateProduced : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requested → identified ∧ signedCertificateProduced)

/-- P-30.01, s. 90. -/
def noncompliantProductBanAvailable
    (verifiedEditionApplicability : Prop) (inspectorCommissionedReport findsFailureToMeetPrescribedStandards : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inspectorCommissionedReport ∧ findsFailureToMeetPrescribedStandards)

/-- P-30.01, s. 91. -/
def productBanMustBeLifted
    (verifiedEditionApplicability : Prop) (ministerSatisfiedProductNowCompliant ministerSatisfiedResiduesDisposedLawfully : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerSatisfiedProductNowCompliant ∧ ministerSatisfiedResiduesDisposedLawfully)

/-- P-30.01, s. 92. -/
def substituteCorrectionAvailable
    (verifiedEditionApplicability : Prop) (permitOrCertificateHolder noticeSpecifiesIrregularitiesAndTime failureWithinAllowedTime : Prop) : Prop :=
  verifiedEditionApplicability ∧ (permitOrCertificateHolder ∧ noticeSpecifiesIrregularitiesAndTime ∧ failureWithinAllowedTime)

/-- P-30.01, s. 94. -/
def inspectorInterferenceProhibited
    (verifiedEditionApplicability : Prop) (coveredInspectorOrInvestigator inPerformance prohibitedHindranceDeceptionOrRefusal : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredInspectorOrInvestigator ∧ inPerformance ∧ prohibitedHindranceDeceptionOrRefusal)

/-- P-30.01, s. 95. -/
def petroleumOfficialActsProsecutionExcluded
    (verifiedEditionApplicability : Prop) (inspectorOrInvestigator goodFaith officialDuties : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inspectorOrInvestigator ∧ goodFaith ∧ officialDuties)

/-- P-30.01, s. 96. -/
def environmentalPetroleumRegulationRecommendationRequired
    (verifiedEditionApplicability : Prop) (paragraph2Or3 : Prop) (portfolioAndEnvironmentMinistersRecommend : Prop) : Prop :=
  verifiedEditionApplicability ∧ (paragraph2Or3 → portfolioAndEnvironmentMinistersRecommend)

/-- P-30.01, s. 97. -/
def petroleumRegulatoryVariationPermitted
    (verifiedEditionApplicability : Prop) (productOrComponent modeOfUse territory userClass : Prop) : Prop :=
  verifiedEditionApplicability ∧ (productOrComponent ∨ modeOfUse ∨ territory ∨ userClass)

/-- P-30.01, s. 99. -/
def section15OrdinaryFineWithinRange (verifiedEditionApplicability : Prop) (naturalPerson : Bool) (fine : Nat) : Prop :=
  verifiedEditionApplicability ∧ (if naturalPerson then 5000 ≤ fine ∧ fine ≤ 125000 else 10000 ≤ fine ∧ fine ≤ 250000)

/-- P-30.01, s. 100. -/
def merchantPriceReportingFineWithinRange (verifiedEditionApplicability : Prop) (naturalPerson : Bool) (fine : Nat) : Prop :=
  verifiedEditionApplicability ∧ (if naturalPerson then 1000 ≤ fine ∧ fine ≤ 2000 else 2000 ≤ fine ∧ fine ≤ 4000)

/-- P-30.01, s. 103. -/
def generalPetroleumOffenceGround
    (verifiedEditionApplicability : Prop) (enumeratedStatutoryBreach prohibitedFalseDataOrStatement prescribedRegulatoryOffence : Prop) : Prop :=
  verifiedEditionApplicability ∧ (enumeratedStatutoryBreach ∨ prohibitedFalseDataOrStatement ∨ prescribedRegulatoryOffence)

/-- P-30.01, s. 106. -/
def regulatoryFineMaximumValid (verifiedEditionApplicability : Prop) (naturalPerson : Bool) (maximum : Nat) : Prop :=
  verifiedEditionApplicability ∧ (maximum ≤ (if naturalPerson then 125000 else 250000))

/-- P-30.01, s. 107. -/
def subsequentOffenceFineDoubled (verifiedEditionApplicability : Prop) (originalFine subsequentFine : Nat) : Prop :=
  verifiedEditionApplicability ∧ (subsequentFine = 2 * originalFine)

/-- P-30.01, s. 108. -/
def financialGainFineBounds
    (verifiedEditionApplicability : Prop) (ordinaryMinimum ordinaryMaximum financialGain adjustedMinimum adjustedMaximum : Nat) : Prop :=
  verifiedEditionApplicability ∧ (adjustedMinimum = max ordinaryMinimum financialGain ∧
    adjustedMaximum = max ordinaryMaximum (2 * financialGain))

/-- P-30.01, s. 109. -/
def courtCorrectiveOrderAvailable (verifiedEditionApplicability : Prop) (offenderConvicted correctionRelatesToFailure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (offenderConvicted ∧ correctionRelatesToFailure)

/-- P-30.01, s. 110. -/
def continuedOffenceCountingCompliant
    (verifiedEditionApplicability : Prop) (offenceUnder99Or103Or106 : Prop) (days numberOfOffences : Nat) : Prop :=
  verifiedEditionApplicability ∧ (offenceUnder99Or103Or106 ∧ 1 < days ∧ numberOfOffences = days)

/-- P-30.01, s. 111. -/
def derivativeOffencePredicate
    (verifiedEditionApplicability : Prop) (coveredRole failureOfReasonableSteps authorizedOrParticipated : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredRole ∧ (failureOfReasonableSteps ∨ authorizedOrParticipated))

/-- P-30.01, s. 112. -/
def petroleumAnalystReportAccepted (verifiedEditionApplicability : Prop) (recognizedAnalystSigned contraryEvidence : Prop) : Prop :=
  verifiedEditionApplicability ∧ (recognizedAnalystSigned ∧ ¬ contraryEvidence)

/-- P-30.01, s. 113. -/
def petroleumProsecutionLimitationSatisfied (verifiedEditionApplicability : Prop) (withinTwoYearsOfApplicableAnchor : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinTwoYearsOfApplicableAnchor)

/-- P-30.01, s. 114. -/
def ministerialDelegationEffective (verifiedEditionApplicability : Prop) (orderPublished laterApplicableDateReached : Prop) : Prop :=
  verifiedEditionApplicability ∧ (orderPublished ∧ laterApplicableDateReached)

/-- P-30.01, s. 114.1. -/
def petroleumInstallationDataAccessAvailable
    (verifiedEditionApplicability : Prop) (forSection1Paragraph1 fromRegieDuBatiment coveredPermitOrEquipmentData : Prop) : Prop :=
  verifiedEditionApplicability ∧ (forSection1Paragraph1 ∧ fromRegieDuBatiment ∧ coveredPermitOrEquipmentData)

/-- P-30.01, s. 115. -/
def unpaidPetroleumFeeInterestRule
    (verifiedEditionApplicability : Prop) (feeUnpaid prescribedTaxAdministrationRate monthlyCapitalization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (feeUnpaid ∧ prescribedTaxAdministrationRate ∧ monthlyCapitalization)

/-- P-30.01, s. 116. -/
def petroleumActAdministrativeMinister (verifiedEditionApplicability : Prop) (designatedEconomyInnovationAndEnergyMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (designatedEconomyInnovationAndEnergyMinister)

end QuebecLaw.PetroleumProducts.Provisions060To118
