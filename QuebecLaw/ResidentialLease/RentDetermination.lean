import QuebecLaw.ResidentialLease.RentFixingApplications

namespace QuebecLaw.ResidentialLease

/-- Classified applicant status for the art. 1950 rent-fixing remedy. -/
inductive PriorRentApplicant where
  | newLessee
  | sublessee
  | lesseeByStatutoryContinuation
  deriving Repr, DecidableEq

/-- Article 1951 excludes a lessee who acquires the lease by statutory continuation. -/
def PriorRentApplicant.mayApplyUnderArticle1950 (applicant : PriorRentApplicant)
    (rentInCents lowestPriorRentInCents : Nat) (alreadyFixed : Bool) : Bool :=
  match applicant with
  | .lesseeByStatutoryContinuation => false
  | .newLessee | .sublessee => article1950MayApply rentInCents lowestPriorRentInCents alreadyFixed

theorem article1951_continuingLesseeCannotApplyAsNewLessee (rent lowest : Nat) (fixed : Bool) :
    PriorRentApplicant.lesseeByStatutoryContinuation.mayApplyUnderArticle1950
      rent lowest fixed = false := rfl

/-- The obligation in art. 1952 arises when the court authorizes a lease change. -/
abbrev article1952CourtDutySatisfied (courtAuthorizesModification fixesRent
    considersRelativeValue : Bool) : Prop :=
  courtAuthorizesModification = true →
    fixesRent = true ∧ considersRelativeValue = true

def article1952CheckCourtDuty (authorizes fixesRent considersValue : Bool) : Bool :=
  decide (article1952CourtDutySatisfied authorizes fixesRent considersValue)

theorem article1952_checkCourtDuty_iff (authorizes fixesRent considersValue : Bool) :
    article1952CheckCourtDuty authorizes fixesRent considersValue = true ↔
      article1952CourtDutySatisfied authorizes fixesRent considersValue := by
  cases authorizes <;> simp [article1952CheckCourtDuty, article1952CourtDutySatisfied]

/-- The regulatory standards are a supplied fact about adjudication under art. 1953. -/
abbrev article1953StandardsDutySatisfied (fixingOrAdjustmentApplication
    consideredRegulatoryStandards : Bool) : Prop :=
  fixingOrAdjustmentApplication = true → consideredRegulatoryStandards = true

inductive CourtFixedRentTerm where
  | renewedLeaseTerm
  | courtSelectedWholeMonths (months : Nat)
  deriving Repr, DecidableEq

/-- The twelve-month cap applies to a separately selected term, per art. 1953. -/
def CourtFixedRentTerm.checkArticle1953 (term : CourtFixedRentTerm) : Bool :=
  match term with
  | .renewedLeaseTerm => true
  | .courtSelectedWholeMonths months => decide (0 < months ∧ months ≤ 12)

theorem article1953_selectedWholeMonths_iff (months : Nat) :
    (CourtFixedRentTerm.courtSelectedWholeMonths months).checkArticle1953 = true ↔
      0 < months ∧ months ≤ 12 := by
  simp [CourtFixedRentTerm.checkArticle1953]

/-- A proposed arrears schedule under art. 1953, with durations in the same unit. -/
def article1953MaySpreadArrears (courtGrantedIncrease : Bool)
    (paymentDuration renewedLeaseDuration : Nat) : Bool :=
  courtGrantedIncrease && decide (paymentDuration ≤ renewedLeaseDuration)

theorem article1953_maySpreadArrears_iff (increase : Bool) (duration leaseDuration : Nat) :
    article1953MaySpreadArrears increase duration leaseDuration = true ↔
      increase = true ∧ duration ≤ leaseDuration := by
  simp [article1953MaySpreadArrears]

inductive NewLesseeRentTerm where
  | leaseTerm
  | leaseTermWithAnnualApplication
  deriving Repr, DecidableEq

/-- Article 1954 applies to rent fixed on a new lessee's application. -/
def article1954RentTerm (leaseExceedsTwelveMonths : Bool) : NewLesseeRentTerm :=
  if leaseExceedsTwelveMonths then .leaseTermWithAnnualApplication else .leaseTerm

theorem article1954_annualApplication_iff (exceeds : Bool) :
    article1954RentTerm exceeds = .leaseTermWithAnnualApplication ↔ exceeds = true := by
  cases exceeds <;> decide

end QuebecLaw.ResidentialLease
