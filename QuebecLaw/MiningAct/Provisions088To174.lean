namespace QuebecLaw.MiningAct.Provisions088To174

/-- M-13.1, s. 69. -/
def explorationAuthorizationIssuance
    (verifiedVersionApplicability : Prop) (prescribedFeesPaid requiredGuaranteeFurnished regulatoryConditionsMet : Prop) : Prop :=
  verifiedVersionApplicability ∧ (prescribedFeesPaid ∧ requiredGuaranteeFurnished ∧ regulatoryConditionsMet)

/-- M-13.1, s. 69.1. -/
def ministryMayImposeExplorationConditions
    (verifiedVersionApplicability : Prop) (section69Authorization ministerDeemsNecessary : Prop) : Prop :=
  verifiedVersionApplicability ∧ (section69Authorization ∧ ministerDeemsNecessary)

/-- M-13.1, s. 69.2. -/
def explorationAuthorizationTermYears (verifiedVersionApplicability : Prop) (years : Nat) : Prop :=
  verifiedVersionApplicability ∧ (years = 3)

/-- M-13.1, s. 70. -/
def workNearStateImprovementAuthorized
    (verifiedVersionApplicability : Prop) (improvementOrSection239Disposition ministerAuthorized termsComplied : Prop) : Prop :=
  verifiedVersionApplicability ∧ (improvementOrSection239Disposition ∧ ministerAuthorized ∧ termsComplied)

/-- M-13.1, s. 71. -/
def stateWorksStoneException (verifiedVersionApplicability : Prop) (stoneOnStateLand usedForStateConstructionOrMaintenance : Prop) : Prop :=
  verifiedVersionApplicability ∧ (stoneOnStateLand ∧ usedForStateConstructionOrMaintenance)

/-- M-13.1, s. 72. -/
def explorationWorkReportCore
    (verifiedVersionApplicability : Prop) (beforeOrAtExpiry allWorkReported prescribedFormAndAttachments : Prop) : Prop :=
  verifiedVersionApplicability ∧ (beforeOrAtExpiry ∧ allWorkReported ∧ prescribedFormAndAttachments)

/-- M-13.1, s. 73. -/
def renewalShortfallPaymentOption
    (verifiedVersionApplicability : Prop) (workDoneAndReportedTimely : Prop) (reportedCost minimumCost payment : Nat) : Prop :=
  verifiedVersionApplicability ∧ (workDoneAndReportedTimely ∧
    90 * minimumCost ≤ 100 * reportedCost ∧ reportedCost ≤ minimumCost ∧ payment = 2 * (minimumCost - reportedCost))

/-- M-13.1, s. 74. -/
def explorationWorkRefusalAvailable
    (verifiedVersionApplicability : Prop) (incompleteOrNonconforming costsUncorroborated spendingPurposeUnshown falseOrFalsified previouslyAccepted : Prop) : Prop :=
  verifiedVersionApplicability ∧ (incompleteOrNonconforming ∨ costsUncorroborated ∨ spendingPurposeUnshown ∨ falseOrFalsified ∨ previouslyAccepted)

/-- M-13.1, s. 75. -/
def sameRightExcessCreditTermEligible
    (verifiedVersionApplicability : Prop) (qualifyingExcess specialConversionRulesSatisfied : Prop) (termsAfterOriginal : Nat) : Prop :=
  verifiedVersionApplicability ∧ (qualifyingExcess ∧
    specialConversionRulesSatisfied ∧ 1 ≤ termsAfterOriginal ∧ termsAfterOriginal ≤ 6)

/-- M-13.1, s. 76. -/
def otherRightExcessTransferEligible
    (verifiedVersionApplicability : Prop) (beforeExpiry onlyNecessaryAmount whollyWithinPrescribedCircle : Prop) : Prop :=
  verifiedVersionApplicability ∧ (beforeExpiry ∧ onlyNecessaryAmount ∧ whollyWithinPrescribedCircle)

