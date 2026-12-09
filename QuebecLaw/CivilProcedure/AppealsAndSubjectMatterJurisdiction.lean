namespace QuebecLaw.CivilProcedure

def article28_pilotProcedureRegulationRequirements
    (consideredEffectsOnRights relevantChiefJusticeOrJudgeAgreed barreauConsulted
      relevantChambersConsultedWhereApplicable judicialDistrictsSpecified : Prop)
    (durationWithinThreeYears : Prop) : Prop :=
  consideredEffectsOnRights ∧ relevantChiefJusticeOrJudgeAgreed ∧ barreauConsulted ∧
    relevantChambersConsultedWhereApplicable ∧ judicialDistrictsSpecified ∧ durationWithinThreeYears

def article29_courtOfAppealIsDefaultForum
    (judgmentOfAnotherCourtAppealable appealAssignedByProvisionElsewhere : Prop) : Prop :=
  judgmentOfAnotherCourtAppealable ∧ ¬ appealAssignedByProvisionElsewhere

inductive Article30AppealGround where
  | finalSuperiorCourtJudgment | finalCourtOfQuebecJudgment
  | personalIntegrityStatusOrCapacity | specialStateRights | contempt

inductive Article30LeaveCategory where
  | lowValue | nonContentiousNotAppealableAsOfRight | dismissalForAbuse
  | interventionDenied | specifiedSuperiorCourtJudicialReview | costsForSubstantialBreach
  | prejudgmentSeizureConfirmedOrQuashed | execution

def article30_appealAsOfRight (_ground : Article30AppealGround) (requiresLeave : Prop) : Prop :=
  ¬ requiresLeave

def article30_leaveBasedOnCategory (_category : Article30LeaveCategory) : Prop := True

/-- Values in cents. The ordinary sum counts first-instance accrued interest and article 1619
indemnity. The separate branch takes only the additional bodily-injury damages at issue. -/
def article30_valueAtIssue (value accruedInterest additionalIndemnity : Nat)
    (additionalBodilyInjuryDamagesOnly : Option Nat) : Nat :=
  additionalBodilyInjuryDamagesOnly.getD (value + accruedInterest + additionalIndemnity)

def article30_belowLeaveThreshold (valueAtIssue : Nat) : Prop := valueAtIssue < 6000000

def article30_appealJudgeGrantsLeave (judgeFindsMatterShouldBeSubmitted : Prop) : Prop :=
  judgeFindsMatterShouldBeSubmitted

inductive ProtectedEvidenceObjection where
  | publicServantDiscretion | professionalSecrecy | journalisticSourceConfidentiality

def article31_appealAsOfRight (superiorOrQuebecCourtJudgmentDuringProceeding
    disallowsProtectedEvidenceObjection : Prop) (_objection : ProtectedEvidenceObjection) : Prop :=
  superiorOrQuebecCourtJudgmentDuringProceeding ∧ disallowsProtectedEvidenceObjection

def article31_leaveGround (superiorOrQuebecCourtJudgmentDuringProceeding
    appealJudgeConsidersPartDeterminedOrIrremediableInjury : Prop) : Prop :=
  superiorOrQuebecCourtJudgmentDuringProceeding ∧ appealJudgeConsidersPartDeterminedOrIrremediableInjury

def article31_promptAppealRequired (appealsWithoutDelay : Prop) : Prop := appealsWithoutDelay

def article31_proceedingStayed
    (judgeOrderedStay appealedJudgmentMadeDuringTrial : Prop) : Prop :=
  judgeOrderedStay ∧ ¬ appealedJudgmentMadeDuringTrial

def article31_pendingTrialAppealBars
    (appealedJudgmentMadeDuringTrial appealStillPending judgmentOnMeritsOrHearingApplicableEvidence :
      Prop) : Prop :=
  appealedJudgmentMadeDuringTrial ∧ appealStillPending ∧ judgmentOnMeritsOrHearingApplicableEvidence

def article31_onlyChallengeOnMeritsAppeal
    (otherTrialJudgment allowsEvidenceObjection : Prop) : Prop :=
  otherTrialJudgment ∧ ¬ allowsEvidenceObjection

inductive ProceduralMeasureUnderArticle32 where
  | caseManagement | continuance | joinderOrSeverance | stayOfTrial
  | splittingProceeding | pretrialDiscovery

