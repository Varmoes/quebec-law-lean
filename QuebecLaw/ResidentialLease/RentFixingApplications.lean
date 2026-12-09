namespace QuebecLaw.ResidentialLease

inductive Article1948ContestEffect where
  | timelyContestFiled
  | filingWindowOpen
  | deemedAgreementToTermination
  deriving Repr, DecidableEq

/--
Effect for an heir or the liquidator after receiving a qualifying non-renewal
notice. The caller assesses the one-month period after receipt.
-/
def article1948ContestEffect (timelyContestFiled filingWindowExpired : Bool) :
    Article1948ContestEffect :=
  if timelyContestFiled then .timelyContestFiled
  else if filingWindowExpired then .deemedAgreementToTermination
  else .filingWindowOpen

theorem article1948_deemedAgreement_iff (filed expired : Bool) :
    article1948ContestEffect filed expired = .deemedAgreementToTermination ↔
      filed = false ∧ expired = true := by
  cases filed <;> cases expired <;> decide

/--
If the contest is granted after the modification notice period expires, the
lease renews and the lessor has one month from final judgment to seek new rent.
-/
def article1948LateGrantRenewal (contestGranted decisionAfterModificationNoticeWindow : Bool) :
    Bool :=
  contestGranted && decisionAfterModificationNoticeWindow

theorem article1948_lateGrantRenewal_iff (granted afterWindow : Bool) :
    article1948LateGrantRenewal granted afterWindow = true ↔
      granted = true ∧ afterWindow = true := by
  simp [article1948LateGrantRenewal]

/-- Either party may challenge a proposed or agreed adjustment under art. 1949. -/
def article1949MayContestAdjustment (leaseProvidesForAdjustment
    challengesAdjustmentAsExcessiveOrInadequate : Bool) : Bool :=
  leaseProvidesForAdjustment && challengesAdjustmentAsExcessiveOrInadequate

theorem article1949_mayContestAdjustment_iff (provides challenges : Bool) :
    article1949MayContestAdjustment provides challenges = true ↔
      provides = true ∧ challenges = true := by
  simp [article1949MayContestAdjustment]

/--
Eligibility under art. 1950 for a new lessee or sublessee, assuming the
applicable comparison rent has been established. Amounts use the same period.
-/
def article1950MayApply (proposedRentInCents lowestPriorRentInCents : Nat)
    (rentAlreadyFixedByCourt : Bool) : Bool :=
  decide (lowestPriorRentInCents < proposedRentInCents) && !rentAlreadyFixedByCourt

theorem article1950_mayApply_iff (proposed lowest : Nat) (alreadyFixed : Bool) :
    article1950MayApply proposed lowest alreadyFixed = true ↔
      lowest < proposed ∧ alreadyFixed = false := by
  simp [article1950MayApply]

inductive PriorRentNoticeStatus where
  | accurateNoticeAtConclusion
  | noNoticeAtConclusion
  | noticeWithMisrepresentation
  deriving Repr, DecidableEq

inductive PriorRentApplicationPeriod where
  | tenDaysAfterConclusion
  | twoMonthsAfterBeginning
  | twoMonthsAfterAwarenessOfMisrepresentation
  deriving Repr, DecidableEq

/-- Relative filing period under art. 1950 for the classified notice status. -/
def article1950ApplicationPeriod (notice : PriorRentNoticeStatus) :
    PriorRentApplicationPeriod :=
  match notice with
  | .accurateNoticeAtConclusion => .tenDaysAfterConclusion
  | .noNoticeAtConclusion => .twoMonthsAfterBeginning
  | .noticeWithMisrepresentation => .twoMonthsAfterAwarenessOfMisrepresentation

end QuebecLaw.ResidentialLease
