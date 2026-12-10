namespace QuebecLaw.Expropriation.Provisions189To249

/-- E-25, s. 242. -/
def priorGovernmentExpropriationDecisionNeedsNoNewSectionFourAuthorization
    (governmentAlreadyDecidedOrAuthorizedUnderE24Section36 : Prop) : Prop :=
  governmentAlreadyDecidedOrAuthorizedUnderE24Section36

/-- E-25, s. 243. -/
def expropriationCommencedAndInProgressAtCutoff
    (validE24Section40NoticeService : Prop) (serviceDateYYYYMMDD : Nat) (inProgressOnDecember28 : Prop) : Prop :=
  validE24Section40NoticeService ∧ serviceDateYYYYMMDD ≤ 20231228 ∧ inProgressOnDecember28

/-- E-25, s. 243 also preserves the law applicable on 28 December 2023 to
other pending proceedings governed by provisions of E-24. -/
def otherPendingProceedingContinuesUnderCutoffLaw
    (e24ProvisionsApplied inProgressOnDecember28 : Prop) : Prop :=
  e24ProvisionsApplied ∧ inProgressOnDecember28

/-- E-25, s. 244. -/
def ownershipTransferWithinSections140And141TemporalScope
    (ownershipTransferredToExpropriatingPartyDateYYYYMMDD : Nat) : Prop :=
  20231228 < ownershipTransferredToExpropriatingPartyDateYYYYMMDD

/-- E-25, s. 245. -/
def formerLawGovernsPrecommencementReserveMatter
    (validE24Section79NoticeService : Prop) (reserveServiceDateYYYYMMDD : Nat) (concernsReserveItself : Prop) : Prop :=
  validE24Section79NoticeService ∧ reserveServiceDateYYYYMMDD < 20231229 ∧ concernsReserveItself

/-- E-25, s. 246. -/
def blueLineExceptionToTunnelDepthRequirement
    (constructionOnSaintMichelToAnjouBlueLineExtension applyingSections166To170 : Prop) : Prop :=
  constructionOnSaintMichelToAnjouBlueLineExtension ∧ applyingSections166To170

/-- E-25, s. 247. -/
def transitionalRegulationTimingGate
    (madeOnYYYYMMDD publishedOnYYYYMMDD entersIntoForceOnYYYYMMDD : Nat) (laterCommencement statedRetroactiveEffect : Option Nat) : Prop :=
  madeOnYYYYMMDD < 20251129 ∧
    entersIntoForceOnYYYYMMDD = laterCommencement.getD publishedOnYYYYMMDD ∧ (∀ later, laterCommencement = some later → publishedOnYYYYMMDD < later) ∧ (∀ effect, statedRetroactiveEffect = some effect → 20231229 ≤ effect)

/-- E-25, s. 248. -/
def actAdministrationAssignedToTransportMinister (ministerOfTransport : Prop) : Prop :=
  ministerOfTransport

end QuebecLaw.Expropriation.Provisions189To249
