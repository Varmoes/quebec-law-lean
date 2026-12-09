namespace QuebecLaw.ResidentialLease

structure Article1910HabitabilityFacts where
  habitableAtDelivery : Bool
  maintainedHabitableThroughoutLease : Bool
  deriving Repr

/-- The lessee's acknowledgement of habitability does not alter either duty under art. 1910. -/
def Article1910HabitabilityFacts.complies (facts : Article1910HabitabilityFacts) : Bool :=
  facts.habitableAtDelivery && facts.maintainedHabitableThroughoutLease

theorem Article1910HabitabilityFacts.complies_iff (facts : Article1910HabitabilityFacts) :
    facts.complies = true ↔
      facts.habitableAtDelivery = true ∧ facts.maintainedHabitableThroughoutLease = true := by
  simp [complies]

/-- A lease stipulation acknowledging habitability is without effect under art. 1910. -/
def article1910AcknowledgementHasEffect : Bool := false

structure Article1911CleanlinessFacts where
  cleanAtDelivery : Bool
  lesseeKeptClean : Bool
  lessorCarriedOutWork : Bool
  lessorRestoredCleanliness : Bool
  deriving Repr

def Article1911CleanlinessFacts.lessorComplies (facts : Article1911CleanlinessFacts) : Bool :=
  facts.cleanAtDelivery && (!facts.lessorCarriedOutWork || facts.lessorRestoredCleanliness)

def Article1911CleanlinessFacts.lesseeComplies (facts : Article1911CleanlinessFacts) : Bool :=
  facts.lesseeKeptClean

inductive DwellingConditionParty where
  | lessor
  | lessee
  deriving Repr, DecidableEq

/-- Each input describes classified noncompliance with a duty imposed by law. -/
def article1912GivesLeaseBreachRemedies (party : DwellingConditionParty)
    (breachedDwellingSafetyOrSanitationDuty breachedMinimumImmovableRequirements : Bool) :
    Bool :=
  breachedDwellingSafetyOrSanitationDuty ||
    match party with
    | .lessor => breachedMinimumImmovableRequirements
    | .lessee => false

structure Article1913UnfitnessFacts where
  seriousHealthOrSafetyDangerToOccupantsOrPublic : Bool
  declaredUnfitByCourtOrCompetentAuthority : Bool
  deriving Repr

/-- Serious danger covers either health or safety. -/
def Article1913UnfitnessFacts.isUnfit (facts : Article1913UnfitnessFacts) : Bool :=
  facts.seriousHealthOrSafetyDangerToOccupantsOrPublic || facts.declaredUnfitByCourtOrCompetentAuthority

/-- Whether art. 1913 bars offering the dwelling for rent or delivering it. -/
def Article1913UnfitnessFacts.barsOfferingOrDelivery (facts : Article1913UnfitnessFacts) :
    Bool :=
  facts.isUnfit

theorem Article1913UnfitnessFacts.isUnfit_iff (facts : Article1913UnfitnessFacts) :
    facts.isUnfit = true ↔
      facts.seriousHealthOrSafetyDangerToOccupantsOrPublic = true ∨
        facts.declaredUnfitByCourtOrCompetentAuthority = true := by
  simp [isUnfit]

/-- The lease ends by operation of law if the lessee refuses possession of an unfit dwelling. -/
def article1914LeaseResiliated (deliveredDwelling : Article1913UnfitnessFacts)
    (lesseeRefusedToTakePossession : Bool) : Bool :=
  deliveredDwelling.isUnfit && lesseeRefusedToTakePossession

inductive AbandonmentNoticeTiming where
  | beforeAbandonment
  | afterAbandonment (elapsedDays : Nat)
  | notGiven
  deriving Repr, DecidableEq

/-- A qualifying notice informs the lessor of the dwelling's unfit condition. -/
def AbandonmentNoticeTiming.satisfiesArticle1915 (notice : AbandonmentNoticeTiming) : Bool :=
  match notice with
  | .beforeAbandonment => true
  | .afterAbandonment days => decide (days ≤ 10)
  | .notGiven => false

/-- Whether unfitness gives the lessee a ground to abandon the dwelling under art. 1915. -/
def article1915MayAbandon (dwellingBecameUnfit : Bool) : Bool :=
  dwellingBecameUnfit

/-- Applies to a lessee who abandons a dwelling that became unfit for habitation. -/
def article1915RentExemptForPeriod (notice : AbandonmentNoticeTiming)
    (periodDwellingUnfit conditionResultedFromLesseeFault : Bool) : Bool :=
  notice.satisfiesArticle1915 && periodDwellingUnfit && !conditionResultedFromLesseeFault

theorem article1915_rentExemptForPeriod_iff (notice : AbandonmentNoticeTiming)
    (unfit fault : Bool) :
    article1915RentExemptForPeriod notice unfit fault = true ↔
      notice.satisfiesArticle1915 = true ∧ unfit = true ∧ fault = false := by
  simp [article1915RentExemptForPeriod, and_assoc]

end QuebecLaw.ResidentialLease
