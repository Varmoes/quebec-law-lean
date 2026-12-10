namespace QuebecLaw.MunicipalAgglomerations.Provisions056To110

/-- E-20.001, s. 49. -/
def boroughPowerDisplacedForSubject
    (statutoryBoroughPower subjectUnderAgglomerationPower : Prop) : Prop :=
  statutoryBoroughPower ∧ subjectUnderAgglomerationPower

/-- E-20.001, s. 50. -/
def participationInNewBodyAuthorizationSatisfied
    (bodyPerformsNormalCouncilAct affectedCouncilAuthorized regularCentralAuthorizationApplicable regularCentralCouncilAuthorized : Prop) : Prop :=
  bodyPerformsNormalCouncilAct → affectedCouncilAuthorized ∧
    (regularCentralAuthorizationApplicable → regularCentralCouncilAuthorized)

/-- E-20.001, s. 51. -/
def preReorganizationAgreementMaintained
    (existingCityAgreement exercisedByMunicipalBody immediatelyBeforeReorganization : Prop) : Prop :=
  existingCityAgreement ∧ exercisedByMunicipalBody ∧ immediatelyBeforeReorganization

/-- E-20.001, s. 52. -/
def existingBodyPowerNotConferred
    (bodyHeldImmediatelyBefore temporary revocable concurrentJurisdictionException : Prop) : Prop :=
  bodyHeldImmediatelyBefore ∧ ¬ temporary ∧ ¬ revocable ∧ ¬ concurrentJurisdictionException

/-- E-20.001, s. 53. -/
def preReorganizationPoliceServicePowerNotConferred
    (sqProvidedImmediatelyBefore countySuccessorAgreementPowerException : Prop) : Prop :=
  sqProvidedImmediatelyBefore ∧ ¬ countySuccessorAgreementPowerException

/-- E-20.001, s. 54. -/
def accessoryActDecisionDeemedPartOfPower (decisionConcernsInherentOrAccessoryAct : Prop) : Prop :=
  decisionConcernsInherentOrAccessoryAct

/-- E-20.001, s. 55. -/
def mixedSystemBylawComplianceRequired
    (relatedMunicipality activeValidMixedSystemBylaw : Prop) : Prop :=
  relatedMunicipality ∧ activeValidMixedSystemBylaw

/-- E-20.001, s. 56. -/
def coordinationBylawComplianceRequired
    (relatedMunicipality activeValidCoordinationBylaw : Prop) : Prop :=
  relatedMunicipality ∧ activeValidCoordinationBylaw

/-- E-20.001, s. 57. -/
def dualPowerActExpenditureMixed
    (actReservedToCentralCouncilOrExecutive involvesBothPowers involvesExpenditure : Prop) : Prop :=
  actReservedToCentralCouncilOrExecutive ∧ involvesBothPowers ∧ involvesExpenditure

/-- E-20.001, s. 58. -/
def centralMunicipalityCouncilRequired (isCentralMunicipality : Prop) : Prop :=
  isCentralMunicipality

/-- E-20.001, s. 59. -/
def representationVoteShareSatisfied
    (representativeVotes allVotes population combinedPopulation : Nat) : Prop :=
  0 < allVotes ∧
    0 < combinedPopulation ∧ representativeVotes * combinedPopulation = population * allVotes

/-- E-20.001, s. 60. -/
def executiveCommitteePowerAuthorized
    (centralMunicipalityHasCommittee orderConfersExercise : Prop) : Prop :=
  centralMunicipalityHasCommittee ∧ orderConfersExercise

/-- E-20.001, s. 61. -/
def mayorCouncilReportingSatisfied
    (futureMattersExplained positionSetOutAndDiscussed resolutionProposed priorDecisionsReported : Prop) : Prop :=
  futureMattersExplained ∧
    positionSetOutAndDiscussed ∧ resolutionProposed ∧ priorDecisionsReported

/-- E-20.001, s. 62. -/
def representativeConformityRequired
    (municipalCouncilTookStance matterReferred representsMunicipality section63Exception : Prop) : Prop :=
  municipalCouncilTookStance ∧ matterReferred ∧ representsMunicipality ∧ ¬ section63Exception

/-- E-20.001, s. 63. -/
def centralMayorAndRepresentativeException
    (allRegularCouncilMembersSitOnAgglomerationCouncil : Prop) : Prop :=
  allRegularCouncilMembersSitOnAgglomerationCouncil

/-- E-20.001, s. 64. -/
def ileDorvalDeemedPartOfDorval (montrealAgglomerationCouncilRelatedPurpose : Prop) : Prop :=
  montrealAgglomerationCouncilRelatedPurpose

/-- E-20.001, s. 65. -/
def centralMunicipalityExpenditureSeparationSatisfied (powerExpensesTrackedSeparately : Prop) : Prop :=
  powerExpensesTrackedSeparately

/-- E-20.001, s. 66. -/
def collectiveInterestExpenseDeemedAgglomeration
    (expenseOnCollectiveInterestAssetOrActivity section42RulesApply : Prop) : Prop :=
  expenseOnCollectiveInterestAssetOrActivity ∧ section42RulesApply

