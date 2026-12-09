namespace QuebecLaw.ResidentialLease

/-- After giving non-renewal or resiliation notice, the lessee must allow visits and signage. -/
def article1930LesseeComplies (gaveQualifyingNotice allowsVisits allowsSigns : Bool) :
    Bool :=
  !gaveQualifyingNotice || (allowsVisits && allowsSigns)

inductive Article1931AccessPurpose where
  | ascertainCondition
  | performWork
  | prospectiveAcquirerVisit
  | other
  deriving Repr, DecidableEq

/-- Advance notice is measured in elapsed minutes. An emergency removes this requirement. -/
def article1931NoticeComplies (purpose : Article1931AccessPurpose)
    (emergency : Bool) (advanceNoticeMinutes : Nat) : Bool :=
  match purpose with
  | .other => true
  | .ascertainCondition | .performWork | .prospectiveAcquirerVisit =>
    emergency || decide (24 * 60 ≤ advanceNoticeMinutes)

/-- Minutes after midnight in the local day on which access is requested. -/
abbrev LocalMinuteOfDay := Fin 1440

/--
Refusal grounds for a visit covered by art. 1932. The time rule also applies
to inspection; an absent lessor is an independent ground for refusing a visit.
-/
def article1932MayRefuseVisit (time : LocalMinuteOfDay) (emergency lessorCanBePresent : Bool) :
    Bool :=
  !lessorCanBePresent || (!emergency && decide (time.val < 9 * 60 ∨ 21 * 60 < time.val))

theorem article1932_mayRefuseVisit_iff (time : LocalMinuteOfDay) (emergency present : Bool) :
    article1932MayRefuseVisit time emergency present = true ↔
      present = false ∨ (emergency = false ∧ (time.val < 9 * 60 ∨ 21 * 60 < time.val)) := by
  simp [article1932MayRefuseVisit]

/-- Refusal on time-of-day grounds under art. 1933; other notice rules are separate. -/
def article1933MayRefuseWorkAccess (time : LocalMinuteOfDay) (workUrgent : Bool) : Bool :=
  !workUrgent && decide (time.val < 7 * 60 ∨ 19 * 60 < time.val)

/-- Installing or changing a lock or other device restricting access requires both consents. -/
def article1934MayInstallOrChangeAccessDevice (lessorConsents lesseeConsents : Bool) : Bool :=
  lessorConsents && lesseeConsents

/-- The court may order access where one party did not comply with the consent requirement. -/
def article1934CourtMayOrderAccess (partyFailedToComply : Bool) : Bool :=
  partyFailedToComply

inductive ElectionLevel where
  | provincial
  | federal
  | municipal
  | school
  deriving Repr, DecidableEq

/-- A representative must already be authorized by a qualifying candidate or delegate. -/
inductive CampaignVisitor where
  | candidate (level : ElectionLevel)
  | officialDelegateAppointedByNationalCommittee
  | authorizedRepresentative
  | other
  deriving Repr, DecidableEq

inductive CampaignAccessPurpose where
  | electionCampaigning
  | referendumUnderAnAct
  | other
  deriving Repr, DecidableEq

/-- Checks whether art. 1935 bars the lessor from prohibiting the requested access. -/
def article1935ProhibitionBarred (visitor : CampaignVisitor) (purpose : CampaignAccessPurpose) :
    Bool :=
  match visitor, purpose with
  | .other, _ | _, .other => false
  | _, _ => true

end QuebecLaw.ResidentialLease
