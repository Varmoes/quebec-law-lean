namespace QuebecLaw.Family

/-- The court still decides whether to declare nullity in light of the circumstances.
The time input is measured from solemnization. -/
def article380ApplicationMayProceed
    (applicantInterested defectInSolemnizationOrFormation publicOrderConcern
      consentNotFreeOrEnlightened threeYearsElapsed : Bool) : Bool :=
  applicantInterested && defectInSolemnizationOrFormation &&
    (!threeYearsElapsed || publicOrderConcern || consentNotFreeOrEnlightened)

inductive ChildMarriageNullityProtection where
  | statutoryOrMarriageContractAdvantages
  | parentalRightsAndDuties
  deriving Repr, DecidableEq

def article381ProtectionsPreserved : List ChildMarriageNullityProtection :=
  [.statutoryOrMarriageContractAdvantages, .parentalRightsAndDuties]

inductive AnnulledMarriagePatrimonialEffects where
  | presumeAndLiquidatePatrimonialRights
  | bothTakeBackTheirProperty
  | soleGoodFaithSpouseMayRetakePropertyOrSeekLiquidation
  deriving Repr, DecidableEq

/-- Good faith for each spouse is assessed under article 387.
The agreement input refers to both spouses agreeing to take back their property. -/
def articles382To384PatrimonialEffects
    (firstSpouseGoodFaith secondSpouseGoodFaith bothAgreeToRetakeProperty : Bool) :
    AnnulledMarriagePatrimonialEffects :=
  match firstSpouseGoodFaith, secondSpouseGoodFaith with
  | true, true =>
      if bothAgreeToRetakeProperty then .bothTakeBackTheirProperty
      else .presumeAndLiquidatePatrimonialRights
  | false, false => .bothTakeBackTheirProperty
  | _, _ => .soleGoodFaithSpouseMayRetakePropertyOrSeekLiquidation

inductive MarriageGiftTransfer where
  | interVivos
  | mortisCausaFromOneSpouseToOther
  | otherMortisCausa
  deriving Repr, DecidableEq

/-- Applies to a gift made in consideration of an annulled marriage. -/
def article386GiftNull (transfer : MarriageGiftTransfer) (recipientGoodFaith : Bool) : Bool :=
  match transfer with
  | .interVivos => !recipientGoodFaith
  | .mortisCausaFromOneSpouseToOther => true
  | .otherMortisCausa => false

inductive MarriageGiftCourtOrder where
  | noModification
  | declareLapsed
  | reduceGift
  | deferInterVivosPayment
  deriving Repr, DecidableEq

inductive AnnulledMarriageGiftEffect where
  | nullUnderArticle386
  | qualifyingGoodFaithGiftRetained
  | qualifyingGiftLapsed
  | qualifyingGiftReduced
  | qualifyingGiftPaymentDeferred
  | notDeterminedUnderTheseRules
  deriving Repr, DecidableEq

/-- The modification input represents the court's order when declaring nullity. -/
def articles385And386GiftEffect (transfer : MarriageGiftTransfer)
    (recipientGoodFaith : Bool) (modification : MarriageGiftCourtOrder) :
    AnnulledMarriageGiftEffect :=
  if article386GiftNull transfer recipientGoodFaith then .nullUnderArticle386
  else if !recipientGoodFaith then .notDeterminedUnderTheseRules
  else
    match modification with
    | .noModification => .qualifyingGoodFaithGiftRetained
    | .declareLapsed => .qualifyingGiftLapsed
    | .reduceGift => .qualifyingGiftReduced
    | .deferInterVivosPayment =>
        if transfer == .interVivos then .qualifyingGiftPaymentDeferred
        else .notDeterminedUnderTheseRules

def article387PresumedGoodFaith (courtDeclaredBadFaithWhenDeclaringNullity : Bool) : Bool :=
  !courtDeclaredBadFaithWhenDeclaringNullity

inductive NullityCourtMeasure where
  | provisionalMeasures
  | childCustodyMaintenanceAndEducation
  | goodFaithSpousalSupportOrCompensatoryAllowance
  deriving Repr, DecidableEq

def article388CourtDetermines (measure : NullityCourtMeasure) (claimantSpouseGoodFaith : Bool) :
    Bool :=
  match measure with
  | .provisionalMeasures | .childCustodyMaintenanceAndEducation => true
  | .goodFaithSpousalSupportOrCompensatoryAllowance => claimantSpouseGoodFaith

inductive NullitySupportOrder where
  | none
  | supportAwarded
  | claimReserved (circumstancesPreventEquitableDecision periodAtMostTwoYears periodExpired : Bool)
  deriving Repr, DecidableEq

inductive NullitySupportStatus where
  | extinguished
  | supportAwardInEffect
  | rightToClaimReserved
  | qualifyingOrderNotEstablished
  deriving Repr, DecidableEq

/-- Assumes nullity has been declared and the order, if any, was issued at that time. -/
def article389SupportStatus (supportRequested : Bool) (order : NullitySupportOrder) :
    NullitySupportStatus :=
  if !supportRequested then .extinguished
  else
    match order with
    | .none => .extinguished
    | .supportAwarded => .supportAwardInEffect
    | .claimReserved true true periodExpired =>
        if periodExpired then .extinguished else .rightToClaimReserved
    | .claimReserved _ _ _ => .qualifyingOrderNotEstablished

def article390CourtMayDeclareSupportExtinguished
    (afterMarriageAnnulled supportPreviouslyAwardedOrRightReserved : Bool) : Bool :=
  afterMarriageAnnulled && supportPreviouslyAwardedOrRightReserved

end QuebecLaw.Family