/-- M-13.1, s. 78. -/
def registeredPromiseExcessCreditEligible
    (verifiedVersionApplicability : Prop) (excessSpentByHolder registeredPromiseToPurchase section76Complied : Prop) : Prop :=
  verifiedVersionApplicability ∧ (excessSpentByHolder ∧ registeredPromiseToPurchase ∧ section76Complied)

/-- M-13.1, s. 79. -/
def insufficientWorkRenewalAmendmentTimely
    (verifiedVersionApplicability : Prop) (notifiedOfInsufficiency : Prop) (daysAfterNotice : Nat) : Prop :=
  verifiedVersionApplicability ∧ (notifiedOfInsufficiency ∧ daysAfterNotice ≤ 15)

/-- M-13.1, s. 80. -/
def priorWorkMayCreditCurrentTerm (verifiedVersionApplicability : Prop) (withinTwentyFourMonthsOfApplicableAnchor reported : Prop) : Prop :=
  verifiedVersionApplicability ∧ (withinTwentyFourMonthsOfApplicableAnchor ∧ reported)

/-- M-13.1, s. 80.1. -/
def firstTermTransferCompliant (verifiedVersionApplicability : Prop) (ministerAuthorized ministerForm section72WorkDone : Prop) : Prop :=
  verifiedVersionApplicability ∧ (ministerAuthorized ∧ ministerForm ∧ section72WorkDone)

/-- M-13.1, s. 81. -/
def priorSurveyWorkCreditableToFirstTerm
    (verifiedVersionApplicability : Prop) (listedWork onCoveredParcel withinPreFilingTwentyFourMonths includedInReport : Prop) : Prop :=
  verifiedVersionApplicability ∧ (listedWork ∧ onCoveredParcel ∧ withinPreFilingTwentyFourMonths ∧ includedInReport)

/-- M-13.1, s. 81.1. -/
def qualifiedDiscoveryDeclarationTimely
    (verifiedVersionApplicability : Prop) (qualifyingDiscovery declaredToBothMinisters : Prop) (daysSinceDiscovery : Nat) : Prop :=
  verifiedVersionApplicability ∧ (qualifyingDiscovery ∧ declaredToBothMinisters ∧ daysSinceDiscovery ≤ 90)

/-- M-13.1, s. 82. -/
def publicUtilityCessationTerminationRequired
    (verifiedVersionApplicability : Prop) (publicUtilityCessation sixMonthsElapsed ministerFindsCessationMustContinue : Prop) : Prop :=
  verifiedVersionApplicability ∧ (publicUtilityCessation ∧ sixMonthsElapsed ∧ ministerFindsCessationMustContinue)

/-- M-13.1, s. 83. -/
def explorationRightAbandonmentEffective
    (verifiedVersionApplicability : Prop) (writtenNotice filedWithRegistrar registrarRegistered : Prop) : Prop :=
  verifiedVersionApplicability ∧ (writtenNotice ∧ filedWithRegistrar ∧ registrarRegistered)

/-- M-13.1, s. 83.2. -/
def stakedConversionApplicationCore
    (verifiedVersionApplicability : Prop) (heldStakedRight usesMinisterForm prescribedInformationAndDocuments : Prop) : Prop :=
  verifiedVersionApplicability ∧ (heldStakedRight ∧ usesMinisterForm ∧ prescribedInformationAndDocuments)

/-- M-13.1, s. 83.3. -/
def singleConversionExpiryCarriedOver (verifiedVersionApplicability : Prop) (oldExpiry newExpiry : Nat) : Prop :=
  verifiedVersionApplicability ∧ (oldExpiry = newExpiry)

/-- M-13.1, s. 83.4. -/
def conversionExcessAllocated
    (verifiedVersionApplicability : Prop) (convertedRights receivesApportionedExcess underRegulatoryTerms : Prop) : Prop :=
  verifiedVersionApplicability ∧ (convertedRights ∧ receivesApportionedExcess ∧ underRegulatoryTerms)

/-- M-13.1, s. 83.5. -/
def conversionTermCountRequired (verifiedVersionApplicability : Prop) (convertedRight firstRenewalAfterConversion : Prop) : Prop :=
  verifiedVersionApplicability ∧ (convertedRight ∧ ¬ firstRenewalAfterConversion)