def article32_leaveException (_measure : ProceduralMeasureUnderArticle32)
    (appearsUnreasonableUnderGuidingPrinciples : Prop) : Prop :=
  appearsUnreasonableUnderGuidingPrinciples

def article33_superiorCourtGeneralOriginalJurisdiction
    (formallyAndExclusivelyAssignedElsewhere : Prop) : Prop :=
  ¬ formallyAndExclusivelyAssignedElsewhere

inductive SuperiorCourtExclusiveMatter where
  | classAction | injunction

def article33_superiorCourtExclusiveJurisdiction (_matter : SuperiorCourtExclusiveMatter) : Prop :=
  True

inductive QuebecJudicialReviewTarget where
  | quebecCourtOtherThanCourtOfAppeal | publicBody | publicOrPrivateLegalPerson
  | partnershipAssociationOrOtherGroupWithoutJuridicalPersonality

def article34_superiorCourtReviewAvailable (_target : QuebecJudicialReviewTarget)
    (appliesForJudicialReview excludedOrAssignedExclusivelyByLaw lackOrExcessOfJurisdiction : Prop) :
    Prop :=
  appliesForJudicialReview ∧ (¬ excludedOrAssignedExclusivelyByLaw ∨ lackOrExcessOfJurisdiction)

inductive MonetaryJurisdictionBand where
  | courtOfQuebecExclusive | concurrentChoice | outsideCourtOfQuebecUnderArticle35
  deriving DecidableEq

structure Article35MonetaryLimits where
  exclusiveUpperLimit : Nat
  concurrentUpperLimit : Nat

/-- Publisher snapshot's statutory base amounts, in cents. Effective indexed amounts are inputs. -/
def article35_baseLimits : Article35MonetaryLimits := ⟨7500000, 10000000⟩

def article35_monetaryJurisdiction
    (limits : Article35MonetaryLimits) (valueOrClaimExcludingInterest : Nat)
    (familyMatter assignedFormallyAndExclusivelyElsewhere : Bool) : MonetaryJurisdictionBand :=
  if familyMatter || assignedFormallyAndExclusivelyElsewhere then .outsideCourtOfQuebecUnderArticle35
  else if valueOrClaimExcludingInterest < limits.exclusiveUpperLimit then .courtOfQuebecExclusive
  else if valueOrClaimExcludingInterest < limits.concurrentUpperLimit then .concurrentChoice
  else .outsideCourtOfQuebecUnderArticle35

def article35_ancillaryApplicationWithinJurisdiction
    (mainApplicationWithinJurisdiction ancillaryApplication : Prop) : Prop :=
  mainApplicationWithinJurisdiction ∧ ancillaryApplication

def article35_courtOfQuebecLosesJurisdiction (limits : Article35MonetaryLimits)
    (amendedClaim crossClaimConsideredSeparately : Option Nat) : Prop :=
  (∃ claim, amendedClaim = some claim ∧ limits.concurrentUpperLimit ≤ claim) ∨
    (∃ claim, crossClaimConsideredSeparately = some claim ∧ limits.concurrentUpperLimit ≤ claim)

def article35_superiorCourtTransfersToExclusiveCourtOfQuebecBand
    (limits : Article35MonetaryLimits) (newValueOrAmountExcludingInterest : Nat) : Prop :=
  newValueOrAmountExcludingInterest < limits.exclusiveUpperLimit

def article35_plaintiffChoiceContinues (chosenCourtRetainsJurisdiction : Prop) : Prop :=
  chosenCourtRetainsJurisdiction

def article35_transferAuthorized (allPartiesAgree orCourtOrders : Prop) : Prop :=
  allPartiesAgree ∨ orCourtOrders

def article35_joinedPlaintiffsWithinJurisdiction (Plaintiff : Type)
    (eachApplicationWithinJurisdiction : Plaintiff → Prop) : Prop :=
  ∀ plaintiff, eachApplicationWithinJurisdiction plaintiff

def article35_indexedStepReached (cumulativeIndexIncreaseInCents : Nat) : Prop :=
  500000 ≤ cumulativeIndexIncreaseInCents

def article35_nextPublishedLimit (currentLimitInCents : Nat) : Nat := currentLimitInCents + 500000