/-- E-20.001, s. 67. -/
def employmentExpenseDeemedAgglomeration
    (authorizedBodyMemberEmploymentConditions classifiedByOrderAsAgglomerationExpense : Prop) : Prop :=
  authorizedBodyMemberEmploymentConditions ∧ classifiedByOrderAsAgglomerationExpense

/-- E-20.001, s. 68. -/
def ordinaryDualPowerExpenseIsMixed
    (centralMunicipalExpense forBothPowerTypes qualifyingWorkerActs qualifyingPropertyUsed : Prop) : Prop :=
  centralMunicipalExpense ∧ forBothPowerTypes ∧ (qualifyingWorkerActs ∨ qualifyingPropertyUsed)

/-- E-20.001, s. 69. -/
def mixedExpenseCriteriaBylawSatisfied
    (bylawEstablishesAgglomerationShareCriteria subjectToSection115 : Prop) : Prop :=
  bylawEstablishesAgglomerationShareCriteria ∧ subjectToSection115

/-- E-20.001, s. 70. -/
def mixedExpenseAuditOpinionRequired
    (auditorResponsibleForAggregateTaxationRateOpinion : Prop) : Prop :=
  auditorResponsibleForAggregateTaxationRateOpinion

/-- E-20.001, s. 71. -/
def powerRevenueMustFinancePowerExpense
    (derivedFromAgglomerationPower financingRevenueStatutorilyAllocatedToPower : Prop) : Prop :=
  derivedFromAgglomerationPower ∨ financingRevenueStatutorilyAllocatedToPower

/-- E-20.001, s. 72. -/
def revenueDeemedFromAgglomerationPower
    (coveredAuthorizationReceipts penaltyFromCoveredInstrument trafficOrParkingOffence municipalCourtCostRemittance : Prop) : Prop :=
  coveredAuthorizationReceipts ∨ (penaltyFromCoveredInstrument ∧
    ¬ trafficOrParkingOffence) ∨ municipalCourtCostRemittance

/-- E-20.001, s. 73. -/
def collectiveInterestRevenueDeemedAgglomeration
    (collectiveInterestAssetOrActivity section42RulesApplyToRevenue : Prop) : Prop :=
  collectiveInterestAssetOrActivity ∧ section42RulesApplyToRevenue

/-- E-20.001, s. 74. -/
def offenceSharePayableToCentralMunicipality
    (shareSpecifiedByActInstrumentOrContract coveredMunicipallyEnforcedOffence highwaySafetyCodeOffence : Prop) : Prop :=
  shareSpecifiedByActInstrumentOrContract ∧
    coveredMunicipallyEnforcedOffence ∧ ¬ highwaySafetyCodeOffence

/-- E-20.001, s. 75. -/
def mergerOrReorganizationProgramSumPaidCentrally
    (relatedMunicipalityEntitled underMergerOrReorganizationProgram : Prop) : Prop :=
  relatedMunicipalityEntitled ∧ underMergerOrReorganizationProgram

/-- E-20.001, s. 76. -/
def fundingReceiptsExclusivelyAllocated
    (covered74Or75Sum agglomerationCouncilFinancingRevenue qualifying86Share : Prop) : Prop :=
  covered74Or75Sum ∨ agglomerationCouncilFinancingRevenue ∨ qualifying86Share

/-- E-20.001, s. 77. -/
def divisionActReferenceMeansMunicipalTaxationAct (withinDivision occursInActTitle : Prop) : Prop :=
  withinDivision ∧ ¬ occursInActTitle

/-- E-20.001, s. 79. -/
def assessmentRollIndicatorsMayBeRequired
    (qualifyingCategoryOrClassIndicatorsMissing forOwnTaxationPowers : Prop) : Prop :=
  qualifyingCategoryOrClassIndicatorsMissing ∧ forOwnTaxationPowers

/-- E-20.001, s. 80. -/
def agglomerationEquilibrationRequired (otherRelatedMunicipalityPopulation : Nat) : Prop :=
  5000 ≤ otherRelatedMunicipalityPopulation

/-- E-20.001, s. 81. -/
def agglomerationRollSynchronizationSatisfied
    (sameEffectiveDate sameFiscalYears sameDepositDay : Prop) : Prop :=
  sameEffectiveDate ∧ sameFiscalYears ∧ sameDepositDay

/-- E-20.001, s. 81.1. -/
def agglomerationRollMetricsUniform (sameMedianProportion sameComparativeFactor : Prop) : Prop :=
  sameMedianProportion ∧ sameComparativeFactor

/-- E-20.001, s. 82. -/
def rollIncludedInAgglomerationAggregate
    (relatedMunicipalityRoll simultaneouslyApplicable : Prop) : Prop :=
  relatedMunicipalityRoll ∧ simultaneouslyApplicable

/-- E-20.001, s. 83. -/
def agglomerationRollSummaryDutySatisfied
    (assessorProducedSummary assessorSentSummary : Prop) : Prop :=
  assessorProducedSummary ∧ assessorSentSummary

