namespace QuebecLaw.MunicipalCode.Provisions1486To1530

/-- C-27.1, s. 1094. Authority to establish or increase working fund by bylaw from statutory sources. Detailed approvals and fund usage remain open. -/
def workingFundCreationAllowed (municipalPurpose bylaw coveredFundingSources : Prop) : Prop := municipalPurpose ∧ bylaw ∧ coveredFundingSources

/-- C-27.1, s. 1094.0.1. Annual general-fund repayment subject to arts. 1094.0.2 and 1094.0.6. Amount sufficiency remains external. -/
def annualGeneralFundRepaymentRequired (workingFundLoan sectorOrRegionalExceptionApplies : Prop) : Prop := workingFundLoan ∧ ¬ sectorOrRegionalExceptionApplies

/-- C-27.1, s. 1094.0.2. Sector repayment bylaw contents, repayment source and ten-year ceiling. Voter approval applies separately. -/
def localSectorWorkingFundBylawGate (sectorCapitalExpenditure loanAmountAndExpenditureSpecified coveredTaxOrCompensation : Prop) (termYears : Nat) : Prop := sectorCapitalExpenditure ∧ loanAmountAndExpenditureSpecified ∧ coveredTaxOrCompensation ∧ termYears ≤ 10

/-- C-27.1, s. 1094.0.3. Principal and market-equivalent interest compensation. Timing of rate benchmark, resolution and Minister information remain open. -/
def localSectorRepaymentAmountCompliant (coversPrincipal statedCompensationMatchesMarketInterestForIdenticalTerm : Prop) : Prop := coversPrincipal ∧ statedCompensationMatchesMarketInterestForIdenticalTerm

/-- C-27.1, s. 1094.0.4. Bylaw option for one-time payment of principal share for qualifying levy. Assessment roll, share and tax restrictions remain external. -/
def mayObtainSectorPaymentExemption (eligibleTaxOrCompensation bylawAllows conditionsSatisfied principalSharePaidAtOnce : Prop) : Prop := eligibleTaxOrCompensation ∧ bylawAllows ∧ conditionsSatisfied ∧ principalSharePaidAtOnce

/-- C-27.1, s. 1094.0.5. Requires qualified sector voter approval. Voting procedure remains open. -/
def sectorWorkingFundBylawApprovalRequired (coveredBylaw : Prop) : Prop := coveredBylaw

/-- C-27.1, s. 1094.0.6. Regional repayment bylaw for subset of municipalities and ten-year ceiling. Allocation and required votes remain separate. -/
def regionalSectorWorkingFundBylawGate (capitalExpenseForSubset loanAmountAndExpenditureSpecified aliquotSharesRequired : Prop) (termYears : Nat) : Prop := capitalExpenseForSubset ∧ loanAmountAndExpenditureSpecified ∧ aliquotSharesRequired ∧ termYears ≤ 10

/-- C-27.1, s. 1094.0.7. Principal and benchmark compensation. -/
def regionalSectorShareAmountCompliant (coversPrincipal compensationMatchesMarketInterestForIdenticalTerm : Prop) : Prop := coversPrincipal ∧ compensationMatchesMarketInterestForIdenticalTerm

/-- C-27.1, s. 1094.0.8. Additional strict majorities by votes cast and population. -/
def regionalWorkingFundDecisionThreshold (majorityUnderA19_1Section201 : Prop) (yesVotes votesCast yesPopulation affectedPopulation : Nat) : Prop := majorityUnderA19_1Section201 ∧ yesVotes ≤ votesCast ∧ votesCast < 2 * yesVotes ∧ yesPopulation ≤ affectedPopulation ∧ affectedPopulation < 2 * yesPopulation

/-- C-27.1, s. 1094.1. General reserve and duration conditions. -/
def financialReserveEstablishmentGate (bylaw specificPurpose properTerritory durationSet incompatibleToSetDuration : Prop) : Prop := bylaw ∧ specificPurpose ∧ properTerritory ∧ (durationSet ∨ incompatibleToSetDuration)

/-- C-27.1, s. 1094.2. Reserve allocations and interest. -/
def generalReserveIncludesAllocationsAndInterest (allocatedSum interestOnAllocatedSums : Prop) : Prop := allocatedSum ∨ interestOnAllocatedSums

