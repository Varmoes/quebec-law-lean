namespace QuebecLaw.MiningAct.Provisions175To261

/-- M-13.1 s. 123. Former holder's registration priority. -/
def miningFormerTitleExplorationPriorityApplies (daysFromAbandonmentOrExpiry : Nat)
    (qualifyingFormerLesseeOrGrantee noticeOfMapDesignation concernsFormerTitleLand : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (daysFromAbandonmentOrExpiry ≤ 30 ∧ qualifyingFormerLesseeOrGrantee ∧
    noticeOfMapDesignation ∧ concernsFormerTitleLand)

/-- M-13.1 s. 123.1. Nullity absent prior financial guarantee and statutory insolvency exceptions. -/
def miningLeaseOrConcessionTransferVoid (transferOfCoveredRight guaranteeProvidedBeforeTransfer
    insolvencyStatuteException : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (transferOfCoveredRight ∧ ¬ guaranteeProvidedBeforeTransfer ∧ ¬
    insolvencyStatuteException)

/-- M-13.1 s. 124. Issue gate. -/
def miningConcessionLettersPatentAvailable (grantee concessionLand
    provedOperationsStartedWithinSection118Period : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (grantee ∧ concessionLand ∧
    provedOperationsStartedWithinSection118Period)

/-- M-13.1 s. 125. Cancellation and correction power. -/
def miningLettersPatentClericalCancellationAvailable (coveredClericalError errorDisputed : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredClericalError ∧ ¬ errorDisputed)

/-- M-13.1 s. 126. Registrar notification and required margin note. -/
def miningLettersPatentNoticeAndRegistryComply (issuanceCorrectionOrCancellation notifiedRegistrar
    correctionOrCancellation marginIncludesCorrectionOrCancellationAndRegistrationNumber : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((issuanceCorrectionOrCancellation → notifiedRegistrar) ∧
    (correctionOrCancellation → marginIncludesCorrectionOrCancellationAndRegistrationNumber))

/-- M-13.1 s. 140. General lease rule and forest-road exception. -/
def surfaceMiningLeaseRequiredUnderFirstParagraph (surfaceSubstanceExtractionOrMining
    qualifyingStateForestRoadActivity : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (surfaceSubstanceExtractionOrMining ∧ ¬
    qualifyingStateForestRoadActivity)

/-- M-13.1 s. 140.0.1. Authorization to another minister or State mandatary for construction or
    maintenance of State works. -/
def stateWorkSurfaceMiningAuthorizationAvailable (recipientMinisterOrStateMandatary coveredStateWork
    scopeAndConditionsSetByMinister necessaryPeriod : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (recipientMinisterOrStateMandatary ∧ coveredStateWork ∧
    scopeAndConditionsSetByMinister ∧ necessaryPeriod)

/-- M-13.1 s. 140.0.2. Third-party lease bars reliance on forest-road exception. -/
def forestRoadExtractionBarredOnThirdPartyLease (usesForestRoadLeaseException
    extractsFromLandUnderThirdPartySurfaceMiningLease : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (usesForestRoadLeaseException ∧
    extractsFromLandUnderThirdPartySurfaceMiningLease)

/-- M-13.1 s. 140.1. Post-filing consultation trigger. -/
def surfaceMiningPublicConsultationRequired (applicationTransmitted
    peatIndustrialOrCommercialExportLease environmentalImpactAssessmentRequired : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (applicationTransmitted ∧ peatIndustrialOrCommercialExportLease ∧ ¬
    environmentalImpactAssessmentRequired)

/-- M-13.1 s. 141. Construction class and exceptions. -/
def constructionSurfaceMiningLeaseMustBeNonexclusive (listedSubstanceForConstruction
    qualifyingMunicipalRoadLease qualifyingSupplyGuaranteeCase : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedSubstanceForConstruction ∧ ¬ qualifyingMunicipalRoadLease ∧ ¬
    qualifyingSupplyGuaranteeCase)

/-- M-13.1 s. 141.1. Single-deposit perimeter and registration. -/
def nonexclusiveSurfaceMiningPerimeterComplies (singleNaturalLooseDeposit ministerDeterminedPerimeter
    perEnvironmentalAuthorizationOrDeclaration registeredPublicMiningRegistry : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (singleNaturalLooseDeposit ∧ ministerDeterminedPerimeter ∧
    perEnvironmentalAuthorizationOrDeclaration ∧ registeredPublicMiningRegistry)

/-- M-13.1 s. 142. Grant prerequisites. -/
def surfaceMiningLeaseGrantCore (requirementsMet rentalPaid peatLease applicableEnvironmentalGateMet
    noApplicableConflictingRightOrApplication : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requirementsMet ∧ rentalPaid ∧ (peatLease ∨
    applicableEnvironmentalGateMet) ∧ noApplicableConflictingRightOrApplication)

/-- M-13.1 s. 142.0.1. Three discretionary grounds for nonexclusive application refusal. -/
def nonexclusiveSurfaceMiningLeaseDiscretionaryRefusalAvailable (naturalLooseDeposit neverMined
    restoredOrRehabilitated quantityInsufficient : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (naturalLooseDeposit ∧ (neverMined ∨ restoredOrRehabilitated ∨
    quantityInsufficient))

/-- M-13.1 s. 142.0.2. Compensation when terminated and no replacement lease. -/
def surfaceMiningTerminationCompensationRequired (terminatedUnderSection142Point0Point2
    substituteLeaseGranted : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (terminatedUnderSection142Point0Point2 ∧ ¬ substituteLeaseGranted)

/-- M-13.1 s. 142.1. Waiting period and excluded substance exception. -/
def exclusiveSurfaceMiningReapplicationWaitingPeriodApplies (coveredFormerOrRefusedExplorationRight
    onlyExcludedSection64Substance : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredFormerOrRefusedExplorationRight ∧ ¬
    onlyExcludedSection64Substance)

/-- M-13.1 s. 143. Non-transferability. -/
def nonexclusiveSurfaceMiningTransferProhibited (nonexclusiveLease attemptedTransfer : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (nonexclusiveLease ∧ attemptedTransfer)

/-- M-13.1 s. 144. Seven absolute exclusions. -/
def surfaceMiningLeaseSiteExcluded (improvementOrAdjacentStrip withdrawnLand temporarySuspension
    outstandingGeologicalSite governedCemetery disasterAuthorizationArea stateWorkMiningPerimeter :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (improvementOrAdjacentStrip ∨ withdrawnLand ∨ temporarySuspension ∨
    outstandingGeologicalSite ∨ governedCemetery ∨ disasterAuthorizationArea ∨ stateWorkMiningPerimeter)

/-- M-13.1 s. 145. Non-peat cap in whole hectares and environmental perimeter. -/
def exclusiveNonpeatPerimeterComplies (areaHectares : Nat) (singlePerimeter
    insideEnvironmentalAuthorizationOrDeclaration : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (singlePerimeter ∧ insideEnvironmentalAuthorizationOrDeclaration ∧
    areaHectares ≤ 100)

/-- M-13.1 s. 145.1. Peat cap and greater-area discretion. -/
def peatLeasePerimeterCore (areaHectares : Nat) (singlePerimeter
    ministerApprovedLargerParcelForExpectedFiftyYearSupply : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (singlePerimeter ∧ (areaHectares ≤ 300 ∨
    ministerApprovedLargerParcelForExpectedFiftyYearSupply))

/-- M-13.1 s. 146. Area increase conditions for covered exclusive leases. -/
def exclusiveSurfaceMiningAreaIncreaseCore (atLeaseYearStart addedLandContiguous
    relevantCategoryNeedsIncrease ministerSatisfiedNecessaryThisTerm areaRulesMet regulatoryFeesPaid
    actAndRegulationsCompliedWith : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (atLeaseYearStart ∧ addedLandContiguous ∧
    (relevantCategoryNeedsIncrease → ministerSatisfiedNecessaryThisTerm) ∧ areaRulesMet ∧
    regulatoryFeesPaid ∧ actAndRegulationsCompliedWith)

/-- M-13.1 s. 147. Ordinary renewal conditions. -/
def nonexclusiveSurfaceMiningRenewalCore (requestedBeforeExpiry rentalPaid priorTermComplied
    otherPrescribedConditionsMet conflictingMiningLeaseDuringTerm withinRenewalTermLimit : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requestedBeforeExpiry ∧ rentalPaid ∧ priorTermComplied ∧
    otherPrescribedConditionsMet ∧ ¬ conflictingMiningLeaseDuringTerm ∧ withinRenewalTermLimit)

/-- M-13.1 s. 148. Initial term caps in whole years. -/
def exclusiveSurfaceMiningInitialTermComplies (years : Nat) (peatProduction : Bool)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (if peatProduction then years = 15 else years ≤ 10)

/-- M-13.1 s. 149. Location and applicable section 235 gate. -/
def surfaceMiningTitleHolderAccessCore (qualifyingTitleOrAuthorization withinParcelUnderRight
    stateGrantedForNonminingPurpose requirementsOf235Met : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingTitleOrAuthorization ∧ withinParcelUnderRight ∧
    (stateGrantedForNonminingPurpose → requirementsOf235Met))

/-- M-13.1 s. 150. Waterpower reserve trigger. -/
def surfaceMiningWaterpowerReserveRequired (watercoursePartMeetsStatutoryWaterpowerThreshold : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (watercoursePartMeetsStatutoryWaterpowerThreshold)

/-- M-13.1 s. 150.1. Five-percent public development reserve. -/
def surfaceMiningPublicDevelopmentReserveComplies (reservePercent : Nat) (parcelUnderSurfaceMiningLease
    reservedToStateForPublicDevelopment : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (parcelUnderSurfaceMiningLease → reservePercent = 5 ∧
    reservedToStateForPublicDevelopment)

/-- M-13.1 s. 151. State work extraction without lessee compensation. -/
def surfaceSubstanceStateWorksExtractionWithoutCompensationAvailable (listedSubstance
    landInDomainOfState forStateWorksConstructionOrMaintenance : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedSubstance ∧ landInDomainOfState ∧
    forStateWorksConstructionOrMaintenance)

/-- M-13.1 s. 151.1. Agreement, notice and 90-day wait. -/
def exclusiveSurfaceMiningCanReplaceNonexclusiveLeases (daysSinceNotice : Nat)
    (nonexclusiveLeasesAtApplication compensationAgreementWithEachLessee eachReceivedNotice : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (nonexclusiveLeasesAtApplication ∧
    compensationAgreementWithEachLessee ∧ eachReceivedNotice ∧ 90 ≤ daysSinceNotice)

/-- M-13.1 s. 152. Prescribed lease conditions. -/
def surfaceMiningRegulatedLeaseDutyComplies (lessee compliesWithPrescribedLeaseConditions : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (lessee → compliesWithPrescribedLeaseConditions)

/-- M-13.1 s. 153. Lease commencement requirement. -/
def exclusiveSurfaceMiningStartDutyComplies (exclusiveLessee beganOperationsWithinLeaseTime : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (exclusiveLessee → beganOperationsWithinLeaseTime)

/-- M-13.1 s. 154. Operations and transaction records. -/
def surfaceMiningOperationsRecordComplies (detailedOperationsRecords
    copiesOfAlienationAndShipmentDocuments : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (detailedOperationsRecords ∧ copiesOfAlienationAndShipmentDocuments)

/-- M-13.1 s. 155. Annual report and applicable royalty. -/
def surfaceMiningAnnualReportComplies (sentToMinisterByApril15 coversPriorAprilToMarch
    containsRequiredQuantityAndValueData royaltyApplicable royaltySubmitted : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (sentToMinisterByApril15 ∧ coversPriorAprilToMarch ∧
    containsRequiredQuantityAndValueData ∧ (royaltyApplicable → royaltySubmitted))

/-- M-13.1 s. 155.1. Contribution trigger and road exceptions. -/
def nonexclusiveSurfaceMiningRestorationContributionRequired (hasNonexclusiveLease
    qualifyingStateRoadException : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (hasNonexclusiveLease ∧ ¬ qualifyingStateRoadException)

/-- M-13.1 s. 156. Application, notice, timing and prior opinion. -/
def exclusiveSurfaceMiningAbandonmentCore (daysSinceCreditorNoticeTransmitted : Nat) (writtenApplication
    creditorsNotified partialAbandonment residualSinglePerimeter favorableEnvironmentalOpinion
    ministerAuthorized compliesWithOtherRequirements : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (writtenApplication ∧ creditorsNotified ∧ (partialAbandonment →
    residualSinglePerimeter) ∧ favorableEnvironmentalOpinion ∧ ministerAuthorized ∧ 30 ≤
    daysSinceCreditorNoticeTransmitted ∧ compliesWithOtherRequirements)

end QuebecLaw.MiningAct.Provisions175To261
