import Std.Time

namespace QuebecLaw.ResidentialLease

open Std.Time

/-- The ordinary right to maintain occupancy under art. 1940. -/
def article1940SublesseeMayMaintainOccupancy : Bool := false

/-- A principal lease's termination caps the sublease term under art. 1940. -/
def article1940SubleaseEnd (scheduledSubleaseEnd principalLeaseEnd : PlainDate) :
    PlainDate :=
  if scheduledSubleaseEnd.toDaysSinceUNIXEpoch.val ≤
      principalLeaseEnd.toDaysSinceUNIXEpoch.val then scheduledSubleaseEnd
  else principalLeaseEnd

theorem article1940_subleaseEnd_le_principalLeaseEnd (subleaseEnd principalEnd : PlainDate) :
    (article1940SubleaseEnd subleaseEnd principalEnd).toDaysSinceUNIXEpoch.val ≤
      principalEnd.toDaysSinceUNIXEpoch.val := by
  unfold article1940SubleaseEnd
  split <;> simp_all

inductive SubleaseVacateNoticeSender where
  | sublessor
  | principalLessor
  deriving Repr, DecidableEq

/--
Whether the obligation to vacate arises under art. 1940 where a qualifying
notice has been received. The caller supplies elapsed notice days and assesses
whether the sublessor failed to give notice.
-/
def article1940MustVacate (subleaseHasEnded : Bool) (noticeSender : SubleaseVacateNoticeSender)
    (sublessorFailedToGiveNotice : Bool) (elapsedNoticeDays : Nat) : Bool :=
  let senderAuthorized := match noticeSender with
    | .sublessor => true
    | .principalLessor => sublessorFailedToGiveNotice
  subleaseHasEnded && senderAuthorized && decide (10 ≤ elapsedNoticeDays)

theorem article1940_not_required_to_vacate_before_ten_days (ended : Bool)
    (sender : SubleaseVacateNoticeSender) (sublessorFailed : Bool) (elapsedDays : Nat)
    (tooEarly : elapsedDays < 10) :
    article1940MustVacate ended sender sublessorFailed elapsedDays = false := by
  simp [article1940MustVacate, Nat.not_le_of_lt tooEarly]

end QuebecLaw.ResidentialLease