/-- M-13.1, s. 83.6.1. -/
def ministerialStakedConversionAvailable (verifiedVersionApplicability : Prop) (stakedRight conformsToConversionRules : Prop) : Prop :=
  verifiedVersionApplicability ∧ (stakedRight ∧ conformsToConversionRules)

/-- M-13.1, s. 83.14. -/
def mapRightsAmalgamationAvailable (verifiedVersionApplicability : Prop) (contiguous rightsWithinDeterminedParcel : Prop) : Prop :=
  verifiedVersionApplicability ∧ (contiguous ∧ rightsWithinDeterminedParcel)

/-- M-13.1, s. 83.15. -/
def mapRightReplacementAvailable
    (verifiedVersionApplicability : Prop) (areaOrFormDiffersFromRegisteredClass newParcelsTendToConform : Prop) : Prop :=
  verifiedVersionApplicability ∧ (areaOrFormDiffersFromRegisteredClass ∧ newParcelsTendToConform)

/-- M-13.1, s. 98. -/
def preliminaryMarketStudyTimely
    (verifiedVersionApplicability : Prop) (applicableToHolder sentBeforeImpactAssessmentDeadline : Prop) : Prop :=
  verifiedVersionApplicability ∧ (applicableToHolder ∧ sentBeforeImpactAssessmentDeadline)

/-- M-13.1, s. 99. -/
def restorationPlanDisclosureCompliant
    (verifiedVersionApplicability : Prop) (asSubmittedForApproval madePublic enteredMiningRightsRegister : Prop) : Prop :=
  verifiedVersionApplicability ∧ (asSubmittedForApproval ∧ madePublic ∧ enteredMiningRightsRegister)

/-- M-13.1, s. 100. -/
def miningTitleRequiredAndHeld
    (verifiedVersionApplicability : Prop) (nonSurfaceMinerals priorMinisterialLease formerActConcession : Prop) : Prop :=
  verifiedVersionApplicability ∧ (nonSurfaceMinerals → priorMinisterialLease ∨ formerActConcession)

/-- M-13.1, s. 101. -/
def miningLeaseIssuanceCore
    (verifiedVersionApplicability : Prop) (landSubjectToExplorationRight restorationApproved guaranteeProvided certifiedFeasibility requiredEnvironmentalAuthorization requiredMarketStudy requestedDocumentsProvided rentalAndRegulationsSatisfied : Prop) : Prop :=
  verifiedVersionApplicability ∧ (landSubjectToExplorationRight ∧
    restorationApproved ∧ guaranteeProvided ∧ certifiedFeasibility ∧ requiredEnvironmentalAuthorization ∧ requiredMarketStudy ∧ requestedDocumentsProvided ∧ rentalAndRegulationsSatisfied)

/-- M-13.1, s. 101.0.1. -/
def miningLeaseConditionsAvailable
    (verifiedVersionApplicability : Prop) (reconcilesUsesOrConserves publicInterest stateReservedSubstances quebecSpinoffs : Prop) : Prop :=
  verifiedVersionApplicability ∧ (reconcilesUsesOrConserves ∨ publicInterest ∨ stateReservedSubstances ∨ quebecSpinoffs)

/-- M-13.1, s. 101.0.3. -/
def monitoringCommitteeEstablishmentCompliant
    (verifiedVersionApplicability : Prop) (sameProjectCommitteeAlreadyExists established : Prop) (daysAfterLease : Nat) : Prop :=
  verifiedVersionApplicability ∧ (sameProjectCommitteeAlreadyExists ∨ (established ∧ daysAfterLease ≤ 30))

/-- M-13.1, s. 101.1. -/
def miningLeasePostponementAvailable
    (verifiedVersionApplicability : Prop) (existingExclusiveSurfaceLease consentObtained compensationApplicationFiled : Prop) : Prop :=
  verifiedVersionApplicability ∧ (existingExclusiveSurfaceLease ∧ ¬ consentObtained ∧ ¬ compensationApplicationFiled)

