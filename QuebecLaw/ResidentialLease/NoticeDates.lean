import Std.Time
import QuebecLaw.ResidentialLease.Notice

namespace QuebecLaw.ResidentialLease

open Std.Time

structure NoticeDates where
  earliest : PlainDate
  latest : PlainDate
  deriving Repr, DecidableEq

/--
Calculate inclusive dates relative to the supplied anchor. For calendar months,
preserve the day number when available and clip to the last day otherwise.
This arithmetic convention is an explicit assumption of the pilot.
-/
def NoticeWindow.datesWithMonthClipping (window : NoticeWindow)
    (anchorDate : PlainDate) : NoticeDates :=
  match window.unit with
  | .days =>
    ⟨anchorDate.subDays (Day.Offset.ofInt window.maximum),
     anchorDate.subDays (Day.Offset.ofInt window.minimum)⟩
  | .calendarMonths =>
    ⟨anchorDate.subMonthsClip (Month.Offset.ofInt window.maximum),
     anchorDate.subMonthsClip (Month.Offset.ofInt window.minimum)⟩

structure NoticeAnchorDates where
  leaseExpiry : Option PlainDate
  proposedModification : Option PlainDate

inductive NoticeDateError where
  | missingLeaseFact (fact : MissingFact)
  | missingAnchorDate (anchor : NoticeAnchor)
  deriving Repr, DecidableEq

/-- Select the applicable anchor and calculate provisional date bounds. -/
def noticeDatesWithMonthClipping (facts : LeaseFacts) (dates : NoticeAnchorDates) :
    Except NoticeDateError NoticeDates := do
  let window ← (noticeWindow facts).mapError NoticeDateError.missingLeaseFact
  let anchorDate := match window.anchor with
    | .leaseExpiry => dates.leaseExpiry
    | .proposedModification => dates.proposedModification
  match anchorDate with
  | some date => pure (window.datesWithMonthClipping date)
  | none => throw (.missingAnchorDate window.anchor)

def NoticeDates.includes (window : NoticeDates) (noticeDate : PlainDate) : Prop :=
  window.earliest.toDaysSinceUNIXEpoch.val ≤ noticeDate.toDaysSinceUNIXEpoch.val ∧
    noticeDate.toDaysSinceUNIXEpoch.val ≤ window.latest.toDaysSinceUNIXEpoch.val

def NoticeDates.contains (window : NoticeDates) (noticeDate : PlainDate) : Bool :=
  decide (window.earliest.toDaysSinceUNIXEpoch.val ≤ noticeDate.toDaysSinceUNIXEpoch.val ∧
    noticeDate.toDaysSinceUNIXEpoch.val ≤ window.latest.toDaysSinceUNIXEpoch.val)

theorem NoticeDates.contains_eq_true_iff (window : NoticeDates) (noticeDate : PlainDate) :
    window.contains noticeDate = true ↔ window.includes noticeDate := by
  simp [NoticeDates.contains, NoticeDates.includes]

end QuebecLaw.ResidentialLease
