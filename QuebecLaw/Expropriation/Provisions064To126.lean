namespace QuebecLaw.Expropriation.Provisions064To126

/-- E-25, s. 64. -/
def examinationDurationAllowed (minutes : Nat) (extensionAuthorized : Prop) : Prop :=
  minutes ≤ 300 ∨ extensionAuthorized

/-- E-25, s. 65. -/
def examinationTerminationAvailable
    (partyApplies otherPartyNotified excessiveOrUnnecessary : Prop) : Prop :=
  partyApplies ∧ otherPartyNotified ∧ excessiveOrUnnecessary

/-- E-25, s. 66. -/
def swornStatementRejected (testimonyByStatement calledForExamination failsToAttend : Prop) : Prop :=
  testimonyByStatement ∧ calledForExamination ∧ failsToAttend

/-- E-25, s. 67. -/
def declarationChangeBarred
    (relevantDeadlinePassed updatesAmounts correctsClericalError : Prop) : Prop :=
  relevantDeadlinePassed ∧ ¬ updatesAmounts ∧ ¬ correctsClericalError

/-- E-25, s. 68. -/
def conferenceTimely (daysBeforeHearing : Nat) : Prop :=
  45 ≤ daysBeforeHearing

/-- E-25, s. 69. -/
def witnessDisclosureCompliant (listsDisclosed validCauseToWithholdIdentities : Prop) : Prop :=
  listsDisclosed ∨ validCauseToWithholdIdentities

/-- E-25, s. 70. -/
def newHolderDefaultEntitlement (qualifyingTransfer deedSilent section163Indemnity : Prop) : Prop :=
  qualifyingTransfer ∧ deedSilent ∧ ¬ section163Indemnity

/-- E-25, s. 71. -/
def supplementalIndemnityAvailable
    (appliedAndNotified provisionalInsufficient qualifiedContinuationOrClosurePurpose : Prop) : Prop :=
  appliedAndNotified ∧ provisionalInsufficient ∧ qualifiedContinuationOrClosurePurpose

/-- E-25, s. 72. -/
def supplementalPaymentSatisfied (paidToDivested depositedOnBehalfInSuperiorCourt : Prop) : Prop :=
  paidToDivested ∨ depositedOnBehalfInSuperiorCourt

/-- E-25, s. 73. -/
def cooperationSatisfied (sharedUsefulHeldInformation activelySoughtSolution : Prop) : Prop :=
  sharedUsefulHeldInformation ∧ activelySoughtSolution

/-- E-25, s. 74. -/
def expenditureBudgetRequired (claimed offered : Nat) : Prop :=
  750000 ≤ claimed ∨ 750000 ≤ offered

/-- E-25, s. 75. -/
def compensationApproachListed (lesseeOrGoodFaithOccupant : Bool) (approachNumber : Nat) : Prop :=
  if lesseeOrGoodFaithOccupant then approachNumber = 2 ∨ approachNumber = 4 ∨ approachNumber = 5 else 1 ≤ approachNumber ∧
    approachNumber ≤ 6

/-- E-25, s. 76. -/
def acquisitionApproachApplies
    (wholeWithoutStructure partWithoutStructure continuesWithoutSignificantImpact partiesAgreeStructureUntouched : Prop) : Prop :=
  wholeWithoutStructure ∨ (partWithoutStructure ∧
    continuesWithoutSignificantImpact) ∨ partiesAgreeStructureUntouched

/-- E-25, s. 77. -/
def redevelopmentApproachApplies
    (canContinueOnRemainder redevelopmentNeededForFunction : Prop) : Prop :=
  canContinueOnRemainder ∧ redevelopmentNeededForFunction

/-- E-25, s. 78. -/
def displacementApproachThreshold
    (structureOnExpropriatedPartOrRemainder movePossibleToEligibleSite : Prop) : Prop :=
  structureOnExpropriatedPartOrRemainder ∧ movePossibleToEligibleSite

/-- E-25, s. 79. -/
def discontinuanceApproachApplies
    (qualifyingEnterprise disruptionRequiresPermanentClosureOfAllOrPart : Prop) : Prop :=
  qualifyingEnterprise ∧ disruptionRequiresPermanentClosureOfAllOrPart

/-- E-25, s. 80. -/
def relocationApproachApplies
    (wholeTakingForcesCessation partialTakingForcesCessationOnRemainder canContinueAtSubstitute : Prop) : Prop :=
  (wholeTakingForcesCessation ∨ partialTakingForcesCessationOnRemainder) ∧ canContinueAtSubstitute

/-- E-25, s. 81. -/
def reestablishmentApproachApplies
    (entireOwnershipTaken onlyEquivalentSubstituteWorks noMarketDueToSpecialTraits mustStayInTerritory ownsSubstitute workBegun : Prop) : Prop :=
  entireOwnershipTaken ∧
    onlyEquivalentSubstituteWorks ∧ noMarketDueToSpecialTraits ∧ mustStayInTerritory ∧ ownsSubstitute ∧ workBegun

