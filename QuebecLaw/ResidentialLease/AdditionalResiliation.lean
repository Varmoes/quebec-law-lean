namespace QuebecLaw.ResidentialLease

inductive Article1975Effect where
  | resiliatedByOperationOfLaw
  | mayResiliateWithoutFurtherGround
  | noGroundEstablished
  deriving Repr, DecidableEq

structure Article1975Facts where
  abandonedDwelling : Bool
  abandonedWithoutReason : Bool
  tookMovableEffects : Bool
  dwellingUnfitForHabitation : Bool
  notifiedLessor : Bool
  deriving Repr

/-- The first ground operates by law. The unfit-dwelling ground permits resiliation. -/
def Article1975Facts.effect (facts : Article1975Facts) : Article1975Effect :=
  if facts.abandonedDwelling && facts.abandonedWithoutReason && facts.tookMovableEffects then
    .resiliatedByOperationOfLaw
  else if facts.abandonedDwelling && facts.dwellingUnfitForHabitation && !facts.notifiedLessor then
    .mayResiliateWithoutFurtherGround
  else
    .noGroundEstablished

inductive Article1976NoticeRule where
  | oneMonthPriorNotice
  | contraryContractTerm
  | statutoryGroundNotEstablished
  deriving Repr, DecidableEq

structure Article1976Facts where
  leaseAccessoryToEmploymentContract : Bool
  relevantEmploymentRelationshipEnded : Bool
  contractProvidesContraryNoticeTerm : Bool
  deriving Repr

/--
For the employer, assess whether the employee ceased to be in the employer's service.
For the employee, assess whether the employment contract terminated. The notice,
when required, is to the other party.
-/
def Article1976Facts.noticeRule (facts : Article1976Facts) : Article1976NoticeRule :=
  if facts.leaseAccessoryToEmploymentContract && facts.relevantEmploymentRelationshipEnded then
    if facts.contractProvidesContraryNoticeTerm then .contraryContractTerm
    else .oneMonthPriorNotice
  else
    .statutoryGroundNotEstablished

/-- A late refusal of a resiliation application renews the lease by operation of law. -/
def article1977RenewsLease (courtRefusedResiliation
    decisionAfterApplicableRenewalOrModificationPeriod : Bool) : Bool :=
  courtRefusedResiliation && decisionAfterApplicableRenewalOrModificationPeriod

/-- When the lease renews under art. 1977, the lessor may apply within this period. -/
def article1977RentApplicationMonthsFromFinalDecision (courtRefusedResiliation
    decisionAfterApplicableRenewalOrModificationPeriod : Bool) : Option Nat :=
  if article1977RenewsLease courtRefusedResiliation
      decisionAfterApplicableRenewalOrModificationPeriod then some 1
  else none

theorem article1977_renewsLease_iff (courtRefused late : Bool) :
    article1977RenewsLease courtRefused late = true ↔ courtRefused = true ∧ late = true := by
  simp [article1977RenewsLease]

end QuebecLaw.ResidentialLease
