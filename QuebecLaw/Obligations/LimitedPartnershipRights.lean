namespace QuebecLaw.Obligations

/-- During the life of the partnership, for withdrawal of contributed property. -/
def article2241WithdrawalPermitted
    (majorityOfOtherPartnersConsented remainingPropertyDischargesDebts : Bool) : Bool :=
  majorityOfOtherPartnersConsented && remainingPropertyDischargesDebts

/-- The ordinary entitlement to a profit share is subject to the consumable-capital rule. -/
def article2242MayReceiveProfitShare
    (capitalIncludesPropertyConsumedInUse remainingPropertyDischargesDebts : Bool) : Bool :=
  !capitalIncludesPropertyConsumedInUse || remainingPropertyDischargesDebts

/-- The returned principal carries interest. The partner's share of the deficit is a
classified amount rather than a calculation from the total deficit. -/
def article2242DeficitRemittanceWithInterest
    (profitsReceived paymentReducedCommonStock : Bool) (partnerShareOfDeficit : Nat) :
    Option Nat :=
  if profitsReceived && paymentReducedCommonStock then some partnerShareOfDeficit else none

/-- The transfer of the share is allowed. This rule concerns liability to third persons
for obligations resulting from the transferor's participation before the transfer. -/
def article2243TransferorRemainsLiable
    (obligationResultedFromParticipationWhileSpecialPartner : Bool) : Bool :=
  obligationResultedFromParticipationWhileSpecialPartner

inductive Article2244SpecialPartnerConduct where
  | advisoryOpinion
  | negotiatesBusinessForPartnership
  | actsAsMandataryOrAgent
  | allowsNameInPartnershipAct
  deriving Repr, DecidableEq

inductive Article2244LiabilityScope where
  | noGeneralPartnerLiabilityUnderThisArticle
  | resultingObligations
  | potentiallyAllObligations
  deriving Repr, DecidableEq

/-- The breadth of the liability turns on the assessed importance or number of acts. -/
def Article2244SpecialPartnerConduct.liabilityScope (conduct : Article2244SpecialPartnerConduct)
    (importanceOrNumberMayJustifyExtension : Bool) : Article2244LiabilityScope :=
  match conduct with
  | .advisoryOpinion => .noGeneralPartnerLiabilityUnderThisArticle
  | .negotiatesBusinessForPartnership | .actsAsMandataryOrAgent | .allowsNameInPartnershipAct =>
    if importanceOrNumberMayJustifyExtension then .potentiallyAllObligations
    else .resultingObligations

def article2245SimpleAdministrationPermitted
    (generalPartnersCanNoLongerAct actOfSimpleAdministrationRequired : Bool) : Bool :=
  generalPartnersCanNoLongerAct && actOfSimpleAdministrationRequired

/-- The lapse of the 120-day replacement window is classified under the
applicable rules of computation. -/
def article2245PartnershipDissolved
    (generalPartnersCanNoLongerAct replacementWindowExpired replacementWithin120Days : Bool) :
    Bool :=
  generalPartnersCanNoLongerAct && replacementWindowExpired && !replacementWithin120Days

/-- For partnership debts owed to third persons. -/
def article2246GeneralPartnersSolidarilyLiable (partnershipPropertyInsufficient : Bool) : Bool :=
  partnershipPropertyInsufficient

/-- The general special-partner rule under this article applies despite a share transfer.
Any broader liability under a different provision is assessed separately. -/
def article2246SpecialPartnerContributionLimit
    (partnershipPropertyInsufficient : Bool) (agreedContribution : Nat) : Option Nat :=
  if partnershipPropertyInsufficient then some agreedContribution else none

def article2246ExcessDebtStipulationWithoutEffect
    (bindsSpecialPartnerToGuaranteeOrAssumeBeyondAgreedContribution : Bool) : Bool :=
  bindsSpecialPartnerToGuaranteeOrAssumeBeyondAgreedContribution

def article2247LiableLikeGeneralPartner (specialPartnerNamedInFirmName specialStatusClear : Bool) :
    Bool :=
  specialPartnerNamedInFirmName && !specialStatusClear

/-- This bar concerns a creditor claim in the capacity of special partner. -/
def article2248CreditorClaimBarred
    (partnershipPropertyInsufficient otherCreditorsSatisfied : Bool) : Bool :=
  partnershipPropertyInsufficient && !otherCreditorsSatisfied

/-- Defaults to general partnership rules, subject to necessary adaptation,
where limited-partnership rules do not already address the matter. -/
def article2249AdaptedGeneralPartnershipRulesApply (specialRuleGovernsMatter : Bool) : Bool :=
  !specialRuleGovernsMatter

end QuebecLaw.Obligations
