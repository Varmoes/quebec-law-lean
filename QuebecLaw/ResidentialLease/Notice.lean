namespace QuebecLaw.ResidentialLease

/-- The lease term as classified for Civil Code of Québec art. 1942. -/
inductive LeaseTerm where
  | fixedAtLeastTwelveMonths
  | fixedUnderTwelveMonths
  | indeterminate
  deriving Repr, DecidableEq

inductive NoticeAnchor where
  | leaseExpiry
  | proposedModification
  deriving Repr, DecidableEq

inductive NoticeUnit where
  | calendarMonths
  | days
  deriving Repr, DecidableEq

/-- Inclusive bounds, expressed as lead time before the applicable anchor. -/
structure NoticeWindow where
  anchor : NoticeAnchor
  unit : NoticeUnit
  minimum : Nat
  maximum : Nat
  deriving Repr, DecidableEq

structure LeaseFacts where
  roomLease : Option Bool
  term : Option LeaseTerm
  deriving Repr

inductive MissingFact where
  | whetherRoomLease
  | leaseTerm
  deriving Repr, DecidableEq

def article1942 := "CCQ-1991, art. 1942"

/-- Select the notice window for a lessor's proposed change at renewal. -/
def noticeWindow (facts : LeaseFacts) : Except MissingFact NoticeWindow :=
  match facts.roomLease, facts.term with
  | none, _ => .error .whetherRoomLease
  | some _, none => .error .leaseTerm
  | some true, some .indeterminate => .ok ⟨.proposedModification, .days, 10, 20⟩
  | some true, some _ => .ok ⟨.leaseExpiry, .days, 10, 20⟩
  | some false, some .fixedAtLeastTwelveMonths => .ok ⟨.leaseExpiry, .calendarMonths, 3, 6⟩
  | some false, some .fixedUnderTwelveMonths => .ok ⟨.leaseExpiry, .calendarMonths, 1, 2⟩
  | some false, some .indeterminate => .ok ⟨.proposedModification, .calendarMonths, 1, 2⟩

/-- Lead time already measured against the window's anchor and in its unit. -/
def NoticeWindow.includes (window : NoticeWindow) (leadTime : Int) : Prop :=
  (window.minimum : Int) ≤ leadTime ∧ leadTime ≤ (window.maximum : Int)

def NoticeWindow.contains (window : NoticeWindow) (leadTime : Int) : Bool :=
  decide ((window.minimum : Int) ≤ leadTime ∧ leadTime ≤ (window.maximum : Int))

theorem NoticeWindow.contains_eq_true_iff (window : NoticeWindow) (leadTime : Int) :
    window.contains leadTime = true ↔ window.includes leadTime := by
  simp [NoticeWindow.contains, NoticeWindow.includes]

end QuebecLaw.ResidentialLease
