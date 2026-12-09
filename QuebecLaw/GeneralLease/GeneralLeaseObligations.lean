namespace QuebecLaw.GeneralLease

inductive Article1860Actor where
  | lessee
  | personPermittedToUseOrAccess
  | otherPerson
  deriving Repr, DecidableEq

def article1860Violation (actor : Article1860Actor) (disturbedNormalEnjoyment : Bool) : Bool :=
  match actor with
  | .lessee | .personPermittedToUseOrAccess => disturbedNormalEnjoyment
  | .otherPerson => false

/-- A violation supports a lessor's application to resiliate. Reparation also requires injury. -/
def article1860RequiresReparation (actor : Article1860Actor)
    (disturbedNormalEnjoyment injuryResulted : Bool) : Bool :=
  article1860Violation actor disturbedNormalEnjoyment && injuryResulted

/-- A qualifying disturbance from another lessee or their permitted user is assumed. -/
def article1861CanSeekReductionOrResiliation (notifiedCommonLessor disturbancePersists : Bool) :
    Bool :=
  notifiedCommonLessor && disturbancePersists

/-- Assumes a qualifying claim and resulting injury. The lessor bears the burden of proof. -/
def article1861DamagesNotDefeated (lessorProvedPrudenceAndDiligence : Bool) : Bool :=
  !lessorProvedPrudenceAndDiligence

def article1861LessorMaySeekIndemnity (lesseeAtFault lessorSufferedResultingInjury : Bool) :
    Bool :=
  lesseeAtFault && lessorSufferedResultingInjury

inductive Article1862Loss where
  | ordinary (lesseeProvedAbsenceOfAttributableFault : Bool)
  | fireInImmovable (lesseeOrPermittedEntrantFaultProved : Bool)
  deriving Repr, DecidableEq

/-- Assumes injury to the lessor resulting from loss; the fire exception reverses the burden. -/
def Article1862Loss.requiresReparation (loss : Article1862Loss) : Bool :=
  match loss with
  | .ordinary absenceProved => !absenceProved
  | .fireInImmovable faultProved => faultProved

/-- Assumes the nonperformance is attributable to the party opposing the claimant. -/
structure Article1863NonperformanceFacts where
  obligationNotPerformed : Bool
  obligationAdmitsSpecificPerformance : Bool
  claimantSufferedSeriousInjury : Bool
  immovableLease : Bool
  otherOccupantsSufferedSeriousInjury : Bool
  deriving Repr

def Article1863NonperformanceFacts.maySeekSpecificPerformance
    (facts : Article1863NonperformanceFacts) : Bool :=
  facts.obligationNotPerformed && facts.obligationAdmitsSpecificPerformance

def Article1863NonperformanceFacts.maySeekResiliation
    (facts : Article1863NonperformanceFacts) : Bool :=
  facts.obligationNotPerformed && (facts.claimantSufferedSeriousInjury ||
    (facts.immovableLease && facts.otherOccupantsSufferedSeriousInjury))

def Article1863NonperformanceFacts.lesseeMaySeekRentReduction
    (facts : Article1863NonperformanceFacts) : Bool :=
  facts.obligationNotPerformed

def article1863LessorEntitledToProspectiveRestoration (courtGrantedReduction
    lessorRemediedDefault : Bool) : Bool :=
  courtGrantedReduction && lessorRemediedDefault

inductive RepairParty where
  | lessor
  | lessee
  deriving Repr, DecidableEq

/-- Allocation of necessary repairs during the lease. -/
def article1864ResponsibleParty (minorMaintenance causedByAgeOrSuperiorForce : Bool) :
    RepairParty :=
  if minorMaintenance && !causedByAgeOrSuperiorForce then .lessee else .lessor

/-- Necessity means preservation or enjoyment of the leased property under art. 1865. -/
def article1865LesseeMustAllow (urgent necessary : Bool) : Bool :=
  urgent && necessary

def article1865LessorMayRequireTemporaryVacating (necessary urgent courtAuthorized : Bool) :
    Bool :=
  necessary && (urgent || courtAuthorized)

/-- A qualifying temporary vacating or dispossession supports the lessee's demand. -/
def article1865LesseeMayDemandIndemnity (temporarilyVacatedOrDispossessed : Bool) : Bool :=
  temporarilyVacatedOrDispossessed

/-- The triggered duty is to notify the lessor within a reasonable time. -/
def article1866NotificationDutyTriggered (awareOfSeriousDefectOrDeterioration : Bool) :
    Bool :=
  awareOfSeriousDefectOrDeterioration

def article1867LesseeMayApply (lessorRequiredToDoWork lessorFailedToDoWork : Bool) : Bool :=
  lessorRequiredToDoWork && lessorFailedToDoWork

/-- Expenses must be incurred on authorized work; the court fixes execution conditions. -/
def article1867PermittedWithholdingInCents (authorizedWorkExpenses courtFixedMaximum : Nat)
    (courtAuthorized : Bool) : Nat :=
  if courtAuthorized then min authorizedWorkExpenses courtFixedMaximum else 0

theorem article1867_withholdingWithinCourtMaximum (expenses maximum : Nat)
    (authorized : Bool) :
    article1867PermittedWithholdingInCents expenses maximum authorized ≤ maximum := by
  cases authorized <;> simp [article1867PermittedWithholdingInCents]
  exact Nat.min_le_right expenses maximum

inductive Article1868NoticeHistory where
  | attemptedToInformWithoutSuccess
  | informedAndLessorFailedToActInDueTime
  | other
  deriving Repr, DecidableEq

/-- The lessor may still intervene to pursue the qualifying work. -/
def article1868EmergencyWorkPermitted (urgent necessaryForPreservationOrEnjoyment : Bool)
    (history : Article1868NoticeHistory) : Bool :=
  let noticeRequirementMet := match history with
    | .attemptedToInformWithoutSuccess | .informedAndLessorFailedToActInDueTime => true
    | .other => false
  urgent && necessaryForPreservationOrEnjoyment && noticeRequirementMet

/-- The caller supplies assessed reasonable expenses for qualifying emergency work. -/
def article1868PermittedWithholdingInCents (reasonableExpenses : Nat)
    (withholdingNecessary : Bool) : Nat :=
  if withholdingNecessary then reasonableExpenses else 0

end QuebecLaw.GeneralLease
