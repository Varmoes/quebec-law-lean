namespace QuebecLaw.Persons

def article84_isAbsentee
    (quebecDomicileWhenAppearanceCeased ceasedAppearingInQuebec gaveNews knownWhetherAlive :
      Prop) : Prop :=
  quebecDomicileWhenAppearanceCeased ∧ ceasedAppearingInQuebec ∧ ¬ gaveNews ∧ ¬ knownWhetherAlive

/-- The input represents expiry of the calendar period, calculated outside the model. -/
def article85_presumedAlive (absentee sevenYearsExpired deathProved : Prop) : Prop :=
  absentee ∧ ¬ sevenYearsExpired ∧ ¬ deathProved

inductive PropertyAdministratorStatus where
  | noneDesignated | unknown | refuses | neglects | prevented | acting

def article86_tutorMayBeAppointed (absentee rightsToExercise propertyToAdminister : Prop)
    (administrator : PropertyAdministratorStatus) : Prop :=
  absentee ∧ (rightsToExercise ∨ propertyToAdminister) ∧
  match administrator with
  | .acting => False
  | .noneDesignated | .unknown | .refuses | .neglects | .prevented => True

def article87_mayApplyForAbsenteeTutorship (interested publicCurator creditorOfAbsentee : Prop) :
    Prop :=
  interested ∨ publicCurator ∨ creditorOfAbsentee

def article87_tutorshipConferredInRequiredManner
    (conferredByCourt advisedByTutorshipCouncil : Prop) : Prop :=
  conferredByCourt ∧ advisedByTutorshipCouncil

def article87_minorTutorshipRuleApplies (isMinorTutorshipRule : Prop) (article : Nat) : Prop :=
  isMinorTutorshipRule ∧ article ≠ 217

inductive AbsenteePropertyAllocation where
  | marriageExpenses | civilUnionExpenses | familyMaintenance | absenteeSupportObligation

def article88_courtFixesAllocation (requestedByTutor requestedByInterestedPerson
    amountFixedByCourt reflectsExtentOfProperty : Prop) (_purpose : AbsenteePropertyAllocation) :
    Prop :=
  (requestedByTutor ∨ requestedByInterestedPerson) → amountFixedByCourt ∧ reflectsExtentOfProperty

inductive AbsenteeLiquidationApplicant where
  | marriedSpouse | civilUnionSpouse | parentalUnionSpouse | tutor | other

def article89_mayApplyForPatrimonialLiquidation (oneYearOfAbsenceElapsed : Prop)
    (applicant : AbsenteeLiquidationApplicant) : Prop :=
  oneYearOfAbsenceElapsed ∧
  match applicant with
  | .marriedSpouse | .civilUnionSpouse | .parentalUnionSpouse | .tutor => True
  | .other => False

inductive AbsenteeTutorRightsDecision where
  | acceptSpousesAcquestsPartition | renounceSpousesAcquestsPartition | decideOtherAbsenteeRights

def article89_tutorAuthorizationRequirementSatisfied (_decision : AbsenteeTutorRightsDecision)
    (courtAuthorizes : Prop) : Prop :=
  courtAuthorizes

def article90_tutorshipTerminates
    (returned appointedOwnPropertyAdministrator declaratoryDeathJudgment deathProved : Prop) :
    Prop :=
  returned ∨ appointedOwnPropertyAdministrator ∨ declaratoryDeathJudgment ∨ deathProved

def article91_superiorForceTutorshipAvailable
    (superiorForce preventedFromAppearingAtDomicile unableToAppointPropertyAdministrator : Prop) :
    Prop :=
  superiorForce ∧ preventedFromAppearingAtDomicile ∧ unableToAppointPropertyAdministrator

def article92_applicationStanding (interested publicCurator revenueMinisterAsProvisionalAdmin :
    Prop) : Prop :=
  interested ∨ publicCurator ∨ revenueMinisterAsProvisionalAdmin

def article92_deathJudgmentMayBePronounced (applicationByEligiblePerson sevenYearsElapsed
    quebecDomicile presumedDeathInQuebec deathHeldCertain attestationImpossible : Prop) : Prop :=
  applicationByEligiblePerson ∧
  (sevenYearsElapsed ∨
    ((quebecDomicile ∨ presumedDeathInQuebec) ∧ deathHeldCertain ∧ attestationImpossible))

inductive DeathJudgmentOptionalParticular where
  | birthPlace | birthDate | marriagePlace | marriageDate | civilUnionPlace | civilUnionDate
  | spouseName | fatherMotherOrParentsNames | lastDomicile | deathDate | deathTime | deathPlace

def article93_judgmentParticularsSatisfied (nameStated sexStated : Prop)
    (knownAndApplicable stated : DeathJudgmentOptionalParticular → Prop) : Prop :=
  nameStated ∧ sexStated ∧ ∀ particular, knownAndApplicable particular → stated particular

def article93_coronerTransmissionSatisfied
    (copySentByRenderingCourtsClerkToChiefCoroner withoutDelay : Prop) : Prop :=
  copySentByRenderingCourtsClerkToChiefCoroner ∧ withoutDelay

def article94_deathDateAllowed (sevenYearExpiry assignedDate : Nat)
    (deathCertainAt : Nat → Prop) : Prop :=
  assignedDate = sevenYearExpiry ∨ (assignedDate < sevenYearExpiry ∧ deathCertainAt assignedDate)

def article94_deathPlaceRequirement {Place : Type} (otherProof : Prop)
    (lastSeenPlace fixedPlace : Place) : Prop :=
  ¬ otherProof → fixedPlace = lastSeenPlace

def article95_deathJudgmentHasSameEffects {Effect : Type} (judgmentEffects deathEffects :
    Effect → Prop) : Prop :=
  ∀ effect, judgmentEffects effect ↔ deathEffects effect

structure CorrectedDeathJudgmentDates where
  regimeDissolutionOrRightToPartitionDate : Nat
  successionOpeningDate : Nat

/-- The two dates in article 96 after a different date of death is proved. -/
def article96_correctedDates (judgmentDate provedDeathDate : Nat) : CorrectedDeathJudgmentDates :=
  ⟨min judgmentDate provedDeathDate, provedDeathDate⟩

def article96_restitutionRulesGovern
    (relationBetweenApparentAndTrueHeirs obligationsBookRestitutionRulesApply : Prop) : Prop :=
  relationBetweenApparentAndTrueHeirs → obligationsBookRestitutionRulesApply

end QuebecLaw.Persons
