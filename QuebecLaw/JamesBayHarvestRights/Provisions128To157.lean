namespace QuebecLaw.JamesBayHarvestRights.Provisions128To157

/-- Section 84. Government wildlife protection regulation power for listed classes of land. -/
def WildlifeProtectionRegulationAvailable
    (categoryOneOrTwoIncludingN wildlifeProtectionSubjectWithinStatutoryList : Prop) : Prop :=
  categoryOneOrTwoIncludingN ∧ wildlifeProtectionSubjectWithinStatutoryList

/-- Section 85. Empowers designated local bodies to adopt more restrictive by-laws. -/
def MoreRestrictiveLocalBylawAvailable
    (bodyAuthorizedForTerritory concernsMatterUnder84 moreRestrictiveThanGovernmentRule : Prop) : Prop :=
  bodyAuthorizedForTerritory ∧ concernsMatterUnder84 ∧ moreRestrictiveThanGovernmentRule

/-- Section 86. Local by-law power for specified areas and subjects. -/
def LocalHarvestBylawPowerAvailable
    (coveredLocalBodyAndTerritory bylawWithinStatutorySubject : Prop) : Prop :=
  coveredLocalBodyAndTerritory ∧ bylawWithinStatutorySubject

/-- Section 87. Prior consultation with Coordinating Committee. -/
def CoordinatingCommitteeReviewSatisfied
    (coveredBylaw submittedForAdviceBeforeAdoption : Prop) : Prop :=
  coveredBylaw → submittedForAdviceBeforeAdoption

/-- Section 88. Covered by-law takes effect upon submission of certified copy to Minister. -/
def LocalSection85Or86BylawEffectiveOn
    (coveredBylaw certifiedTrueCopySubmitted : Prop) (submissionDate effectiveDate : Nat) : Prop :=
  coveredBylaw ∧ certifiedTrueCopySubmitted ∧ submissionDate = effectiveDate

/-- Section 88.1. Certified submission sets effect date for by-laws under §§32.7–32.11. -/
def LocalSection32BylawEffectiveOn
    (coveredBylaw certifiedTrueCopySubmitted : Prop) (submissionDate effectiveDate : Nat) : Prop :=
  coveredBylaw ∧ certifiedTrueCopySubmitted ∧ submissionDate = effectiveDate

/-- Section 89. Duty to minimize adverse impacts on replacement of referenced guidance after advice. -/
def ReplacementHarvestRuleImpactDutySatisfied
    (committeeAdviceReceived governmentDecidesToReplaceGuidelines negativeImpactMinimized : Prop) : Prop :=
  committeeAdviceReceived ∧ governmentDecidesToReplaceGuidelines → negativeImpactMinimized

/-- Section 90. Historical minimum harvest levels where wildlife population permits. -/
def GuaranteedHarvestFloorApplies
    (creeOrInuitBeneficiaries wildlifePopulationPermits : Prop) (historicalOrdinaryHarvest proposedGuaranteedHarvest : Nat) : Prop :=
  creeOrInuitBeneficiaries ∧ wildlifePopulationPermits → historicalOrdinaryHarvest ≤ proposedGuaranteedHarvest

/-- Section 91. Quantification through negotiation by ordinary or extended date. -/
def GuaranteedHarvestNegotiationTimely
    (coveredQuantificationNegotiated : Prop) (quantificationDate applicableDeadline : Nat) : Prop :=
  coveredQuantificationNegotiated ∧ quantificationDate < applicableDeadline

/-- Section 92. Interim negotiation between designated parties. -/
def InterimGuaranteedHarvestNegotiationApplies
    (interimPeriodCovered requiredGovernmentCreeAndInuitPartiesNegotiated : Prop) : Prop :=
  interimPeriodCovered ∧ requiredGovernmentCreeAndInuitPartiesNegotiated

/-- Section 93. Priority rule triggered by covered quota allocation or restrictions. -/
def HarvestAllocationPriorityRuleTriggered
    (governmentAllocatedQuotasOrOtherCoveredWildlifeRestriction : Prop) : Prop :=
  governmentAllocatedQuotasOrOtherCoveredWildlifeRestriction

/-- Section 94. Additional regulatory subjects specified by section. -/
def SupplementaryWildlifeRegulationAvailable
    (coveredStatutoryRulemakingSubject : Prop) : Prop :=
  coveredStatutoryRulemakingSubject

/-- Section 95. Fine ranges for prohibited conduct by conviction history. -/
def ProhibitedEquipmentOffenceFineSatisfied
    (coveredOffence : Prop) (repeatConviction : Bool) (fineDollars : Nat) : Prop :=
  coveredOffence ∧ (if repeatConviction then 1500 ≤ fineDollars ∧ fineDollars ≤ 7500 else 500 ≤ fineDollars ∧ fineDollars ≤ 5000)

