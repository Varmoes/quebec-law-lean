namespace QuebecLaw.MunicipalCourts.Amendments

/-- Section 101. Government proceeds at expiry of notice period and order takes effect on the fifteenth day after publication. -/
def suspensionRequired
    (noticePeriodExpired : Prop) : Prop :=
  noticePeriodExpired

/-- Section 102. Preserves jurisdiction for previously rolled cases at place specified. -/
def suspendedCourtRetainsRolledCase
    (enteredOnRollBeforeSuspensionEffective judgeSitsAtPlaceInOrder : Prop) : Prop :=
  enteredOnRollBeforeSuspensionEffective ∧ judgeSitsAtPlaceInOrder

/-- Section 103. Unrolled pending files transferred within following month and parties notified. -/
def suspensionFileTransferComplies
    (pendingCaseInAffectedTerritory previouslyUnrolled transferredWithinFollowingMonth
    competentDestination partiesNotified : Prop) : Prop :=
  pendingCaseInAffectedTerritory ∧ previouslyUnrolled → transferredWithinFollowingMonth ∧
    competentDestination ∧ partiesNotified

/-- Section 104. Government lifting order, effective date and notification, with exception for cases transferred under section 103. -/
def suspensionLiftingAvailable
    (ministerRecommends governmentDecidesAgainstAbolition : Prop) : Prop :=
  ministerRecommends ∧ governmentDecidesAgainstAbolition

/-- Section 105. Council may pass by-law to abolish court serving its territory. -/
def municipalAbolitionBylawAvailable
    (municipalCouncil courtHasJurisdictionOverItsTerritory : Prop) : Prop :=
  municipalCouncil ∧ courtHasJurisdictionOverItsTerritory

/-- Section 106. Every participating municipality adopts abolition by-law. -/
def commonCourtAbolitionSupported
    (eachOriginalAndSubsequentPartyCouncilAdoptedBylaw : Prop) : Prop :=
  eachOriginalAndSubsequentPartyCouncilAdoptedBylaw

/-- Section 107. Participating council may pass by-law to withdraw territory. -/
def territorialWithdrawalBylawAvailable
    (municipalCouncil originalOrSubsequentPartyToCommonCourtAgreement : Prop) : Prop :=
  municipalCouncil ∧ originalOrSubsequentPartyToCommonCourtAgreement

/-- Section 108. Submission for approval and majority of council members for local municipality. -/
def abolitionOrWithdrawalBylawSubmissionComplies
    (submittedForGovernmentApproval localMunicipality affirmativeMajorityOfMembers : Prop) :
    Prop :=
  submittedForGovernmentApproval ∧ (localMunicipality → affirmativeMajorityOfMembers)

/-- Section 109. Certified copies and notification to statutory recipients. -/
def bylawTransmissionComplies
    (certifiedCopyToJusticeMinister municipalAffairsMinisterNotified
    copiesSentToAllParticipatingMunicipalitiesIfApplicable : Prop) : Prop :=
  certifiedCopyToJusticeMinister ∧ municipalAffairsMinisterNotified ∧
    copiesSentToAllParticipatingMunicipalitiesIfApplicable

/-- Section 110. Minister may require necessary material and municipal staff must furnish it. -/
def requiredBylawDocumentsFurnished
    (justiceMinisterRequiresNecessaryDocumentsOrInformation
    furnishedByMunicipalOfficersOrEmployees : Prop) : Prop :=
  justiceMinisterRequiresNecessaryDocumentsOrInformation →
    furnishedByMunicipalOfficersOrEmployees

/-- Section 111. Conditional approval and separate publication effective date. Remaining-territory condition includes section 10 exception. -/
def governmentBylawApprovalAvailable
    (justiceMinisterRecommends consultedMunicipalAffairsMinister
    abolitionInterestsOfJusticeMetIfApplicable withdrawalAgreementMetIfApplicable
    assetLiabilityApportionmentMetIfApplicable remainingTerritoryConditionMetIfApplicable :
    Prop) : Prop :=
  justiceMinisterRecommends ∧ consultedMunicipalAffairsMinister ∧
    abolitionInterestsOfJusticeMetIfApplicable ∧ withdrawalAgreementMetIfApplicable ∧
    assetLiabilityApportionmentMetIfApplicable ∧ remainingTerritoryConditionMetIfApplicable

/-- Section 112. Minimum one month in notice, published and copied to required recipients. -/
def forcedAbolitionNoticeComplies
    (noticeOfRecommendation publishedInGazette copiesToMunicipalityClerkJudgeAndChief : Prop)
    (periodMonths : Nat) : Prop :=
  noticeOfRecommendation ∧ publishedInGazette ∧ copiesToMunicipalityClerkJudgeAndChief ∧ 1 ≤
    periodMonths

/-- Section 113. Post-receipt section 30 displacement and refusal to file new suits for affected territory. -/
def newProceedingFilingBarApplies
    (clerkReceivedNotice affectedTerritory suitNotAlreadyInRegister : Prop) : Prop :=
  clerkReceivedNotice ∧ affectedTerritory ∧ suitNotAlreadyInRegister