/-- M-13.1, s. 102. -/
def miningLeasePerimeterCompliant (verifiedVersionApplicability : Prop) (onePerimeter approvedLargerArea : Prop) (hectares : Nat) : Prop :=
  verifiedVersionApplicability ∧ (onePerimeter ∧ (hectares ≤ 100 ∨ approvedLargerArea))

/-- M-13.1, s. 103. -/
def residualExplorationArea (verifiedVersionApplicability : Prop) (original leased residual : Nat) : Prop :=
  verifiedVersionApplicability ∧ (leased ≤ original ∧ residual = original - leased)

/-- M-13.1, s. 104. -/
def ordinaryMiningLeaseInitialTerm (verifiedVersionApplicability : Prop) (tailingsOnly : Bool) (years : Nat) : Prop :=
  verifiedVersionApplicability ∧ (if tailingsOnly then years ≤ 10 else years = 20)

/-- M-13.1, s. 104.1. -/
def miningLeaseAreaIncreaseCore
    (verifiedVersionApplicability : Prop) (contiguous applicantHoldsExplorationRight commercialProduction restorationAndEnvironmentApprovals rentalAndRegulationsSatisfied : Prop) : Prop :=
  verifiedVersionApplicability ∧ (contiguous ∧
    applicantHoldsExplorationRight ∧ commercialProduction ∧ restorationAndEnvironmentApprovals ∧ rentalAndRegulationsSatisfied)

/-- M-13.1, s. 105. -/
def stateLandSurfaceUseCompliant
    (verifiedVersionApplicability : Prop) (miningUse leaseAndStatuteConditions section235ConditionsIfApplicable : Prop) : Prop :=
  verifiedVersionApplicability ∧ (miningUse ∧ leaseAndStatuteConditions ∧ section235ConditionsIfApplicable)

/-- M-13.1, s. 106. -/
def watercourseReservedFromLease
    (verifiedVersionApplicability : Prop) (ordinaryFlowDuringSixMonths : Prop) (naturalKilowatts : Nat) : Prop :=
  verifiedVersionApplicability ∧ (ordinaryFlowDuringSixMonths ∧ 225 ≤ naturalKilowatts)

/-- M-13.1, s. 107. -/
def watercourseReservedFromConcession (verifiedVersionApplicability : Prop) (onOrAfterMarch151928 : Prop) (naturalKilowatts : Nat) : Prop :=
  verifiedVersionApplicability ∧ (onOrAfterMarch151928 ∧ 110 ≤ naturalKilowatts)

/-- M-13.1, s. 108. -/
def miningConcessionSubstanceExcluded (verifiedVersionApplicability : Prop) (ungrantedSandGravel petroleum naturalGas brine : Prop) : Prop :=
  verifiedVersionApplicability ∧ (ungrantedSandGravel ∨ petroleum ∨ naturalGas ∨ brine)

/-- M-13.1, s. 109. -/
def lesseeStateSandAndGravelUseAllowed
    (verifiedVersionApplicability : Prop) (forMining usesStateSandGravel thirdPartyExclusiveSurfaceLease : Prop) : Prop :=
  verifiedVersionApplicability ∧ (forMining ∧ usesStateSandGravel ∧ ¬ thirdPartyExclusiveSurfaceLease)

/-- M-13.1, s. 110. -/
def stateReserveArea (verifiedVersionApplicability : Prop) (affectedStateLand reservedArea : Nat) : Prop :=
  verifiedVersionApplicability ∧ (100 * reservedArea = 5 * affectedStateLand)

/-- M-13.1, s. 111. -/
def stateWorksMaterialsException
    (verifiedVersionApplicability : Prop) (stoneOrInertTailings onStateLand forStateConstructionOrMaintenance : Prop) : Prop :=
  verifiedVersionApplicability ∧ (stoneOrInertTailings ∧ onStateLand ∧ forStateConstructionOrMaintenance)

/-- M-13.1, s. 114. -/
def concessionLotWithdrawn
    (verifiedVersionApplicability : Prop) (alienatedUnderThenApplicableMiningAct transferProtectedBySection361 : Prop) : Prop :=
  verifiedVersionApplicability ∧ (alienatedUnderThenApplicableMiningAct ∨ transferProtectedBySection361)

