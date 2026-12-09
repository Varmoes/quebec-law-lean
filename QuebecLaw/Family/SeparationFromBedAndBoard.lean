namespace QuebecLaw.Family

def article493GroundForSeparation (willToShareCommunityGravelyUndermined : Bool) : Bool :=
  willToShareCommunityGravelyUndermined

structure MaritalCommunityBreakdownFacts where
  provedAccumulationMakingCommunityHardlyTolerable : Bool
  livingApartAtApplication : Bool
  seriousFailureOfMaritalObligation : Bool
  applicantInvokesOwnFailure : Bool
  deriving Repr

/-- Tests the listed grounds. Article 494's list is illustrative. -/
def MaritalCommunityBreakdownFacts.article494ListedGround
    (facts : MaritalCommunityBreakdownFacts) : Bool :=
  facts.provedAccumulationMakingCommunityHardlyTolerable || facts.livingApartAtApplication ||
    (facts.seriousFailureOfMaritalObligation && !facts.applicantInvokesOwnFailure)

def article495MayApplyWithoutDisclosingGround (spousesSubmittedDraftSettlingConsequencesForCourtApproval : Bool) :
    Bool :=
  spousesSubmittedDraftSettlingConsequencesForCourtApproval

def article495CourtGrantsWithAgreement
    (spousesSubmittedDraftSettlingConsequencesForCourtApproval genuineConsent interestsOfSpousesAndChildrenPreserved :
      Bool) : Bool :=
  spousesSubmittedDraftSettlingConsequencesForCourtApproval && genuineConsent && interestsOfSpousesAndChildrenPreserved

inductive SeparationCourtRole where
  | counselSpouses
  | fosterConciliation
  | protectChildInterestsAndRights
  deriving Repr, DecidableEq

def article496CourtRoles : List SeparationCourtRole :=
  [.counselSpouses, .fosterConciliation, .protectChildInterestsAndRights]

def article497ApplicationBySpousesAllowed (eitherOrBothSpousesApply : Bool) : Bool :=
  eitherOrBothSpousesApply

inductive MaritalCommunityTestimonyEffect where
  | noTestimonyEstablished
  | testimonyMaySuffice
  | additionalProofRequired
  deriving Repr, DecidableEq

def article498TestimonyEffect (onePartyTestified courtRequiresAdditionalProof : Bool) :
    MaritalCommunityTestimonyEffect :=
  if courtRequiresAdditionalProof then .additionalProofRequired
  else if onePartyTestified then .testimonyMaySuffice
  else .noTestimonyEstablished

def article499ApplicationReleasesCommunityObligation (applicationPresented : Bool) : Bool :=
  applicationPresented

inductive SeparationProvisionalMeasure where
  | orderSpouseToLeaveResidence
  | permitTemporaryRetentionOfFormerlyCommonUseMovables
  | decideChildCustodyAndEducation
  | fixChildMaintenanceContributions
  | orderInterimSpousalSupport
  | orderProvisionForProceedingCosts
  deriving Repr, DecidableEq

def article500AvailableMeasures : List SeparationProvisionalMeasure :=
  [.orderSpouseToLeaveResidence, .permitTemporaryRetentionOfFormerlyCommonUseMovables]

def article501CustodyAndEducationMeasure : SeparationProvisionalMeasure :=
  .decideChildCustodyAndEducation

def article501ChildMaintenanceToBeFixed : SeparationProvisionalMeasure :=
  .fixChildMaintenanceContributions

def article502AvailableMeasures : List SeparationProvisionalMeasure :=
  [.orderInterimSpousalSupport, .orderProvisionForProceedingCosts]

def article503ProvisionalMeasureReviewAvailable (newFactWarrantsReview : Bool) : Bool :=
  newFactWarrantsReview

/-- Applies the factors as assessed by the court. -/
def article504CourtMayAdjourn (couldFosterReconciliation couldAvoidSeriousInjuryToSpouseOrChild
    spousesAbleToSettleWithAgreementsCourtCanConsider : Bool) : Bool :=
  couldFosterReconciliation || couldAvoidSeriousInjuryToSpouseOrChild ||
    spousesAbleToSettleWithAgreementsCourtCanConsider

def article505ProceedingEnds (reconciledAfterApplication : Bool) : Bool :=
  reconciledAfterApplication

/-- A new post-reconciliation ground allows a fresh application supported by prior grounds. -/
def article505FreshApplicationRoute (groundAroseAfterReconciliation : Bool) : Bool :=
  groundAroseAfterReconciliation

/-- A true result bars a presumption based solely on resumption for this duration. -/
def article506CohabitationAloneCannotRaisePresumption (daysResumed : Nat) : Bool :=
  decide (daysResumed < 90)

structure SeparationJudgmentEffect where
  releasedFromCommunityOfLife : Bool
  marriageBondPreserved : Bool
  deriving Repr, DecidableEq

def article507SeparationEffect : SeparationJudgmentEffect :=
  ⟨true, true⟩

inductive SeparationPropertyEffectDate where
  | applicationDate
  | cessationOfCommunityOfLife
  deriving Repr, DecidableEq

/-- Effective date between the spouses. -/
def article508PropertyEffectDate (separationAsToPropertyApplies courtOrdersRetroactivity : Bool) :
    Option SeparationPropertyEffectDate :=
  if !separationAsToPropertyApplies then none
  else if courtOrdersRetroactivity then some .cessationOfCommunityOfLife
  else some .applicationDate

end QuebecLaw.Family
