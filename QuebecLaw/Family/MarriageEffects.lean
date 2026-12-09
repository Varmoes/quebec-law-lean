namespace QuebecLaw.Family

/-- The marriage-effects chapter binds spouses under every matrimonial regime. -/
def article391DerogationBarApplies (spousesDerogateFromChapter : Bool) : Bool :=
  spousesDerogateFromChapter

inductive Article392MarriageDuty where
  | respect
  | fidelity
  | succour
  | assistance
  | communityOfLife
  deriving Repr, DecidableEq

def article392EqualRightsAndObligations (personsAreSpouses : Bool) : Bool :=
  personsAreSpouses

def article392DutyOwed (personsAreSpouses : Bool) (_duty : Article392MarriageDuty) : Bool :=
  personsAreSpouses

/-- Marriage alone does not change a spouse's civil name. -/
def article393NameForCivilRights (spousesOwnName : Name) : Name :=
  spousesOwnName

inductive Article394FamilyResponsibility where
  | moralAndMaterialDirection
  | exerciseParentalAuthority
  | tasksResultingFromFamilyDirectionAndAuthority
  deriving Repr, DecidableEq

def article394SpousesShareResponsibility (personsAreSpouses : Bool)
    (_responsibility : Article394FamilyResponsibility) : Bool :=
  personsAreSpouses

inductive Article395FamilyResidence (Residence : Type) where
  | expresslyChosenTogether (residence : Residence)
  | presumedFromFamilyLifeAndPrincipalActivities (residence : Residence)
  deriving Repr, DecidableEq

def article395FamilyResidence
    (expressJointChoice familyLivesThereWhileCarryingOnPrincipalActivities : Option Residence) :
    Option (Article395FamilyResidence Residence) :=
  match expressJointChoice, familyLivesThereWhileCarryingOnPrincipalActivities with
  | some chosen, _ => some (.expresslyChosenTogether chosen)
  | none, some customary => some (.presumedFromFamilyLifeAndPrincipalActivities customary)
  | none, none => none

structure Article396MarriageExpenseShare where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- Exact proportion of assessed expenses from the spouses' assessed respective
means. Valuation of means or home activities is not part of this computation. -/
def article396ExpenseShare (expenses ownMeans otherSpousesMeans : Nat) :
    Option Article396MarriageExpenseShare :=
  let totalMeans := ownMeans + otherSpousesMeans
  if totalMeans == 0 then none else some ⟨expenses * ownMeans, totalMeans⟩

def article396MayContributeByActivitiesAtHome (personsAreSpouses : Bool) : Bool :=
  personsAreSpouses

/-- The prior notice is given to the contracting third party by the spouse
who otherwise would be bound in full under this article. -/
def article397OtherSpouseBoundForWhole
    (contractForCurrentFamilyNeeds spousesSeparatedFromBedAndBoard
      nonContractingSpousePreviouslyNotifiedThirdPartyOfUnwillingness : Bool) : Bool :=
  contractForCurrentFamilyNeeds && !spousesSeparatedFromBedAndBoard &&
    !nonContractingSpousePreviouslyNotifiedThirdPartyOfUnwillingness

inductive Article398FamilyMandateEffect where
  | granted
  | presumed
  | notEstablishedUnderThisArticle
  deriving Repr, DecidableEq

def article398FamilyMandateEffect
    (actRelatesToMoralAndMaterialFamilyDirection grantedByOtherSpouse
      otherSpouseUnableToExpressWillOrUnableInTime : Bool) : Article398FamilyMandateEffect :=
  if !actRelatesToMoralAndMaterialFamilyDirection then .notEstablishedUnderThisArticle
  else if grantedByOtherSpouse then .granted
  else if otherSpouseUnableToExpressWillOrUnableInTime then .presumed
  else .notEstablishedUnderThisArticle

def article399CourtMayAuthorizeActAlone
    (actRequiresOtherSpousesConsent consentUnobtainable
      refusalUnjustifiedByFamilyInterest : Bool) : Bool :=
  actRequiresOtherSpousesConsent && (consentUnobtainable || refusalUnjustifiedByFamilyInterest)

def article399AuthorizationRequirementsMet
    (specialToAuthorizedAct specifiedDuration : Bool) : Bool :=
  specialToAuthorizedAct && specifiedDuration

def article399AuthorizationMayBeAmendedOrRevoked (courtAuthorizationExists : Bool) : Bool :=
  courtAuthorizationExists

def article400EitherOrBothSpousesMayApply
    (disagreementOnExerciseOfRightsOrPerformanceOfDuties : Bool) : Bool :=
  disagreementOnExerciseOfRightsOrPerformanceOfDuties

def article400DecisionRequirementsMet
    (courtFosteredConciliationBeforeDeciding courtDecidedInFamilyInterest : Bool) : Bool :=
  courtFosteredConciliationBeforeDeciding && courtDecidedInFamilyInterest

end QuebecLaw.Family