def article35_indexChangeTiming (firstTriggerYear effectiveSeptemberYear : Nat)
    (publishedByFirstOfAugustInEffectiveYear : Prop) : Prop :=
  effectiveSeptemberYear = firstTriggerYear + 1 ∧ publishedByFirstOfAugustInEffectiveYear

def article35_pendingApplicationContinuesInSeizedCourt
    (filedBeforeSeptemberFirstInEffectiveYear : Prop) : Prop :=
  filedBeforeSeptemberFirstInEffectiveYear

inductive PublicDebtApplication where
  | recoverStatutoryDebt | contestDebtExistenceOrAmount | reimbursementOfOverpayment

def article36_courtOfQuebecJurisdiction
    (municipalitySchoolServiceCentreOrSchoolBoard municipalCourtJurisdiction : Prop) :
    PublicDebtApplication → Prop
  | .recoverStatutoryDebt | .contestDebtExistenceOrAmount =>
    municipalitySchoolServiceCentreOrSchoolBoard ∧ ¬ municipalCourtJurisdiction
  | .reimbursementOfOverpayment => municipalitySchoolServiceCentreOrSchoolBoard

def article37_adoptionWithinCourtOfQuebecExclusiveJurisdiction : Prop := True

inductive RelatedYouthApplication where
  | custody | emancipation | parentalAuthority | suppletiveTutorship
  | tutorshipRequestedByYouthProtectionDirector

def article37_mayHearRelatedApplication (adoptionOrYouthProtectionAlreadyBeforeCourt related : Prop)
    (_matter : RelatedYouthApplication) : Prop :=
  adoptionOrYouthProtectionAlreadyBeforeCourt ∧ related

def article37_mayHearChildSupport (rulesOnCustody relatedChildSupport : Prop) : Prop :=
  rulesOnCustody ∧ relatedChildSupport

def article37_1_surrogacyFiliationExclusiveJurisdiction
    (surrogacyFiliationApplication relatedNameChangeApplication : Prop) : Prop :=
  surrogacyFiliationApplication ∨ relatedNameChangeApplication

inductive UnionApplicationMatter where
  | childCustody | childOrSpousalSupport | civilUnionDissolution | partitionOfFamilyOrParentalPatrimony
  | otherPatrimonialRightsOfUnionOrCommunityOfLife | protectionOfFamilyResidence

def article37_2_unionExclusiveJurisdiction (concernsCivilOrParentalUnion : Prop)
    (_matter : UnionApplicationMatter) : Prop :=
  concernsCivilOrParentalUnion

inductive AncillaryUnionMatter where
  | emancipation | legalTutorship | suppletiveTutorship

def article37_2_ancillaryCourtAuthority (unionApplicationAlreadyBeforeCourt related : Prop)
    (_matter : AncillaryUnionMatter) : Prop :=
  unionApplicationAlreadyBeforeCourt ∧ related

def article37_2_parentalAuthorityAndRelatedNameJurisdiction
    (parentalAuthorityApplicationByParents relatedNameChangeApplication : Prop) : Prop :=
  parentalAuthorityApplicationByParents ∨ relatedNameChangeApplication

def article37_2_adultChildSupportJurisdiction
    (adultChildClaimsSupport parentsFormOrFormedCivilOrParentalUnion : Prop) : Prop :=
  adultChildClaimsSupport ∧ parentsFormOrFormedCivilOrParentalUnion

def article38_confinementExclusiveJurisdiction
    (healthOrSocialServicesInstitution forOrAfterPsychiatricAssessment lacksConsent : Prop) : Prop :=
  healthOrSocialServicesInstitution ∧ forOrAfterPsychiatricAssessment ∧ lacksConsent

def article39_arbitrationExclusiveJurisdiction (courtOfQuebecCompetentOnUnderlyingDispute : Prop) :
    Prop :=
  courtOfQuebecCompetentOnUnderlyingDispute

def article39_foreignDecisionRecognitionAndEnforcementExclusiveJurisdiction
    (decisionRenderedOutsideQuebec matterWithinCourtOfQuebecJurisdiction : Prop) : Prop :=
  decisionRenderedOutsideQuebec ∧ matterWithinCourtOfQuebecJurisdiction

end QuebecLaw.CivilProcedure
