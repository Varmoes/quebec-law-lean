namespace QuebecLaw.ResidentialLease

inductive Article1916ReturnResponse where
  | gaveNoticeOfIntentionToReturnInTime
  | gaveNoticeOfIntentionNotToReturn
  | noEffectiveResponse
  deriving Repr, DecidableEq

inductive Article1916Effect where
  | dwellingStillUnfit
  | leaseResiliatedMayRelet
  | lessorMustNotifyOfFitness
  | responseWindowOpen
  | timelyReturnIntention
  deriving Repr, DecidableEq

/--
The return procedure after abandonment of an unfit dwelling. The ten-day
response period is assessed from the lessor's notice that the dwelling is fit.
-/
def article1916Effect (dwellingFitAgain lesseeProvidedNewAddress lessorNotifiedOfFitness
    responseWindowExpired : Bool) (response : Article1916ReturnResponse) :
    Article1916Effect :=
  if !dwellingFitAgain then .dwellingStillUnfit
  else if !lesseeProvidedNewAddress then .leaseResiliatedMayRelet
  else if !lessorNotifiedOfFitness then .lessorMustNotifyOfFitness
  else
    match response with
    | .gaveNoticeOfIntentionToReturnInTime => .timelyReturnIntention
    | .gaveNoticeOfIntentionNotToReturn => .leaseResiliatedMayRelet
    | .noEffectiveResponse =>
      if responseWindowExpired then .leaseResiliatedMayRelet else .responseWindowOpen

theorem article1916_silenceAfterNotice (expired : Bool) :
    article1916Effect true true true expired .noEffectiveResponse = .leaseResiliatedMayRelet ↔
      expired = true := by
  cases expired <;> decide

/-- The court's power to declare unfitness can arise on its own motion in a lease dispute. -/
def article1917MayDeclareUnfitness (disputeConcernsLease : Bool) : Bool :=
  disputeConcernsLease

/-- After a declaration, the court may rule on rent and impose protective conditions. -/
def article1917MayIssueProtectiveOrders (declaredUnfit : Bool) : Bool :=
  declaredUnfit

/-- The existence of the award remains a matter for the court. -/
def article1917MayAwardPunitiveDamages (lesseeRequested
    dwellingBecameUnfitDueToLessorNegligence : Bool) : Bool :=
  lesseeRequested && dwellingBecameUnfitDueToLessorNegligence

def article1918MaySeekPerformanceOrder (lessorFailedDwellingConditionDuty
    failureThreatensHabitability : Bool) : Bool :=
  lessorFailedDwellingConditionDuty && failureThreatensHabitability

def article1919BarsSubstanceUseOrStorage (lessorConsented posesFireOrExplosionRisk
    wouldIncreaseLessorsInsurancePremiums : Bool) : Bool :=
  !lessorConsented && posesFireOrExplosionRisk && wouldIncreaseLessorsInsurancePremiums

theorem article1919_bar_iff (consented risk premiums : Bool) :
    article1919BarsSubstanceUseOrStorage consented risk premiums = true ↔
      consented = false ∧ risk = true ∧ premiums = true := by
  simp [article1919BarsSubstanceUseOrStorage, and_assoc]

/-- The statutory standard applies to the conditions of each occupant. -/
def article1920OccupancyStandardMet (occupantsHaveNormalComfort
    occupantsHaveNormalSanitation : Bool) : Bool :=
  occupantsHaveNormalComfort && occupantsHaveNormalSanitation

/-- The occupant with limited mobility need not be the lessee who requests identification. -/
def article1921IdentificationRequired (lesseeRequested
    occupantHasDisabilityWithSignificantlyLimitedMobility : Bool) : Bool :=
  lesseeRequested && occupantHasDisabilityWithSignificantlyLimitedMobility

end QuebecLaw.ResidentialLease