/-- C-27.1, s. 1094.3. Voter versus ministerial approval route for local or regional bylaw. Required bylaw contents and exceptions remain open. -/
def financialReserveApprovalRoute (localMunicipality voterApproval ministerApproval : Prop) : Prop := (localMunicipality ∧ voterApproval) ∨ (¬ localMunicipality ∧ ministerApproval)

/-- C-27.1, s. 1094.4. Spending on or before reserve closure. Income and expenditure statement and surplus allocation remain open. -/
def reservePurposeExpenditureTimely (neededForReservePurpose byReserveEndDate : Prop) : Prop := neededForReservePurpose ∧ byReserveEndDate

/-- C-27.1, s. 1094.6. Investment cross-reference to art. 203. Underlying investment regime remains external. -/
def generalReserveInvestmentCompliant (compliesWithArticle203 : Prop) : Prop := compliesWithArticle203

/-- C-27.1, s. 1094.7. Local whole-territory reserve for water, roads or infrastructure. Unlimited duration and precise expense classes remain external. -/
def localInfrastructureReserveAuthority (localMunicipality wholeTerritory waterRoadOrInfrastructureExpense : Prop) : Prop := localMunicipality ∧ wholeTerritory ∧ waterRoadOrInfrastructureExpense

/-- C-27.1, s. 1094.8. Three funding categories. Tariff, other tax and grant prerequisites remain classified. -/
def infrastructureReserveMoneyClass (article1094_11Tax annualEligibleAllocation interestOnAllocatedCapital : Prop) : Prop := article1094_11Tax ∨ annualEligibleAllocation ∨ interestOnAllocatedCapital

/-- C-27.1, s. 1094.9. Complete specified resolution fields. Formal validity remains external. -/
def infrastructureReserveResolutionContents (amountSet financingModeSet wholeTerritorySpecified purposeUnder1094_7Specified : Prop) : Prop := amountSet ∧ financingModeSet ∧ wholeTerritorySpecified ∧ purposeUnder1094_7Specified

/-- C-27.1, s. 1094.10. Investment cross-reference to art. 203. Classification of holdings remains external. -/
def infrastructureReserveInvestmentCompliant (compliesWithArticle203 : Prop) : Prop := compliesWithArticle203

/-- C-27.1, s. 1094.11. Special annual tax and value basis. Rate variation remains open. -/
def infrastructureReserveSpecialTaxAllowed (reserveUnder1094_7 bylaw annualTaxAllTaxableImmovables basedOnTaxableValue : Prop) : Prop := reserveUnder1094_7 ∧ bylaw ∧ annualTaxAllTaxableImmovables ∧ basedOnTaxableValue

/-- C-27.1, s. 1097. Legal authorization gate for listed takings. Property and purposes, voluntary acquisition and external procedure remain classified. -/
def municipalTakingAllowed (followsLegalProcedure listedStatutoryPurposeAndProperty : Prop) : Prop := followsLegalProcedure ∧ listedStatutoryPurposeAndProperty

/-- C-27.1, s. 1101. Written consent gate for listed water-related acts or protected property road placement. Historical 1916 art. 693 classes remain open. -/
def ownerConsentRequiredForProtectedMunicipalAction (coveredInjuryDiversionOrRoadPlacement : Prop) : Prop := coveredInjuryDiversionOrRoadPlacement

/-- C-27.1, s. 1103. Nonnegative reduction for verified advantages or qualifying road value. Valuation and excess treatment remain open. -/
def publicWorkLandCompensationReduction (compensationBeforeReduction qualifyingAdvantagesAndAnyRoadValue : Nat) : Nat := compensationBeforeReduction - qualifyingAdvantagesAndAnyRoadValue

/-- C-27.1, s. 1104. Protected property approval gate and servitude exception. Enumerated property and statutory verification remain external. -/
def governmentTakingAuthorizationRequired (listedProtectedProperty statutoryServitudeException : Prop) : Prop := listedProtectedProperty ∧ ¬ statutoryServitudeException

/-- C-27.1, s. 1104.1. Notice of Government submission schedule and written opposition to Minister. Calendar and service remain external. -/
def takingAuthorizationNoticeContent (notifiedEveryOwner statesSubmissionAfterThirtyDays statesWrittenOppositionWithinThirtyDays : Prop) : Prop := notifiedEveryOwner ∧ statesSubmissionAfterThirtyDays ∧ statesWrittenOppositionWithinThirtyDays

