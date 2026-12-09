namespace QuebecLaw.LabourCode

inductive LabourCodeWeekday where
  | sunday | monday | tuesday | wednesday | thursday | friday | saturday
  deriving Repr, DecidableEq

structure Section151_1CalendarDay where
  month : Nat
  dayOfMonth : Nat
  weekday : LabourCodeWeekday
  goodFriday : Bool := false
  easterMonday : Bool := false
  sovereignBirthdayDesignatedByGovernorGeneral : Bool := false
  holidayOrThanksgivingDesignatedByGovernment : Bool := false
  deriving Repr

def section151_1IsHoliday (date : Section151_1CalendarDay) : Bool :=
  let month := date.month
  let day := date.dayOfMonth
  date.weekday == .sunday || date.goodFriday || date.easterMonday ||
    date.sovereignBirthdayDesignatedByGovernorGeneral || date.holidayOrThanksgivingDesignatedByGovernment ||
    (month == 1 && (day == 1 || day == 2)) || (month == 6 && day == 24) ||
    (month == 7 && (day == 1 || (day == 2 && date.weekday == .monday))) ||
    (month == 9 && date.weekday == .monday && decide (1 ≤ day ∧ day ≤ 7)) ||
    (month == 10 && date.weekday == .monday && decide (8 ≤ day ∧ day ≤ 14)) ||
    (month == 12 && (day == 25 || day == 26))

def section151_2Deadline (fixedDay : Date) (fixedDayIsHoliday : Bool)
    (firstFollowingWorkingDay : Option Date) : Option Date :=
  if fixedDayIsHoliday then firstFollowingWorkingDay else some fixedDay

def section151_3PeriodDayIsHoliday (date : Section151_1CalendarDay) : Bool :=
  section151_1IsHoliday date || date.weekday == .saturday

def section151_4ExcludesHolidays (periodFixedByCodeToDoThing : Bool) (days : Nat) : Bool :=
  periodFixedByCodeToDoThing && decide (days ≤ 10)

private def findDeadlineOffset (excludeHolidays : Bool) :
    List Section151_1CalendarDay → Nat → Nat → Option Nat
  | [], _, _ => none
  | date :: dates, offset, remaining =>
      let holiday := section151_3PeriodDayIsHoliday date
      let count := if excludeHolidays && holiday then remaining else remaining - 1
      if count == 0 && !holiday then some offset
      else findDeadlineOffset excludeHolidays dates (offset + 1) count

/-- For a positive period, the supplied calendar begins on the day after the
trigger and is contiguous. The result is the number of calendar days after
the trigger. An insufficient calendar returns none. -/
def section151_3And4DeadlineOffset (days : Nat) (periodFixedByCodeToDoThing : Bool)
    (calendarAfterTrigger : List Section151_1CalendarDay) : Option Nat :=
  if days == 0 then none
  else findDeadlineOffset (section151_4ExcludesHolidays periodFixedByCodeToDoThing days)
    calendarAfterTrigger 1 days

inductive Section152EvidencePurpose where
  | showInvestigationOrProsecutionBasedOnInformerInformation
  | discoverInformerIdentity
  | other
  deriving Repr, DecidableEq

def section152EvidenceBarApplies (investigationOrProsecutionUnderCode : Bool)
    (purpose : Section152EvidencePurpose) : Bool :=
  investigationOrProsecutionUnderCode && purpose != .other

inductive Section152_1Administrator where
  | ministerOfLabour
  deriving Repr, DecidableEq

def section152_1CodeAdministrator : Section152_1Administrator :=
  .ministerOfLabour

/-- The exceptions run from 136a through 140c in the former chapter.
An absent suffix denotes the base section. -/
def repealScheduleSectionPreserved (sectionNumber : Nat) (suffix : Option Char) : Bool :=
  if sectionNumber == 136 then suffix.any (fun letter => decide ('a' ≤ letter))
  else if sectionNumber == 140 then suffix.all (fun letter => decide (letter ≤ 'c'))
  else decide (136 < sectionNumber ∧ sectionNumber < 140)

def repealScheduleRepealApplies (formerChapter141AsInForceOn31December1977
    revisedChapterC_27InForce : Bool) (sectionNumber : Nat) (suffix : Option Char) : Bool :=
  formerChapter141AsInForceOn31December1977 && revisedChapterC_27InForce &&
    !repealScheduleSectionPreserved sectionNumber suffix

end QuebecLaw.LabourCode
