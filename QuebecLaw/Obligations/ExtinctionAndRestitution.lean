namespace QuebecLaw.Obligations

inductive Article1689TitleRecipient where
  | debtor
  | solidaryDebtor
  deriving Repr, DecidableEq

inductive Article1689Presumption where
  | noPresumedRelease
  | releaseOfRecipient
  | releaseOfAllDebtors
  deriving Repr, DecidableEq

def article1689PresumedRelease (recipient : Article1689TitleRecipient)
    (originalTitleVoluntarilySurrendered circumstancesIndicatePayment : Bool) :
    Article1689Presumption :=
  if originalTitleVoluntarilySurrendered && !circumstancesIndicatePayment then
    match recipient with
    | .debtor => .releaseOfRecipient
    | .solidaryDebtor => .releaseOfAllDebtors
  else .noPresumedRelease

inductive Article1690ShareBearingParty where
  | participatingCoDebtor
  | creditor
  deriving Repr, DecidableEq

/-- Extent of discharge of other co-debtors, or from release by one solidary creditor. -/
def article1690ReleaseExtent (shareOfReleasedDebtorOrReleasingCreditor : Nat) : Nat :=
  shareOfReleasedDebtorOrReleasingCreditor

/-- On reapportioning an insolvency loss, the creditor bears the released debtor's contribution. -/
def article1690InsolvencyShareBearer (shareBelongsToExpresslyReleasedDebtor : Bool) :
    Article1690ShareBearingParty :=
  if shareBelongsToExpresslyReleasedDebtor then .creditor else .participatingCoDebtor

def article1691PriorityOrHypothecRenunciationPresumesDebtRelease : Bool := false

/-- Extent of discharge of another surety after express release of one surety. -/
def article1692OtherSuretyDischarge (recourseAgainstReleasedSurety : Nat) : Nat :=
  recourseAgainstReleasedSurety

/-- A release payment can be credited only to another surety and up to that surety's recourse. -/
def article1692ReleasePaymentCredit (recipientIsOtherSurety : Bool)
    (releasePayment recourseAgainstReleasedSurety : Nat) : Nat :=
  if recipientIsOtherSurety then min releasePayment recourseAgainstReleasedSurety else 0

structure Article1693ImpossibilityFacts where
  debtorProvedImpossibilityDueToSuperiorForce : Bool
  debtorAlreadyInDefault : Bool
  creditorCouldNotHaveBenefitedAnyway : Bool
  debtorExpresslyAssumedSuperiorForceRisk : Bool
  deriving Repr

def Article1693ImpossibilityFacts.releasesDebtor (facts : Article1693ImpossibilityFacts) : Bool :=
  facts.debtorProvedImpossibilityDueToSuperiorForce &&
    (!facts.debtorAlreadyInDefault || facts.creditorCouldNotHaveBenefitedAnyway) &&
    !facts.debtorExpresslyAssumedSuperiorForceRisk

theorem Article1693ImpossibilityFacts.noReleaseIfRiskAssumed
    (facts : Article1693ImpossibilityFacts)
    (assumed : facts.debtorExpresslyAssumedSuperiorForceRisk = true) :
    facts.releasesDebtor = false := by
  simp [releasesDebtor, assumed]

/-- The general restitution rule for correlative performance after release for impossibility. -/
def article1694RestitutionTriggered (debtorReleasedForImpossibility
    creditorAlreadyPerformed : Bool) : Bool :=
  debtorReleasedForImpossibility && creditorAlreadyPerformed

/-- Where the released debtor performed in part, the creditor remains bound up to enrichment. -/
def article1694RemainingCreditorPerformanceLimit (creditorEnrichment : Nat) : Nat :=
  creditorEnrichment

/-- Net credit up to the outstanding claim after a classified qualifying acquisition. -/
def article1695AcquisitionRelease (marketValue claimsRankingAhead outstandingClaim : Nat) :
    Nat :=
  min outstandingClaim (marketValue - claimsRankingAhead)

/-- The separate full-release route for value received within three years of the sale. -/
def article1695ValueReceivedDischarges (receivedWithinThreeYears : Bool)
    (valueReceived claimIncludingInterestAndCosts disbursementsWithInterest
      claimsRankingAhead : Nat) : Bool :=
  receivedWithinThreeYears &&
    decide (claimIncludingInterestAndCosts + disbursementsWithInterest + claimsRankingAhead ≤
      valueReceived)

def article1696PresumesCreditorAcquired (buyerInConnivance buyerRelatedToCreditor : Bool) :
    Bool :=
  buyerInConnivance || buyerRelatedToCreditor

def article1697MaySeekJudicialAcquittance (debtorReleased creditorRefusedAcquittance : Bool) :
    Bool :=
  debtorReleased && creditorRefusedAcquittance

/-- A judgment declaring release stands as an acquittance as against the creditor. -/
def article1697JudgmentStandsAsAcquittance (judgmentDeclaresRelease : Bool) : Bool :=
  judgmentDeclaresRelease

def article1698ReleasesSuretiesAndOtherWarrantors (principalDebtorReleased : Bool) : Bool :=
  principalDebtorReleased

inductive Article1699RestitutionGround where
  | receivedWithoutRightOrInError
  | juridicalActRetroactivelyUndone
  | obligationsImpossibleBecauseOfSuperiorForce
  deriving Repr, DecidableEq

/-- Assumes a legal obligation to restore based on the supplied ground. -/
def article1699OrdinaryRestitutionApplies (ground : Option Article1699RestitutionGround) :
    Bool :=
  ground.isSome

/-- Exceptional judicial discretion when ordinary restitution would confer an undue advantage. -/
def article1699MayAdjustOrRefuseRestitution (restitutionWouldConferUndueAdvantage : Bool) :
    Bool :=
  restitutionWouldConferUndueAdvantage

inductive Article1700RestitutionMode where
  | inKind
  | byEquivalenceValuedAtReceipt
  deriving Repr, DecidableEq

def article1700Mode (inKindImpossibleOrSeriouslyInconvenient : Bool) :
    Article1700RestitutionMode :=
  if inKindImpossibleOrSeriouslyInconvenient then .byEquivalenceValuedAtReceipt else .inKind

end QuebecLaw.Obligations
