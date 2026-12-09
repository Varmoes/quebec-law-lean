namespace QuebecLaw.LabourStandards

inductive BereavementRelationship where
  | spouse
  | childOrSpousesChild
  | sibling
  | parent
  | sonOrDaughterInLaw
  | grandparentOrGrandchild
  | spousesSiblingOrParent
  | other

structure StatutoryLeaveDays where
  remunerated : Nat
  unpaid : Nat
  deriving DecidableEq

/-- Sections 80 and 80.1. The qualifying occasion is the death or funeral. -/
def bereavementLeaveDays (relationship : BereavementRelationship) (deathOrFuneral : Bool) :
    Option StatutoryLeaveDays :=
  if !deathOrFuneral then none else match relationship with
  | .spouse | .childOrSpousesChild | .sibling | .parent => some ⟨2, 3⟩
  | .sonOrDaughterInLaw | .grandparentOrGrandchild | .spousesSiblingOrParent => some ⟨0, 1⟩
  | .other => none

/-- Section 80.2. Applies to both classes of bereavement leave. -/
def bereavementLeaveNoticeMeetsSection80_2 (notifiedEmployerAsSoonAsPossible : Bool) : Bool :=
  notifiedEmployerAsSoonAsPossible

inductive MarriageOrCivilUnionRelationship where
  | employee
  | childOrSpousesChild
  | sibling
  | parent
  | other

/-- Section 81. The same notice period applies to paid and unpaid leave. -/
def marriageOrCivilUnionLeaveDays
    (relationship : MarriageOrCivilUnionRelationship)
    (onDayOfWeddingOrCivilUnion : Bool) (daysAdvanceNotice : Nat) : Option StatutoryLeaveDays :=
  if !onDayOfWeddingOrCivilUnion || daysAdvanceNotice < 7 then none else
    match relationship with
    | .employee => some ⟨1, 0⟩
    | .childOrSpousesChild | .sibling | .parent => some ⟨0, 1⟩
    | .other => none

inductive ShortBirthOrAdoptionLeaveEvent where
  | birthOrAdoption (childArrivalAtParentsResidence : Int)
  | surrogacyBirth (birthDate : Int)
  | surrogacyEntrustment (entrustmentDate : Int)
  | pregnancyTermination (pregnancyWeek : Nat) (terminationDate : Int)

/-- Section 81.1. The starting occasion and the event anchoring the 15-day
    cap can differ, notably where a child arrives home after birth. -/
def ShortBirthOrAdoptionLeaveEvent.lastPermittedDay :
    ShortBirthOrAdoptionLeaveEvent → Option Int
  | .birthOrAdoption arrival => some (arrival + 15)
  | .surrogacyBirth birth => some (birth + 15)
  | .surrogacyEntrustment entrustment => some (entrustment + 15)
  | .pregnancyTermination week termination =>
    if week < 20 then none else some (termination + 15)

def shortBirthOrAdoptionLeaveWithinWindow
    (event : ShortBirthOrAdoptionLeaveEvent) (leaveDay : Int)
    (leaveDayIsOnQualifyingOccasion : Bool) : Bool :=
  leaveDayIsOnQualifyingOccasion && match event.lastPermittedDay with
    | some lastDay => decide (leaveDay ≤ lastDay)
    | none => false

def shortBirthOrAdoptionLeaveRemuneration (daysAbsent : Nat) : Option StatutoryLeaveDays :=
  if 5 < daysAbsent then none else some ⟨min 2 daysAbsent, daysAbsent - 2⟩

def employeeMayDivideShortBirthOrAdoptionLeaveIntoDays (employeeRequested : Bool) : Bool :=
  employeeRequested

def shortBirthOrAdoptionLeaveNoticeMeetsRequirement (notifiedEmployerAsSoonAsPossible : Bool) :
    Bool :=
  notifiedEmployerAsSoonAsPossible

inductive ExtendedNonBirthingOrAdoptionLeaveEvent where
  | nonBirthingParentOnBirth (birthWeek : Int)
  | nonBirthingParentInSurrogacy (entrustmentWeek : Int) (outsideQuebecTravelWeek : Option Int)
  | adoption (entrustmentWeek : Int) (outsideQuebecTravelWeek : Option Int)

/-- Section 81.2. A travel week qualifies only when the employee leaves work
    to travel outside Québec to be entrusted with the child. -/
def ExtendedNonBirthingOrAdoptionLeaveEvent.earliestStartWeek :
    ExtendedNonBirthingOrAdoptionLeaveEvent → Int
  | .nonBirthingParentOnBirth birth => birth
  | .nonBirthingParentInSurrogacy entrustment travel | .adoption entrustment travel =>
    min entrustment (travel.getD entrustment)

def ExtendedNonBirthingOrAdoptionLeaveEvent.latestEndWeek :
    ExtendedNonBirthingOrAdoptionLeaveEvent → Int
  | .nonBirthingParentOnBirth birth => birth + 78
  | .nonBirthingParentInSurrogacy entrustment _ | .adoption entrustment _ => entrustment + 78

/-- Start and end week indices and consecutive duration must describe the same leave.
    Duration is supplied separately because partial dates within a week are not represented. -/
def unpaidExtendedNonBirthingOrAdoptionLeaveMeetsSection81_2
    (event : ExtendedNonBirthingOrAdoptionLeaveEvent)
    (startWeek endWeek : Int) (consecutiveWeeks : Nat) : Bool :=
  decide (event.earliestStartWeek ≤ startWeek ∧ startWeek ≤ endWeek ∧
    endWeek ≤ event.latestEndWeek ∧ 0 < consecutiveWeeks ∧ consecutiveWeeks ≤ 5)

/-- Section 81.2.1. The early event shortens notice, without dispensing with
    written notice and the expected start and return dates. -/
def extendedLeaveNoticeMeetsSection81_2_1
    (written givesExpectedStartAndReturnDates birthOrEntrustmentEarlierThanExpected : Bool)
    (daysAdvanceNotice : Nat) : Bool :=
  written && givesExpectedStartAndReturnDates &&
    (decide (21 ≤ daysAdvanceNotice) || birthOrEntrustmentEarlierThanExpected)

/-- Section 81.3. The examination must relate to the employee's pregnancy. -/
def pregnancyExaminationQualifiesForUnpaidLeave
    (relatedToEmployeesPregnancy medicalExamination examinationByAuthorizedHealthProfessional :
      Bool) : Bool :=
  relatedToEmployeesPregnancy && (medicalExamination || examinationByAuthorizedHealthProfessional)

def pregnancyExaminationNoticeMeetsRequirement
    (timeOfAbsenceCommunicatedToEmployerAsSoonAsPossible : Bool) : Bool :=
  timeOfAbsenceCommunicatedToEmployerAsSoonAsPossible

end QuebecLaw.LabourStandards