/-- M-13.1, s. 115.1. -/
def additionalStateLandActsApply (verifiedVersionApplicability : Prop) (onOrAfterJune171998 stateLandUnderConcession : Prop) : Prop :=
  verifiedVersionApplicability ∧ (onOrAfterJune171998 ∧ stateLandUnderConcession)

/-- M-13.1, s. 116. -/
def miningLeaseOngoingCompliance (verifiedVersionApplicability : Prop) (rentalPaidBeforeLeaseYear conditionsFollowed : Prop) : Prop :=
  verifiedVersionApplicability ∧ (rentalPaidBeforeLeaseYear ∧ conditionsFollowed)

/-- M-13.1, s. 116.1. -/
def annualConcessionDutiesTimely (verifiedVersionApplicability : Prop) (paidBeforeJanuary31 : Prop) : Prop :=
  verifiedVersionApplicability ∧ (paidBeforeJanuary31)

/-- M-13.1, s. 117. -/
def miningOperationsCommencementTimely
    (verifiedVersionApplicability : Prop) (elapsedYears : Nat) (authorizedExtensionCoversCommencement : Prop) : Prop :=
  verifiedVersionApplicability ∧ (elapsedYears ≤ 4 ∨ authorizedExtensionCoversCommencement)

/-- M-13.1, s. 118. -/
def concessionWorkDecadeMinimum (verifiedVersionApplicability : Prop) (yearsOfWork : Nat) : Prop :=
  verifiedVersionApplicability ∧ (2 ≤ yearsOfWork)

/-- M-13.1, s. 118.1. -/
def initialConcessionMarketStudyTimely
    (verifiedVersionApplicability : Prop) (regulatedMineral appliesStatutoryStandards filedWithinOneYearOfCommencement : Prop) : Prop :=
  verifiedVersionApplicability ∧ (regulatedMineral ∧ appliesStatutoryStandards ∧ filedWithinOneYearOfCommencement)

/-- M-13.1, s. 119. -/
def concessionSpinoffsRequirementAvailable
    (verifiedVersionApplicability : Prop) (beforeStartOrAtTwentyYearPoint reasonableGrounds : Prop) : Prop :=
  verifiedVersionApplicability ∧ (beforeStartOrAtTwentyYearPoint ∧ reasonableGrounds)

/-- M-13.1, s. 120. -/
def mineReportFilingRouteCompliant
    (verifiedVersionApplicability : Prop) (submittedToMinister : Prop) (daysAfterApplicableYear : Nat) (withAuthorityTransparencyStatement : Prop) : Prop :=
  verifiedVersionApplicability ∧ ((submittedToMinister ∧ daysAfterApplicableYear ≤ 150) ∨ withAuthorityTransparencyStatement)

/-- M-13.1, s. 121. -/
def concentratedMiningWorkAvailable
    (verifiedVersionApplicability : Prop) (contiguous parcelsHeldBySameParty : Prop) (totalHectares : Nat) : Prop :=
  verifiedVersionApplicability ∧ (contiguous ∧ parcelsHeldBySameParty ∧ totalHectares ≤ 2000)

/-- M-13.1, s. 121.1. -/
def miningRegistryPerimeterCorrectionAvailable
    (verifiedVersionApplicability : Prop) (registeredLeaseOrConcession needsConformityWithSurvey : Prop) : Prop :=
  verifiedVersionApplicability ∧ (registeredLeaseOrConcession ∧ needsConformityWithSurvey)

/-- M-13.1, s. 122. -/
def miningLeaseOrConcessionAbandonmentCore
    (verifiedVersionApplicability : Prop) (writtenApplication creditorsNotified dutiesPaid recordsSent authorizationGranted otherConditionsMet : Prop) : Prop :=
  verifiedVersionApplicability ∧ (writtenApplication ∧
    creditorsNotified ∧ dutiesPaid ∧ recordsSent ∧ authorizationGranted ∧ otherConditionsMet)

end QuebecLaw.MiningAct.Provisions088To174
