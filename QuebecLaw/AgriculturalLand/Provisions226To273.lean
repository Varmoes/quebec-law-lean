namespace QuebecLaw.AgriculturalLand.Provisions226To273

/-- P-41.1, s. 88. Knowing assistance or inducement. -/
def partyLiabilityForKnowingAssistance (knows aidsByActOrOmission advisesEncouragesOrIncites : Prop) : Prop :=
  knows ∧ (aidsByActOrOmission ∨ advisesEncouragesOrIncites)

/-- P-41.1, s. 89. Entity offence and prescription, authorization or consent grounds. -/
def entityOffenceParticipantCovered (entityCommittedOffence coveredRole prescribedAuthorizedOrConsented : Prop) : Prop :=
  entityCommittedOffence ∧ coveredRole ∧ prescribedAuthorizedOrConsented

/-- P-41.1, s. 89.1. Fine bands for unpenalized contraventions. -/
def residualFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (1000, 10000) else (6000, 60000)

/-- P-41.1, s. 90. Repeat-offence fine per hectare or fraction; area rounding and first-offence fine remain open. -/
def repeatHectareFineBounds (roundedHectares : Nat) : Nat × Nat :=
  (30000 * roundedHectares, 50000 * roundedHectares)

/-- P-41.1, s. 90.0.1. Fine bands for classified lesser-area and other listed offences. -/
def lesserAreaOrListedOffenceFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (5000, 50000) else (30000, 300000)

/-- P-41.1, s. 90.1. Fine bands for listed declaration, inspection, permit and security offences. -/
def declarationInspectionAndPermitFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (2500, 25000) else (15000, 150000)

/-- P-41.1, s. 90.2. Fine bands for listed order, permit and restoration offences. -/
def orderPermitAndRestorationFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (10000, 100000) else (60000, 600000)

/-- P-41.1, s. 90.3. Ordinary multiplier, subject to §90 paragraph 2. -/
def ordinaryRepeatFineMultiplier (priorOffences : Nat) : Nat :=
  match priorOffences with | 0 => 1 | 1 => 2 | _ => 3

/-- P-41.1, s. 90.4. Reasons for minimum fine despite aggravating factor. -/
def minimumFineReasonsRequired (minimumFineImposed aggravatingFactorPresent : Prop) : Prop :=
  minimumFineImposed ∧ aggravatingFactorPresent

/-- P-41.1, s. 91. Three-year period from inspection start for specified offences. -/
def inspectionBasedLimitationYears : Nat :=
  3

/-- P-41.1, s. 95. Designation-only recourse bar. -/
def designationOnlyRecourseBar (coveredDefendant basedSolelyOnInclusion : Prop) : Prop :=
  coveredDefendant ∧ basedSolelyOnInclusion

/-- P-41.1, s. 96. Withdrawal notice and ensuing file transfer and notice. -/
def governmentWithdrawalComplies (writtenNoticeToCommission dossierTransferred interestedPersonsNotified : Prop) : Prop :=
  writtenNoticeToCommission ∧ dossierTransferred ∧ interestedPersonsNotified

/-- P-41.1, s. 96.1. Cross-application to §96 government decision. -/
def governmentDecisionCrossReferences : List String :=
  ["66(2)", "66.1"]

/-- P-41.1, s. 97. Prior Commission authorization for a covered permit replacing agriculture. -/
def nonagriculturalPermitConcurrenceGate (coveredApplication priorCommissionAuthorization : Prop) : Prop :=
  coveredApplication → priorCommissionAuthorization

/-- P-41.1, s. 98. Precedence over inconsistent instruments within statutory scope. -/
def agriculturalActPrevails (coveredConflictingInstrument : Prop) : Prop :=
  coveredConflictingInstrument

/-- P-41.1, s. 98.1. Municipal written information request. -/
def separationDistanceWrittenRequestAvailable (neededForCoveredSeparationRule farmOperator : Prop) : Prop :=
  neededForCoveredSeparationRule ∧ farmOperator

/-- P-41.1, s. 100. Post-authorization recourse bar and exceptions. -/
def modernFarmRecourseBarGate (coveredClaim laterBuilding authorizedOperationCompliant deliberateOrGrossFault damageNotDirectlyFarmRelated : Prop) : Prop :=
  coveredClaim ∧ laterBuilding ∧ authorizedOperationCompliant ∧ ¬ deliberateOrGrossFault ∧ ¬ damageNotDirectlyFarmRelated