/-- Section 96. Territorial outfitting offence fine depends on lodging and offence history. -/
def UnlicensedOutfittingFineSatisfied
    (unlicensedOutfittingInTerritory : Prop) (lodging repeatOffence : Bool) (fineDollars : Nat) : Prop :=
  unlicensedOutfittingInTerritory ∧ (if lodging then (if repeatOffence then 7500 ≤ fineDollars ∧ fineDollars ≤ 75000 else 2500 ≤ fineDollars ∧ fineDollars ≤ 25000) else (if repeatOffence then 3000 ≤ fineDollars ∧ fineDollars ≤ 15000 else 1000 ≤ fineDollars ∧ fineDollars ≤ 5000))

/-- Section 96.1. Offence based on listed provisions or knowing false information. -/
def OutfittingTransferOffenceApplies
    (listedProvisionBreached knowinglyFalseTransferInformationFurnished : Prop) : Prop :=
  listedProvisionBreached ∨ knowinglyFalseTransferInformationFurnished

/-- Section 97. Offence subject to historical exception for specified persons and areas. -/
def OutsideAuthorizedHarvestAreaOffenceApplies
    (exercisedHarvestRight outsideAuthorizedArea historicExceptionApplies : Prop) : Prop :=
  exercisedHarvestRight ∧ outsideAuthorizedArea ∧ ¬ historicExceptionApplies

/-- Section 97.1. Fine applies for covered activity without valid authority or compliance. -/
def UnauthorizedCommercialOrCaptiveWildlifeFineApplies
    (coveredActivity appropriateLicenceOrAuthorization compliesWithApplicableTerms : Prop) : Prop :=
  coveredActivity ∧ (¬ appropriateLicenceOrAuthorization ∨ ¬ compliesWithApplicableTerms)

/-- Section 98. Default fine range where special rule absent. -/
def DefaultHarvestOffenceFineSatisfied
    (coveredBreach specialRuleApplies : Prop) (fineDollars : Nat) : Prop :=
  coveredBreach ∧ ¬ specialRuleApplies ∧ 500 ≤ fineDollars ∧ fineDollars ≤ 5000

/-- Section 99. Party liable to same penalties for aiding or abetting. -/
def HarvestOffencePartyLiabilityApplies
    (aidedOrAbetted coveredInfringementCommitted : Prop) : Prop :=
  aidedOrAbetted ∧ coveredInfringementCommitted

/-- Section 100. Discretionary confiscation upon conviction, with procedural notice or presence condition. -/
def ConfiscationOrderAvailable
    (qualifiedConviction objectSeizedDuringInspection priorNoticeOrPresenceSatisfied : Prop) : Prop :=
  qualifiedConviction ∧ objectSeizedDuringInspection ∧ priorNoticeOrPresenceSatisfied

/-- Section 100.1. Transition applies until incorporation. -/
def NaskapiTransitionChapterApplies
    (landholdingCorporationLegallyIncorporated : Prop) : Prop :=
  ¬ landholdingCorporationLegallyIncorporated

/-- Section 100.2. Development Corporation acts in place of Landholding Corporation during transition. -/
def NaskapiDevelopmentCorporationSubstitutes
    (section100Point1TransitionApplies : Prop) : Prop :=
  section100Point1TransitionApplies

/-- Section 100.3. Act continues to apply with adaptations during transition. -/
def HarvestActAdaptedDuringTransition
    (section100Point1TransitionApplies : Prop) : Prop :=
  section100Point1TransitionApplies

/-- Section 101. Historical Consolidated Revenue Fund branch. -/
def ConsolidatedRevenueFundingBranchApplies
    (fiscalYear1978To1979 chargeOfApplyingActToQuebecGovernment : Prop) : Prop :=
  fiscalYear1978To1979 ∧ chargeOfApplyingActToQuebecGovernment

/-- Section 101.2. Signature and delegation conditions for legal attribution. -/
def DocumentBindingOnOrAttributedToMinister
    (ministerSigned designatedPublicServantSigned withinAuthorizedScope : Prop) : Prop :=
  ministerSigned ∨ (designatedPublicServantSigned ∧ withinAuthorizedScope)

/-- Section 102. Statutory assignment of administration. -/
def MinisterialAdministrationAssignmentApplies
    (appliesActInStatutoryRole : Prop) : Prop :=
  appliesActInStatutoryRole

/-- Section 103. Application to Government, departments and agencies. -/
def HarvestActBindsPublicActors
    (government governmentalDepartment governmentalAgency : Prop) : Prop :=
  government ∨ governmentalDepartment ∨ governmentalAgency

end QuebecLaw.JamesBayHarvestRights.Provisions128To157
