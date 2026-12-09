namespace QuebecLaw.Obligations

inductive UndeclaredPartnershipTerminationEvent where
  | unanimousResiliation
  | termExpired
  | conditionFulfilled
  | objectAchievedOrImpossible
  | partnerDied
  | partnerBankrupt
  | partnerUnderTutorshipOrHomologatedProtectionMandate
  | judgmentOrderingSeizureOfShare
  | other
  deriving Repr, DecidableEq

inductive UndeclaredPartnershipDeathStipulation where
  | noContinuation
  | continueWithLegalRepresentatives
  | continueAmongSurvivors
  deriving Repr, DecidableEq

def article2258Terminates (event : UndeclaredPartnershipTerminationEvent)
    (deathStipulation : UndeclaredPartnershipDeathStipulation) : Bool :=
  match event with
  | .partnerDied => deathStipulation == .noContinuation
  | .other => false
  | _ => true

/-- The representatives' partition under the survivors-only clause uses property at death. -/
def article2259PartitionAsAtDeath (stipulation : UndeclaredPartnershipDeathStipulation) : Bool :=
  stipulation == .continueAmongSurvivors

def article2259MayClaimLaterBenefitsUnderSurvivorsClause
    (dealingNecessarilyFollowedPreDeathDealing : Bool) : Bool :=
  dealingNecessarilyFollowedPreDeathDealing

def article2260NoticeTerminates
    (noFixedTerm rightOfWithdrawal noticeToOtherPartners inGoodFaith inopportune : Bool) : Bool :=
  (noFixedTerm || rightOfWithdrawal) && noticeToOtherPartners && inGoodFaith && !inopportune

def article2261MayResiliateForCause (legitimateCauseEstablished : Bool) : Bool :=
  legitimateCauseEstablished

def article2262PowerSurvives (actNecessarilyFollowsDealingsAlreadyBegun : Bool) : Bool :=
  actNecessarilyFollowsDealingsAlreadyBegun

def article2262BindsAllDespiteTermination
    (actInPartnershipActivities partnerUnaware partnerInGoodFaith : Bool) : Bool :=
  actInPartnershipActivities && partnerUnaware && partnerInGoodFaith

def article2263ThirdPersonRightsUnaffected (goodFaith subsequentContractWithPartnerOrMandataryOfAll :
    Bool) : Bool :=
  goodFaith && subsequentContractWithPartnerOrMandataryOfAll

def article2264MayApplyForLiquidator (interestedPerson liquidationModeAgreed liquidatorAgreed :
    Bool) : Bool :=
  interestedPerson && (!liquidationModeAgreed || !liquidatorAgreed)

inductive UndeclaredPartnershipShareValuationBy where
  | agreement
  | liquidator
  | court
  deriving Repr, DecidableEq

def article2265ShareValuationBy (valueAgreed liquidatorInOffice : Bool) :
    UndeclaredPartnershipShareValuationBy :=
  if valueAgreed then .agreement else if liquidatorInOffice then .liquidator else .court

def article2265MayDeferValuation (actor : UndeclaredPartnershipShareValuationBy)
    (itemBeingAssessedIsContingentAssetOrLiability : Bool) : Bool :=
  actor != .agreement && itemBeingAssessedIsContingentAssetOrLiability

inductive UndeclaredPartnershipLiquidationStage where
  | payDebts
  | reimburseContributions
  | partitionAssets
  deriving Repr, DecidableEq

def article2266Order : List UndeclaredPartnershipLiquidationStage :=
  [.payDebts, .reimburseContributions, .partitionAssets]

end QuebecLaw.Obligations