/-- Section 114. Government abolition or territorial abolition at expiry, with subsequent effective date and chief judge notification. -/
def forcedAbolitionRequired
    (noticePeriodExpired : Prop) : Prop :=
  noticePeriodExpired

/-- Section 115. Distinguishes total abolition from forced territorial withdrawal. -/
def agreementTermsContinueAfterForcibleAbolition
    (forcedCourtAbolition agreementAssetLiabilityRulesApply forcedTerritorialAbolition
    withdrawalConditionsApply : Prop) : Prop :=
  (forcedCourtAbolition → agreementAssetLiabilityRulesApply) ∧ (forcedTerritorialAbolition →
    withdrawalConditionsApply)

/-- Section 117.2. File transfer for unrolled pending cases, with successor-court branch and adapted joinder to existing court. -/
def abolitionOrWithdrawalTransferComplies
    (pendingAffectedPreviouslyUnrolledCase transferredWithinMonthFromApplicableOrder
    destinationProper partiesNotified : Prop) : Prop :=
  pendingAffectedPreviouslyUnrolledCase → transferredWithinMonthFromApplicableOrder ∧
    destinationProper ∧ partiesNotified

/-- Section 117.3. Continuation of execution, with collector category matched to event. -/
def penalJudgmentExecutionPostChangeComplies
    (penalJudgmentBeforeAbolitionOrWithdrawal collectorProper afterApplicableOrderEffective
    competentJudgeExercisesChapterXIIIPowersIfNeeded : Prop) : Prop :=
  penalJudgmentBeforeAbolitionOrWithdrawal → collectorProper ∧ afterApplicableOrderEffective ∧
    competentJudgeExercisesChapterXIIIPowersIfNeeded

/-- Section 117.4. Forced execution of pre-change civil judgment in event-specific receiving court. -/
def civilJudgmentExecutionPostChangeComplies
    (civilJudgmentBeforeAbolitionOrWithdrawal afterApplicableOrderEffective properExecutionCourt
    : Prop) : Prop :=
  civilJudgmentBeforeAbolitionOrWithdrawal → afterApplicableOrderEffective ∧
    properExecutionCourt

/-- Section 117.5. Continuity of applicable costs, clerk duties and municipal financial obligations during transition. -/
def implementationPeriodContinuityComplies
    (implementationUnderway applicableCostsRegulationsContinue
    clerkDutiesContinueWhereApplicable municipalitiesContinueCoveredPayments : Prop) : Prop :=
  implementationUnderway → applicableCostsRegulationsContinue ∧
    clerkDutiesContinueWhereApplicable ∧ municipalitiesContinueCoveredPayments

/-- Section 118. Four operative regulatory topics. Paragraphs 1–5 repealed. -/
def municipalCourtRegulationSubjectAuthorized
    (clerkDutyIncompatibility prosecutorDutyIncompatibility premisesAndPropertyStandards
    nonPenalProcedureCostsTariff : Prop) : Prop :=
  clerkDutyIncompatibility ∨ prosecutorDutyIncompatibility ∨ premisesAndPropertyStandards ∨
    nonPenalProcedureCostsTariff

/-- Sections 101 and 104. The order takes effect on day fifteen after publication. -/
def suspensionOrderEffectiveDay (gazettePublicationDay : Nat) : Nat :=
  gazettePublicationDay + 15

/-- Sections 111 and 114. The order can specify an effective date after the ordinary date. -/
def abolitionOrderEffectiveDay (gazettePublicationDay : Nat) (laterDay : Option Nat) : Nat :=
  max (gazettePublicationDay + 15) (laterDay.getD (gazettePublicationDay + 15))

/-- Section 104. A transferred case stays with the receiving court after lifting. -/
def receivingCourtRetainsTransferredCase (transferredUnder103 suspensionLifted : Prop) : Prop :=
  transferredUnder103 ∧ suspensionLifted

inductive CourtChange where
  | abolition | withdrawal | successorOrJoiningExisting

inductive CourtDestination where
  | competentDistrictCourt | formerMunicipalCourt | receivingMunicipalCourt
  deriving DecidableEq

/-- Section 117.2. A successor municipal court takes the files under the alternate clock. -/
def fileTransferDestination (change : CourtChange) : CourtDestination :=
  match change with
  | .abolition | .withdrawal => .competentDistrictCourt
  | .successorOrJoiningExisting => .receivingMunicipalCourt

/-- Sections 117.3 and 117.4. The origin of the collector for penal execution or
the forum for civil execution depends on the effective order. -/
def executionDestinationAvailable (change : CourtChange) (destination : CourtDestination) : Prop :=
  match change with
  | .abolition => destination = .competentDistrictCourt
  | .withdrawal => destination = .competentDistrictCourt ∨ destination = .formerMunicipalCourt
  | .successorOrJoiningExisting => destination = .receivingMunicipalCourt

end QuebecLaw.MunicipalCourts.Amendments