/-- E-25, s. 82. -/
def ordinaryOwnerIndemnity (immovable injuries suitability inconvenience : Nat) : Nat :=
  immovable + injuries + suitability + inconvenience

/-- E-25, s. 83. -/
def expropriatingPartyBurden (valueOfExpropriatedRight valueOfTransferredRight : Prop) : Prop :=
  valueOfExpropriatedRight ∨ valueOfTransferredRight

/-- E-25, s. 84. -/
def ordinaryImmovableIndemnity (rightMarketValue applicableApproachAmount : Nat) : Nat :=
  rightMarketValue + applicableApproachAmount

/-- E-25, s. 85. -/
def marketValueWithEligibleImprovements (classifiedRightValue improvementSurplus : Nat) : Nat :=
  classifiedRightValue + improvementSurplus

/-- E-25, s. 86. -/
def valuationPriceThreshold
    (mostProbable atExpropriation highestAndBest freeOpenMarket : Prop) : Prop :=
  mostProbable ∧ atExpropriation ∧ highestAndBest ∧ freeOpenMarket

/-- E-25, s. 87. -/
def highestMonetaryValue (selected : Nat) (alternatives : List Nat) : Prop :=
  ∀ value ∈ alternatives, value ≤ selected

/-- E-25, s. 88. -/
def differentUseAdjustedValue (value demolition decontamination : Int) : Int :=
  value - demolition - decontamination

/-- E-25, s. 89. -/
def redevelopmentCostsEligible (incurredToRedevelop relevantImmovableOrOccupiedPart : Prop) : Prop :=
  incurredToRedevelop ∧ relevantImmovableOrOccupiedPart

/-- E-25, s. 90. -/
def listedDisplacementCosts (move reinstall connections : Nat) : Nat :=
  move + reinstall + connections

/-- E-25, s. 91. -/
def enterpriseClosureIndemnity (inventory corporeal incorporeal : Nat) : Nat :=
  inventory + corporeal + incorporeal

/-- E-25, s. 92. -/
def corporealAssetPriceThreshold
    (mostProbable atExpropriation highestAndBest freeOpenMarket : Prop) : Prop :=
  mostProbable ∧ atExpropriation ∧ highestAndBest ∧ freeOpenMarket

/-- E-25, s. 93. -/
def equivalenceBaseCosts (nonRelocatableAssets materials works : Nat) : Nat :=
  nonRelocatableAssets + materials + works

/-- E-25, s. 94. -/
def replacementIndemnity (equivalentBuilding equivalentLandImprovements : Nat) : Nat :=
  equivalentBuilding + equivalentLandImprovements

/-- E-25, s. 95. -/
def replacementCostBasis
    (equivalentModernMaterials currentStandardsAndMethods constraintsConsidered : Prop) : Prop :=
  equivalentModernMaterials ∧ currentStandardsAndMethods ∧ constraintsConsidered

/-- E-25, s. 96. -/
def residentialInjuryMinimum (monthlyRent movingExpenses : Nat) : Nat :=
  3 * monthlyRent + movingExpenses

/-- E-25, s. 97. -/
def expertFeesAsMaterialInjury (feesPaid usefulRelevant proportionate : Prop) : Prop :=
  feesPaid ∧ usefulRelevant ∧ proportionate

/-- E-25, s. 98. -/
def nonProjectProfitLossEligible
    (lossOfNetProfit unrelatedToProject afterDiscontinuance : Prop) : Prop :=
  lossOfNetProfit ∧ unrelatedToProject ∧ ¬ afterDiscontinuance

/-- E-25, s. 99. -/
def fullProjectProfitLossEligible (conditionsOneThroughNine metNoSubstituteCondition : Prop) : Prop :=
  conditionsOneThroughNine ∧ metNoSubstituteCondition

/-- E-25, s. 100. -/
def temporaryReliefCostEligible
    (temporaryRedevelopmentOrRelocation duringQualifyingWork necessaryCost : Prop) : Prop :=
  temporaryRedevelopmentOrRelocation ∧ duringQualifyingWork ∧ necessaryCost

/-- E-25, s. 101. -/
def injuryCompensationExcluded
    (differentUse alreadyCounted appreciationLoss excessReservedLease unlawfulOrHarmfulUse : Prop) : Prop :=
  differentUse ∨ alreadyCounted ∨ appreciationLoss ∨ excessReservedLease ∨ unlawfulOrHarmfulUse

/-- E-25, s. 102. -/
def directInjuryExcludedSelected
    (beforeExpropriation projectCaused transferDuties lawyerFees : Prop) : Prop :=
  beforeExpropriation ∨ projectCaused ∨ transferDuties ∨ lawyerFees

/-- E-25, s. 103. -/
def suitabilityLossClaimThreshold
    (residencePartOfImmovable personalValueLoss buyersNormallyIgnore : Prop) : Prop :=
  residencePartOfImmovable ∧ personalValueLoss ∧ buyersNormallyIgnore

