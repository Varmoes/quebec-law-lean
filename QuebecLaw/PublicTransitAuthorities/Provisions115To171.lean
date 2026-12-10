namespace QuebecLaw.PublicTransitAuthorities.Provisions115To171

/-- S-30.01 s. 108.2. The director must act knowingly in either statutory branch. -/
def transitDirectorContractingMisconductGround
    (director knowinglyViolatesSection48 knowinglyAuthorizesOrEffectsNoncompliantAward : Prop) :
    Prop :=
  director ∧ (knowinglyViolatesSection48 ∨ knowinglyAuthorizesOrEffectsNoncompliantAward)

/-- S-30.01 s. 108.2. The authority's loss or damage is necessary for compensation. -/
def transitContractingPersonalLiabilityGround
    (coveredDirectorMisconduct authoritySustainedLossOrDamage : Prop) : Prop :=
  coveredDirectorMisconduct ∧ authoritySustainedLossOrDamage

/-- S-30.01 s. 108.2. The further liability is solidary. -/
def transitContractingSolidaryLiabilityGround
    (underlyingPersonalLiability transitAuthorityEmployee knowinglyPartyToIllegalAct : Prop) :
    Prop :=
  underlyingPersonalLiability ∧ (transitAuthorityEmployee ∨ knowinglyPartyToIllegalAct)

/-- S-30.01 s. 108.2. A covered director may be declared disqualified for two years. -/
def transitDirectorDisqualificationYears : Nat := 2

/-- S-30.01 s. 108.2. The two statutory recourses use distinct procedural routes. -/
def transitContractingRatepayerRecourse
    (ratepayer : Prop) (seeksCompensation : Bool)
    (ordinaryAction prescribedDisqualificationAction : Prop) : Prop :=
  ratepayer ∧ (if seeksCompensation then ordinaryAction else prescribedDisqualificationAction)

/-- S-30.01 s. 109. The threshold concerns property for which a grant was specifically awarded. -/
def transitGrantFundedPropertyAlienationComplies
    (valueDollars : Nat) (grantSpecificallyAwardedForProperty transportMinisterAuthorized : Prop) :
    Prop :=
  (25000 < valueDollars ∧ grantSpecificallyAwardedForProperty) → transportMinisterAuthorized

end QuebecLaw.PublicTransitAuthorities.Provisions115To171
