namespace QuebecLaw.HistoricalMiningAct.Provisions061To120

/-- M-13, s. 61. -/
def developmentLicenceAreaCompliant
    (verifiedHistoricalApplicability : Prop) (wholeClaimsOrEligibleSurveyedParts : Prop) (hectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (wholeClaimsOrEligibleSurveyedParts ∧ hectares ≤ 90)

/-- M-13, s. 62. -/
def developmentLicenceApplicationContents
    (verifiedHistoricalApplicability : Prop) (prescribedForm claimNumbers expiryDates workCost accuracyDeclaration : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (prescribedForm ∧ claimNumbers ∧ expiryDates ∧ workCost ∧ accuracyDeclaration)

/-- M-13, s. 63. -/
def ordinaryDevelopmentRentCents (verifiedHistoricalApplicability : Prop) (hectares rentCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (rentCents = 75 * hectares)

/-- M-13, s. 64. -/
def developmentLicenceClaimNumberPreserved (verifiedHistoricalApplicability : Prop) (stakingNumber retainedNumber : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (stakingNumber = retainedNumber)

/-- M-13, s. 65. -/
def developmentLicenceTermYears (verifiedHistoricalApplicability : Prop) (years : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (years = 1)

/-- M-13, s. 66. -/
def developmentLicenceRenewalTimely (verifiedHistoricalApplicability : Prop) (filedAtRecorder : Prop) (daysPastExpiry : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (filedAtRecorder ∧ daysPastExpiry ≤ 10)

/-- M-13, s. 67. -/
def renewalApplicationCore
    (verifiedHistoricalApplicability : Prop) (prescribedForm identifiesLicenceAndClaims containsRequiredInformation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (prescribedForm ∧ identifiesLicenceAndClaims ∧ containsRequiredInformation)

/-- M-13, s. 68. -/
def lateDevelopmentApplicationAcceptanceAvailable
    (verifiedHistoricalApplicability : Prop) (ordinaryDeadlineMissed : Prop) (daysPastExpiry : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (ordinaryDeadlineMissed ∧ daysPastExpiry ≤ 30)

/-- M-13, s. 69. -/
def lateDevelopmentApplicationDocuments
    (verifiedHistoricalApplicability : Prop) (explainsDelay declaresRequiredWorkDoneInGoodFaithWithinPeriod : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (explainsDelay ∧ declaresRequiredWorkDoneInGoodFaithWithinPeriod)

/-- M-13, s. 70. -/
def lateDevelopmentRentCents (verifiedHistoricalApplicability : Prop) (hectares rentCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (rentCents = 250 * hectares)

/-- M-13, s. 71. -/
def requiredWorkReliefAvailable
    (verifiedHistoricalApplicability : Prop) (validReason workNotDoneOnTime : Prop) (daysAfterExpiry : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (validReason ∧ workNotDoneOnTime ∧ daysAfterExpiry ≤ 30)

/-- M-13, s. 72. -/
def developmentLicenceCancellationAvailable
    (verifiedHistoricalApplicability : Prop) (mistake fraudOrMisrepresentation goodFaithThirdPartyRecordedForYear : Prop) (daysFromLicence : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ((mistake ∧
    daysFromLicence ≤ 90) ∨ (fraudOrMisrepresentation ∧ ¬ goodFaithThirdPartyRecordedForYear))

/-- M-13, s. 73. -/
def claimWorkMinimumDollars
    (verifiedHistoricalApplicability : Prop) (specialRegion : Bool) (claimYear wholeOrPartialHectares expenditure : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (0 < claimYear ∧
    (if specialRegion ∧ claimYear ≤ 2 then 15 else if claimYear = 1 then 5 else 10) * wholeOrPartialHectares ≤ expenditure)

/-- M-13, s. 74. -/
def qualifyingWorkSurplusCreditable (verifiedHistoricalApplicability : Prop) (surplusFromRequiredWork subsequentApplication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (surplusFromRequiredWork ∧ subsequentApplication)

/-- M-13, s. 75. -/
def contiguousClaimWorkConcentrationAvailable (verifiedHistoricalApplicability : Prop) (contiguous : Prop) (totalHectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (contiguous ∧ totalHectares ≤ 480)

/-- M-13, s. 76. -/
def mixedTitleWorkConcentrationAvailable
    (verifiedHistoricalApplicability : Prop) (contiguous sameHolder oneEnterprise qualifyingMixOfTitles : Prop) (licensedHectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (contiguous ∧ sameHolder ∧ oneEnterprise ∧ qualifyingMixOfTitles ∧ licensedHectares ≤ 480)

/-- M-13, s. 77. -/
def requiredWorkCategoryQualifies (verifiedHistoricalApplicability : Prop) (qualifyingWork onClaimOrEligibleContiguousLand : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingWork ∧ onClaimOrEligibleContiguousLand)

/-- M-13, s. 78. -/
def workCreditableForLicenceIssue
    (verifiedHistoricalApplicability : Prop) (duringClaimValidity qualifyingSurveyWithinSixMonthsBeforeStaking : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (duringClaimValidity ∨ qualifyingSurveyWithinSixMonthsBeforeStaking)

/-- M-13, s. 79. -/
def workCreditableForRenewal
    (verifiedHistoricalApplicability : Prop) (duringCurrentLicenceYear qualifyingEarlierWork sameTerritory costAlreadyCounted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (duringCurrentLicenceYear ∨ (qualifyingEarlierWork ∧ sameTerritory ∧ ¬ costAlreadyCounted))

/-- M-13, s. 80. -/
def prospectingCostShareCompliant (verifiedHistoricalApplicability : Prop) (prospectingCost requiredTotal : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (4 * prospectingCost ≤ requiredTotal)

/-- M-13, s. 81. -/
def historicalWorkLogCore (verifiedHistoricalApplicability : Prop) (keptLog locationDirectionInclination geologicalRecord : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (keptLog ∧ locationDirectionInclination ∧ geologicalRecord)

/-- M-13, s. 82. -/
def divisionXXIIISurveyCreditable (verifiedHistoricalApplicability : Prop) (surveyFollowsDivisionXXIII : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (surveyFollowsDivisionXXIII)

/-- M-13, s. 83. -/
def infrastructureExcludedFromClaimWork (verifiedHistoricalApplicability : Prop) (buildingRoadOrSimilarConstructionOrRepair : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (buildingRoadOrSimilarConstructionOrRepair)

/-- M-13, s. 84. -/
def miningLeaseEligibilityCore
    (verifiedHistoricalApplicability : Prop) (claimOrSpecialExplorationLicence economicallyWorkableIndicators satisfactoryCertifiedReport : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (claimOrSpecialExplorationLicence ∧ economicallyWorkableIndicators ∧ satisfactoryCertifiedReport)

/-- M-13, s. 85. -/
def undergroundPrivateLandLeaseAvailable
    (verifiedHistoricalApplicability : Prop) (mineralsBelongToCrown surfaceOwnerRightsRespected : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (mineralsBelongToCrown ∧ surfaceOwnerRightsRespected)

/-- M-13, s. 86. -/
def miningLeaseSubstanceScope (verifiedHistoricalApplicability : Prop) (crownMineral enumeratedExcludedSubstance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (crownMineral ∧ ¬ enumeratedExcludedSubstance)

/-- M-13, s. 87. -/
def publicMiningLeaseSurfaceUseCompliant (verifiedHistoricalApplicability : Prop) (inPublicDomain miningPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inPublicDomain → miningPurpose)

/-- M-13, s. 88. -/
def lesseeOwnerRightsAndDuties (verifiedHistoricalApplicability : Prop) (miningLeaseHolder subjectToStatutoryRestrictions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (miningLeaseHolder ∧ subjectToStatutoryRestrictions)

/-- M-13, s. 89. -/
def annualMiningLeaseAreaLimit (verifiedHistoricalApplicability : Prop) (governmentAuthorizedIncrease : Bool) (annualHectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (annualHectares ≤ (if governmentAuthorizedIncrease then 400 else 90))

/-- M-13, s. 90. -/
def surveyPlanRequirementSatisfied
    (verifiedHistoricalApplicability : Prop) (unsurveyedLand ministerRequiresSurveyPlan compliantSurveyPlanFiled : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((unsurveyedLand ∨ ministerRequiresSurveyPlan) → compliantSurveyPlanFiled)

/-- M-13, s. 91. -/
def publicLeaseSurfaceReserve (verifiedHistoricalApplicability : Prop) (totalArea reservedArea : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (100 * reservedArea = 5 * totalArea)

/-- M-13, s. 92. -/
def waterfrontLeasePublicRightsPreserved
    (verifiedHistoricalApplicability : Prop) (bordersOrIncludesWater publicNavigationAndFloatingPreserved : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (bordersOrIncludesWater → publicNavigationAndFloatingPreserved)

/-- M-13, s. 93. -/
def miningLeaseOrdinaryRentCents (verifiedHistoricalApplicability : Prop) (hectares rentCents : Nat) (paidInAdvance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (rentCents = 250 * hectares ∧ paidInAdvance)

/-- M-13, s. 94. -/
def processingFacilityLocationApproved
    (verifiedHistoricalApplicability : Prop) (coveredQuebecFacility governmentChoseDeterminedOrApprovedSite : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredQuebecFacility ∧ governmentChoseDeterminedOrApprovedSite)

/-- M-13, s. 95. -/
def miningLeaseCommencementCompliance (verifiedHistoricalApplicability : Prop) (beganWithinTwoYears satisfactoryEvidence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (beganWithinTwoYears ∧ satisfactoryEvidence)

/-- M-13, s. 96. -/
def miningCommencementExtensionAvailable (verifiedHistoricalApplicability : Prop) (validReasonForDelay : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (validReasonForDelay)

/-- M-13, s. 97. -/
def miningLeaseExtensionRateCents (verifiedHistoricalApplicability : Prop) (authorizedExtension : Prop) (leaseYear rateCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (authorizedExtension ∧
    3 ≤ leaseYear ∧ rateCents = (if leaseYear ≤ 4 then 500 else if leaseYear ≤ 6 then 750 else if leaseYear ≤ 8 then 1000 else if leaseYear ≤ 10 then 1250 else 1500))

/-- M-13, s. 98. -/
def concentratedMiningOperationsAvailable
    (verifiedHistoricalApplicability : Prop) (adjacent sameHolder separateLeases oneUndertaking : Prop) (hectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (adjacent ∧ sameHolder ∧ separateLeases ∧ oneUndertaking ∧ hectares ≤ 2000)

/-- M-13, s. 99. -/
def miningLeaseOriginalTermCompliant (verifiedHistoricalApplicability : Prop) (years : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (5 ≤ years ∧ years ≤ 20)

/-- M-13, s. 100. -/
def miningLeaseRenewalCore
    (verifiedHistoricalApplicability : Prop) (writtenBeforeExpiry conditionsFulfilled : Prop) (operatingDuration termDuration : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenBeforeExpiry ∧ conditionsFulfilled ∧ 10 * operatingDuration ≥ termDuration)

/-- M-13, s. 101. -/
def miningLeaseAdditionalExtensionAvailable
    (verifiedHistoricalApplicability : Prop) (threeRenewalsCompleted governmentConditionsSatisfied : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (threeRenewalsCompleted ∧ governmentConditionsSatisfied)

/-- M-13, s. 102. -/
def miningLeaseAbandonmentAvailable
    (verifiedHistoricalApplicability : Prop) (writtenApplication duesPaid requiredPlansDelivered : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenApplication ∧ duesPaid ∧ requiredPlansDelivered)

/-- M-13, s. 103. -/
def miningLeaseCancellationOnDefaultAvailable
    (verifiedHistoricalApplicability : Prop) (conditionBreached writtenNotice ninetyDayPeriodElapsed satisfactoryCure : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (conditionBreached ∧ writtenNotice ∧ ninetyDayPeriodElapsed ∧ ¬ satisfactoryCure)

/-- M-13, s. 104. -/
def postCancellationPlansDemandAvailable (verifiedHistoricalApplicability : Prop) (leaseCancelled : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (leaseCancelled)

/-- M-13, s. 105. -/
def governmentLessorRecourseAvailable (verifiedHistoricalApplicability : Prop) (amountDueUnderMiningLease : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (amountDueUnderMiningLease)

/-- M-13, s. 106. -/
def ordinaryRemovalAfterLeaseEndAvailable
    (verifiedHistoricalApplicability : Prop) (leaseCancelledOrAbandoned noDebtToGovernment eligibleOwnPropertyOrExtractedOre : Prop) (monthsFromEnd : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (leaseCancelledOrAbandoned ∧
    noDebtToGovernment ∧ eligibleOwnPropertyOrExtractedOre ∧ monthsFromEnd ≤ 12)

/-- M-13, s. 107. -/
def formerLeaseMineralsAvailableAgain (verifiedHistoricalApplicability : Prop) (conditionsFixedByGovernmentMet : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (conditionsFixedByGovernmentMet)

/-- M-13, s. 108. -/
def historicMiningConcessionAvailable
    (verifiedHistoricalApplicability : Prop) (stakedBeforeJanuary11966 satisfactoryEconomicDepositIndicators : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (stakedBeforeJanuary11966 ∧ satisfactoryEconomicDepositIndicators)

/-- M-13, s. 109. -/
def historicConcessionApplicationTimely (verifiedHistoricalApplicability : Prop) (withinTwoYearsOfJanuary11966 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withinTwoYearsOfJanuary11966)

/-- M-13, s. 110. -/
def miningLeaseDivisionAppliesToConcession
    (verifiedHistoricalApplicability : Prop) (coveredDivisionXRule : Prop) (sectionNumber : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredDivisionXRule ∧ sectionNumber ∉ [93, 99, 100, 101])

/-- M-13, s. 111. -/
def concessionApplicationPriceDollars
    (verifiedHistoricalApplicability : Prop) (hectares submittedPrice : Nat) (requiredDocuments : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requiredDocuments ∧ submittedPrice = 75 * hectares)

/-- M-13, s. 112. -/
def concessionPatentIssuable
    (verifiedHistoricalApplicability : Prop) (commencementProved inspectionRequired inspectionCompleted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (commencementProved ∧ (inspectionRequired → inspectionCompleted))

/-- M-13, s. 113. -/
def inactivePatentCancellationAvailable (verifiedHistoricalApplicability : Prop) (consecutiveNoOperationYears : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (10 ≤ consecutiveNoOperationYears)

/-- M-13, s. 114. -/
def concessionAnnualTaxCents
    (verifiedHistoricalApplicability : Prop) (patentsBeforeJuly11911 taxEffective : Prop) (hectares taxCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ patentsBeforeJuly11911 ∧ taxEffective ∧ taxCents = 250 * hectares)

/-- M-13, s. 115. -/
def legacyConcessionDivisionApplies (verifiedHistoricalApplicability : Prop) (concessionBeforeJanuary11966 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (concessionBeforeJanuary11966)

/-- M-13, s. 116. -/
def higherMineralRightsGrantAvailable
    (verifiedHistoricalApplicability : Prop) (legacyInferiorMineralConcession appliesToMinister differencePaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (legacyInferiorMineralConcession ∧ appliesToMinister ∧ differencePaid)

/-- M-13, s. 117. -/
def concessionCrownSurfaceReserve (verifiedHistoricalApplicability : Prop) (totalArea reservedArea : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (100 * reservedArea = 5 * totalArea)

/-- M-13, s. 118. -/
def historicWaterpowerReserved (verifiedHistoricalApplicability : Prop) (afterThresholdDate : Prop) (powerKilowatts : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (afterThresholdDate ∧ 110 ≤ powerKilowatts)

/-- M-13, s. 119. -/
def unsurveyedConcessionWaterRights
    (verifiedHistoricalApplicability : Prop) (unsurveyed bordersOrIncludesWater publicRightsPreserved : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (unsurveyed ∧ bordersOrIncludesWater → publicRightsPreserved)

/-- M-13, s. 120. -/
def reservedTimberUseAuthorized
    (verifiedHistoricalApplicability : Prop) (eligibleTitle coveredReservedOrLicensedTimber necessaryOperationsPurpose stumpagePaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (eligibleTitle ∧ coveredReservedOrLicensedTimber ∧ necessaryOperationsPurpose ∧ stumpagePaid)

end QuebecLaw.HistoricalMiningAct.Provisions061To120