/-- E-25, s. 104. -/
def suitabilityLossCap2026 : Nat :=
  33087

/-- E-25, s. 105. -/
def inconvenienceDamageEligible (direct material certain causedByProcedure : Prop) : Prop :=
  direct ∧ material ∧ certain ∧ causedByProcedure

/-- E-25, s. 106. -/
def inconvenienceCap2026 : Nat :=
  11029

/-- E-25, s. 107. -/
def highestApplicableProvenAward (chosen : Nat) (applicableProvenBranchAmounts : List Nat) : Prop :=
  chosen ∈ applicableProvenBranchAmounts ∧
    ∀ amount ∈ applicableProvenBranchAmounts, amount ≤ chosen

/-- E-25, s. 108. -/
def inLieuDeterminationCore
    (rightIdentified immovableIdentified marketValueDetermined : Prop) : Prop :=
  rightIdentified ∧ immovableIdentified ∧ marketValueDetermined

/-- E-25, s. 109. -/
def displacementOrderCore (destination deadline indemnityDetermined : Prop) : Prop :=
  destination ∧ deadline ∧ indemnityDetermined

/-- E-25, s. 110. -/
def displacementInstallmentsCorrect (total beforeMove afterMove : Nat) : Prop :=
  2 * beforeMove = total ∧ 2 * afterMove = total

/-- E-25, s. 111. -/
def substituteDisplacementAvailable
    (section109Order noncomplianceByDeadline tribunalLocationUsed : Prop) : Prop :=
  section109Order ∧ noncomplianceByDeadline ∧ tribunalLocationUsed

/-- E-25, s. 112. -/
def transferDecisionCore
    (bothImmovablesDescribed transferredRightSpecified expropriatedRightSpecified : Prop) : Prop :=
  bothImmovablesDescribed ∧ transferredRightSpecified ∧ expropriatedRightSpecified

/-- E-25, s. 113. -/
def registrationStatementTiming (elapsedDays : Nat) : Prop :=
  30 ≤ elapsedDays

/-- E-25, s. 114. -/
def appealDecisionFilingGate
    (resultAuthorizesTransfer accompanyingStatementClearsChallenges : Prop) : Prop :=
  resultAuthorizesTransfer ∧ accompanyingStatementClearsChallenges

/-- E-25, s. 115. -/
def lowestApplicableProvenAward (chosen : Nat) (applicableProvenAmounts : List Nat) : Prop :=
  chosen ∈ applicableProvenAmounts ∧ ∀ amount ∈ applicableProvenAmounts, chosen ≤ amount

/-- E-25, s. 116. -/
def publicInterestDepartureAvailable (ordinaryLeastRule tribunalFindsPublicInterest : Prop) : Prop :=
  ordinaryLeastRule ∧ tribunalFindsPublicInterest

/-- E-25, s. 117. -/
def appreciationIndemnityEligible
    (overSixMonths renounced receivedEquivalenceComponent : Prop) : Prop :=
  overSixMonths ∧ ¬ (renounced ∧ receivedEquivalenceComponent)

/-- E-25, s. 118. -/
def durationThreshold (underReserve overEighteenMonths overThreeYears : Prop) : Prop :=
  (underReserve ∧ overEighteenMonths) ∨ (¬ underReserve ∧ overThreeYears)

/-- E-25, s. 119. -/
def finalAwardAfterDeductions (award transferred displacements eviction : Int) : Int :=
  award - transferred - displacements - eviction

/-- E-25, s. 120. -/
def provisionalOverpaymentRestitution (finalAmount totalProvisional : Nat) : Nat :=
  totalProvisional - finalAmount

/-- E-25, s. 121. -/
def accrualBeginsOnTransfer (marketRightComponent suitability nuisance : Prop) : Prop :=
  marketRightComponent ∨ suitability ∨ nuisance

/-- E-25, s. 122. -/
def registrationDamagesApplication
    (section16Application registrationInjury appropriate : Prop) : Prop :=
  section16Application ∧ registrationInjury ∧ appropriate

/-- E-25, s. 123. -/
def procedureDamagesApplication (section21Application injuryFromProcedure appropriate : Prop) : Prop :=
  section21Application ∧ injuryFromProcedure ∧ appropriate

/-- E-25, s. 124. -/
def discontinuanceDamagesApplication
    (section34Application injuryFromDiscontinuance appropriate : Prop) : Prop :=
  section34Application ∧ injuryFromDiscontinuance ∧ appropriate

/-- E-25, s. 125. -/
def section163AwardAvailable (section163Application appropriate : Prop) : Prop :=
  section163Application ∧ appropriate

/-- E-25, s. 126. -/
def indemnityRestitutionAvailable
    (qualifiedExpropriatorApplication appropriate requiredDamagesCompensated : Prop) : Prop :=
  qualifiedExpropriatorApplication ∧ appropriate ∧ requiredDamagesCompensated

end QuebecLaw.Expropriation.Provisions064To126
