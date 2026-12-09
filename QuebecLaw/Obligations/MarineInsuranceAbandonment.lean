namespace QuebecLaw.Obligations

/-- The basic duty is subject to the separate exceptions and waiver rules. -/
def article2587OrdinaryNoticeRequired (electedAbandonment actualTotalLoss : Bool) : Bool :=
  electedAbandonment && !actualTotalLoss

/-- Supply the final notice duty after applying all exceptions and any waiver. -/
def article2587LimitedToPartialLossAction (noticeRequired properNoticeGiven : Bool) : Bool :=
  noticeRequired && !properNoticeGiven

/-- No special form or substance is imposed beyond manifest intent to abandon unconditionally. -/
def article2588NoticeMeetsIntentRequirement (manifestsUnconditionalAbandonment : Bool) : Bool :=
  manifestsUnconditionalAbandonment

inductive Article2589LossInformation where
  | reliable
  | doubtful
  deriving Repr, DecidableEq

inductive Article2589TimingRule where
  | diligentNoticeAfterReliableInformation
  | reasonableTimeToInvestigate
  deriving Repr, DecidableEq

def Article2589LossInformation.timingRule (information : Article2589LossInformation) :
    Article2589TimingRule :=
  match information with
  | .reliable => .diligentNoticeAfterReliableInformation
  | .doubtful => .reasonableTimeToInvestigate

/-- The benefit test is made when the insured learns of the loss. -/
def article2590NoticeExcused (noPossibleBenefitFromNoticeAtInformationTime : Bool) : Bool :=
  noPossibleBenefitFromNoticeAtInformationTime

def article2591InsurerMustNotifyReinsurer : Bool :=
  false

inductive Article2592InsurerResponse where
  | acceptsExpressly
  | conductImpliesAcceptance
  | refuses
  | mereSilence
  deriving Repr, DecidableEq

/-- Applies to abandonment validly tendered; a notice waiver is classified separately. -/
def Article2592InsurerResponse.isAcceptance (response : Article2592InsurerResponse) : Bool :=
  match response with
  | .acceptsExpressly | .conductImpliesAcceptance => true
  | .refuses | .mereSilence => false

def article2592NoticeExcusedByWaiver (insurerWaivedNotice : Bool) : Bool :=
  insurerWaivedNotice

structure Article2593AcceptanceEffects where
  noticeSufficiencyAdmitted : Bool
  abandonmentIrrevocable : Bool
  indemnityObligationConclusivelyAdmitted : Bool
  deriving Repr, DecidableEq

def article2593AcceptanceEffects (insurerAcceptedNotice : Bool) : Article2593AcceptanceEffects :=
  ⟨insurerAcceptedNotice, insurerAcceptedNotice, insurerAcceptedNotice⟩

inductive Article2594AcceptedAbandonmentEffect where
  | insurerAcquiresRemainingInterestAndIncidentsFromLoss
  | noTransferUnderThisArticle
  deriving Repr, DecidableEq

def article2594AcceptedAbandonmentEffect (insurerAcceptedAbandonment : Bool) :
    Article2594AcceptedAbandonmentEffect :=
  if insurerAcceptedAbandonment then .insurerAcquiresRemainingInterestAndIncidentsFromLoss
  else .noTransferUnderThisArticle

/-- For an accepted abandonment of a ship, use post-loss earnings and earning costs. -/
def article2594NetPostLossFreight (freightEarnedAfterLoss expensesIncurredAfterLoss : Nat) :
    Nat :=
  freightEarnedAfterLoss - expensesIncurredAfterLoss

def article2594ReasonableCarriageRemunerationApplies (acceptedAbandonmentOfShip
    shipOwnersGoodsCarriedAfterLoss : Bool) : Bool :=
  acceptedAbandonmentOfShip && shipOwnersGoodsCarriedAfterLoss

/-- Refusal alone does not prejudice rights, including a qualifying constructive total loss claim. -/
def article2595RightsPreservedDespiteRefusal (properNotice insurerRefused : Bool) : Bool :=
  properNotice && insurerRefused

/-- With proper notice and refusal, payment of indemnity does not itself transfer the residual interest. -/
def article2595ResidualInterestAndIncidentsRemainWithInsured (properNotice insurerRefused : Bool) :
    Bool :=
  article2595RightsPreservedDespiteRefusal properNotice insurerRefused

end QuebecLaw.Obligations