/-- C-27.1, s. 1104.1.1. Registered municipal notice and public-body exclusion, subject to statutory priority. Registry and competing rights remain external. -/
def municipalPreemptionGate (territoryCovered publicBodyOwns registeredNotice superiorPreemptiveRightBlocksExercise : Prop) : Prop := territoryCovered ∧ ¬ publicBodyOwns ∧ registeredNotice ∧ ¬ superiorPreemptiveRightBlocksExercise

/-- C-27.1, s. 1104.1.2. Territorial and purpose fields. Substantive eligibility remains open. -/
def municipalPreemptionBylawContents (definesTerritory definesMunicipalPurposes : Prop) : Prop := definesTerritory ∧ definesMunicipalPurposes

/-- C-27.1, s. 1104.1.3. Ten-year ceiling. Notice contents, registration, owner notification, overlaps and renewed registration remain open. -/
def preemptionNoticeDurationAllowed (years : Nat) : Prop := years ≤ 10

/-- C-27.1, s. 1104.1.4. Pre-alienation notice with related-person exception. Notice contents, nonmonetary valuation and nullity remain open. -/
def ownerAlienationNoticeRequired (municipalPreemptionNoticeIssued relatedPersonException : Prop) : Prop := municipalPreemptionNoticeIssued ∧ ¬ relatedPersonException

/-- C-27.1, s. 1104.1.5. Sixty-day exercise notice. Price, changes, inspections and information remain open. -/
def municipalPreemptionExerciseNoticeTimely (daysAfterOwnersNotice : Nat) : Prop := daysAfterOwnersNotice ≤ 60

/-- C-27.1, s. 1104.1.6. Sixty-day price payment. Court deposit, adaptations of E-25, notices and title passage remain open. -/
def preemptionPricePaymentTimely (daysAfterMunicipalExerciseNotice : Nat) : Prop := daysAfterMunicipalExerciseNotice ≤ 60

/-- C-27.1, s. 1104.1.7. Reasonable negotiating expenses of intended purchaser. Proof, quantification and payment remain external. -/
def intendedPurchaserCompensationRequired (municipalityExercisesPreemption qualifyingReasonableNegotiationExpense : Prop) : Prop := municipalityExercisesPreemption ∧ qualifyingReasonableNegotiationExpense

/-- C-27.1, s. 1104.1.8. First-paragraph requirements. Additional conditions for assessed value above $15,000 remain open. -/
def municipalOwnershipApplicationBaseGate (taxUnpaidAtLeastThreeYears coveredMunicipalUseOrTransferToContiguousOwner ownerUnknownOrUnfindable taxesUnclaimableUnder982 : Prop) : Prop := taxUnpaidAtLeastThreeYears ∧ coveredMunicipalUseOrTransferToContiguousOwner ∧ ownerUnknownOrUnfindable ∧ taxesUnclaimableUnder982

/-- C-27.1, s. 1104.1.9. Proper court and district. Jurisdictional evidence remains external. -/
def municipalOwnershipApplicationForum (superiorCourt districtWhereImmovableSituated : Prop) : Prop := superiorCourt ∧ districtWhereImmovableSituated

/-- C-27.1, s. 1104.1.10. May combine applications regardless of different owners. Property eligibility remains separate. -/
def mayCombineMunicipalOwnershipApplications (severalImmovables : Prop) : Prop := severalImmovables

/-- C-27.1, s. 1104.1.11. At least 60 days' notice. Mandatory notice contents, substituted service and direct holder notification remain open. -/
def municipalOwnershipPublicNoticeTimely (daysBeforeApplication : Nat) : Prop := 60 ≤ daysBeforeApplication

/-- C-27.1, s. 1104.1.12. Extinction on finality subject to protected exceptions. Publication and cancellation procedure remain open. -/
def realRightExtinguishedByMunicipalOwnershipJudgment (judgmentFinal publicUtilityServitude publishedRightHolderNotNotified : Prop) : Prop := judgmentFinal ∧ ¬ (publicUtilityServitude ∨ publishedRightHolderNotNotified)

/-- C-27.1, s. 1104.1.13. Indemnity entitlement. Valuation, outstanding-tax deduction, TAQ procedure and adapted E-25 remain open. -/
def extinguishedRightHolderEntitledToIndemnity (rightExtinguishedUnder1104_1_12 : Prop) : Prop := rightExtinguishedUnder1104_1_12

end QuebecLaw.MunicipalCode.Provisions1486To1530