/-- E-20.001, s. 84. -/
def agglomerationFiscalMetricsMatch
    (medianMatchesSection264 comparativeFactorMatchesSection264 : Prop) : Prop :=
  medianMatchesSection264 ∧ comparativeFactorMatchesSection264

/-- E-20.001, s. 85. -/
def agglomerationFinancingBylawAvailable
    (fundsPowerExpenses localMunicipalAuthority excludedSource revenuesReservedForOtherExpenses objectionApplies : Prop) : Prop :=
  fundsPowerExpenses ∧
    localMunicipalAuthority ∧ ¬ excludedSource ∧ ¬ revenuesReservedForOtherExpenses ∧ objectionApplies

/-- E-20.001, s. 86. -/
def concurrentFinancingAvailable (bothCouncilsHavePower section85Restriction : Prop) : Prop :=
  bothCouncilsHavePower ∧ ¬ section85Restriction

/-- E-20.001, s. 87. -/
def combinedTaxAccountDetailSatisfied
    (includesBothCouncilsCharges identifiesAndDetailsEachCharge : Prop) : Prop :=
  includesBothCouncilsCharges → identifiesAndDetailsEachCharge

/-- E-20.001, s. 88. -/
def agglomerationPropertyValueBasisApplies
    (agglomerationCouncilLeviesPropertyValueTax applicableQualification : Prop) : Prop :=
  agglomerationCouncilLeviesPropertyValueTax ∧ applicableQualification

/-- E-20.001, s. 89. -/
def section205CompensationUsesImposingCouncilRate
    (rateFromCouncilImposingCompensation : Prop) : Prop :=
  rateFromCouncilImposingCompensation

/-- E-20.001, s. 90. -/
def relatedMunicipalityCompensationBar
    (partiesAreRelatedMunicipalities propertyLinkedToPower chapterTwoMatterOrSection42Rules : Prop) : Prop :=
  partiesAreRelatedMunicipalities ∧ propertyLinkedToPower ∧ chapterTwoMatterOrSection42Rules

/-- E-20.001, s. 91. -/
def section231AmountReplacement (amountDeterminedBySection135Order : Nat) : Nat :=
  amountDeterminedBySection135Order

/-- E-20.001, s. 92. -/
def montreal231point5AssessmentUnitScope (immovableInWholeMontrealAgglomeration : Prop) : Prop :=
  immovableInWholeMontrealAgglomeration

/-- E-20.001, s. 94. -/
def councilsMaySetCategoryRatesConcurrently (eachCouncilOtherwiseAuthorized : Prop) : Prop :=
  eachCouncilOtherwiseAuthorized

/-- E-20.001, s. 95. -/
def variableRateDecisionProvidesNoCrossCouncilAuthority
    (reliesOnOtherCouncilsDecision qualifyingVariableRateSpecialTax : Prop) : Prop :=
  reliesOnOtherCouncilsDecision ∧ qualifyingVariableRateSpecialTax

/-- E-20.001, s. 96. -/
def taxOrRateConsideredUnderSameCouncilRule (madeBySameCouncil : Prop) : Prop :=
  madeBySameCouncil

/-- E-20.001, s. 98. -/
def vacantLandDecisionProvidesNoCrossCouncilAuthority
    (reliesOnOtherCouncilsSpecifiedVacantLandDecision : Prop) : Prop :=
  reliesOnOtherCouncilsSpecifiedVacantLandDecision

/-- E-20.001, s. 99. -/
def localIncidentalFinancingRulesApply
    (agglomerationCouncilExercisedIncidentalPower qualifyingComparableLocalRule : Prop) : Prop :=
  ¬ agglomerationCouncilExercisedIncidentalPower ∧ qualifyingComparableLocalRule

/-- E-20.001, s. 99.1. -/
def surplusFinancingResolutionSatisfied
    (financedFromAgglomerationSurplus adoptedResolution subjectToObjection : Prop) : Prop :=
  financedFromAgglomerationSurplus → adoptedResolution ∧ subjectToObjection

/-- E-20.001, s. 99.1.1. -/
def planningContributionMayApply
    (authorizedBylaw subjectToObjection coveredContribution collectionAgreementWithRelatedMunicipality : Prop) : Prop :=
  authorizedBylaw ∧
    subjectToObjection ∧ coveredContribution ∧ collectionAgreementWithRelatedMunicipality

/-- E-20.001, s. 99.1.2. -/
def agglomerationPermitRequirementEffective
    (coveredIntervention noPermitOrCertificateOtherwiseRequired collectionAgreement agglomerationBylawRequiresPermit conflictingLocalBylawInForce : Prop) : Prop :=
  coveredIntervention ∧
    noPermitOrCertificateOtherwiseRequired ∧ collectionAgreement ∧ agglomerationBylawRequiresPermit ∧ ¬ conflictingLocalBylawInForce

end QuebecLaw.MunicipalAgglomerations.Provisions056To110