/-- P-41.1, s. 100.1. Post-June 20, 1985 declaration branch with fraud and notice exceptions. -/
def post1985DeclarationDeemedCompliant (qualifyingDeclaration moreThanThreeMonths fraud timelyNonComplianceNotice : Prop) : Prop :=
  qualifyingDeclaration ∧ moreThanThreeMonths ∧ ¬ fraud ∧ ¬ timelyNonComplianceNotice

/-- P-41.1, s. 101. Prior use or permit governs the affected surface when the Act applies. -/
def priorNonagriculturalUseRight (coveredLot priorUse priorPermitForArea : Prop) : Prop :=
  coveredLot ∧ (priorUse ∨ priorPermitForArea)

/-- P-41.1, s. 101.1. Additional or changed non-agricultural principal-use approval trigger. -/
def changedMainUseRequiresAuthorization (coveredChange afterStatutoryDate : Prop) : Prop :=
  coveredChange ∧ afterStatutoryDate

/-- P-41.1, s. 101.2. Two exceptions permitting an added dwelling on covered residential-right land. -/
def additionalDwellingPermitted (regulatoryExceptionSatisfied commissionAuthorized : Prop) : Prop :=
  regulatoryExceptionSatisfied ∨ commissionAuthorized

/-- P-41.1, s. 102. Interruption or abandonment alone does not extinguish right. -/
def interruptionAlonePreservesPriorRight (priorRight independentlyExtinguished : Prop) : Prop :=
  priorRight ∧ ¬ independentlyExtinguished

/-- P-41.1, s. 103. Ceiling for qualified residential or commercial, industrial or institutional enlargement. -/
def priorUseExpansionCeilingSquareMetres (residential : Bool) : Nat :=
  if residential then 5000 else 10000

/-- P-41.1, s. 104. Prior public-service branch with covered entity and act classifications supplied. -/
def legacyPublicServiceBranchApplies (qualifiedPriorPublicServiceUseAcquisitionOrAuthorization : Prop) : Prop :=
  qualifiedPriorPublicServiceUseAcquisitionOrAuthorization

/-- P-41.1, s. 104.1. Alienation to outside transferee extinguishes public utility right. -/
def publicUtilityRightExtinguishedOnTransfer (alienated transfereeWithinPermittedClasses : Prop) : Prop :=
  alienated ∧ ¬ transfereeWithinPermittedClasses

/-- P-41.1, s. 105. 60/120 metre limit using whole-metre inputs for qualified use and serviced-road branch. -/
def servicedRoadRightWithinDistance (eligibleServicedPublicRoad : Prop) (isResidential : Bool) (metresFromRightOfWay : Nat) : Prop :=
  eligibleServicedPublicRoad ∧ metresFromRightOfWay ≤ (if isResidential then 60 else 120)

/-- P-41.1, s. 105.1. Land Registry presentation through certified copy. -/
def registryPresentationGate (commissionDecisionOrOrder certifiedTrueCopy : Prop) : Prop :=
  commissionDecisionOrOrder ∧ certifiedTrueCopy

/-- P-41.1, s. 105.2. Prior RCM consultation before Commission adjustment. -/
def adjustedZonePlanPreparationAvailable (affectedRcmConsulted : Prop) : Prop :=
  affectedRcmConsulted

/-- P-41.1, s. 105.3. Adapted cross-references for adjusted plan. -/
def adjustedZonePlanCrossReferences : List String :=
  ["49", "50", "51", "52", "53", "54", "69.4"]

/-- P-41.1, s. 105.4. Pre-decree transition with classified Schedule B group. -/
def firstDecreeMunicipalTransition (firstDecreeUnder587InForce municipalityInApplicableScheduleGroup : Prop) : Prop :=
  ¬ firstDecreeUnder587InForce ∧ municipalityInApplicableScheduleGroup

/-- P-41.1, s. 105.5. Temporary group coverage for §79.0.6 first paragraph subparagraph 2. -/
def firstLandOwnershipDecreeTransition (firstDecreeUnder7905InForce municipalityInGroupsAToD : Prop) : Prop :=
  ¬ firstDecreeUnder7905InForce ∧ municipalityInGroupsAToD

/-- P-41.1, s. 114. 1978–79 revenue-fund branch. -/
def applicationCostsFromConsolidatedRevenue (isFiscal1978To1979 : Prop) : Prop :=
  isFiscal1978To1979

/-- P-41.1, s. 115. General ministerial responsibility subject to §79.20. -/
def ministerResponsibleForCarryingOutAct (section7920Exception : Prop) : Prop :=
  ¬ section7920Exception

/-- P-41.1, s. 116. Statutory effective date of 9 November 1978. -/
def statutoryEffectiveDate : Nat × Nat × Nat :=
  (1978, 11, 9)

end QuebecLaw.AgriculturalLand.Provisions226To273
