import Std.Time

namespace QuebecLaw.ResidentialLease

inductive Article1892Scope where
  | dwellingLeaseSectionApplies
  | article1974Only
  | excluded
  deriving Repr, DecidableEq

inductive Article1892RoomSetting where
  | ordinary
  | hotel
  | lessorPrincipalResidence (roomsRentedOrOffered : Nat)
      (separateOutsideEntrance independentSanitaryFacilities : Bool)
  | healthOrSocialServicesInstitution
  deriving Repr, DecidableEq

inductive Article1892LeaseSubject where
  | dwelling (leasedForVacation : Bool) (nonResidentialFloorArea totalFloorArea : Nat)
  | room (setting : Article1892RoomSetting)
  | mobileHomeOnChassis
  | landForMobileHome
  | attachedServiceAccessoryOrDependency
  | personalServiceByLessorToLessee
  deriving Repr, DecidableEq

/--
Classification under article 1892 for a classified lease subject. Floor
areas use the same unit, and an attached service is already linked to a
qualifying dwelling, room, mobile home, or land.
-/
def article1892Scope (subject : Article1892LeaseSubject) : Article1892Scope :=
  match subject with
  | .dwelling vacation nonResidential total =>
    if vacation || decide (total < 3 * nonResidential) then .excluded
    else .dwellingLeaseSectionApplies
  | .room .hotel => .excluded
  | .room (.lessorPrincipalResidence rooms separateEntrance independentFacilities) =>
    if decide (rooms ≤ 2) && !separateEntrance && !independentFacilities then .excluded
    else .dwellingLeaseSectionApplies
  | .room .healthOrSocialServicesInstitution => .article1974Only
  | .room .ordinary | .mobileHomeOnChassis | .landForMobileHome |
    .attachedServiceAccessoryOrDependency | .personalServiceByLessorToLessee =>
    .dwellingLeaseSectionApplies

theorem article1892_excludesMixedUseOverOneThird (nonResidential total : Nat)
    (overOneThird : total < 3 * nonResidential) :
    article1892Scope (.dwelling false nonResidential total) = .excluded := by
  simp [article1892Scope, overOneThird]

/-- Listed services qualify under article 1892.1. Schedule membership is supplied. -/
def article1892_1ListedServiceIsPersonal (listedInSchedule6 : Bool) : Bool :=
  listedInSchedule6

inductive Article1893Provision where
  | inDwellingLeaseSection
  | outsideSection (article : Nat) (paragraph : Option Nat := none)
  deriving Repr, DecidableEq

def Article1893Provision.protectedFromDerogation (provision : Article1893Provision) : Bool :=
  match provision with
  | .inDwellingLeaseSection => true
  | .outsideSection 1854 paragraph => paragraph == some 2
  | .outsideSection article _ =>
    [1856, 1857, 1858, 1860, 1861, 1862, 1863, 1865, 1866, 1868, 1869, 1870,
      1871, 1872, 1875, 1876, 1883].contains article

/-- Applies to a clause classified as derogating from the supplied provision. -/
def article1893ClauseWithoutEffect (provision : Article1893Provision)
    (clauseDerogates : Bool) : Bool :=
  provision.protectedFromDerogation && clauseDerogates

theorem article1893_clauseWithoutEffect_iff (provision : Article1893Provision)
    (derogates : Bool) :
    article1893ClauseWithoutEffect provision derogates = true ↔
      provision.protectedFromDerogation = true ∧ derogates = true := by
  simp [article1893ClauseWithoutEffect]

/--
The article 1894 copy duty is satisfied if qualifying by-laws apply and were
given before lease conclusion, or if there are no qualifying by-laws.
-/
def article1894CopyDutySatisfied (relevantByLawsApply gaveCopyBeforeConclusion : Bool) : Bool :=
  !relevantByLawsApply || gaveCopyBeforeConclusion

/-- A qualifying by-law forms part of the lease under article 1894. -/
def article1894ByLawsFormPartOfLease (relevantByLawsApply : Bool) : Bool :=
  relevantByLawsApply

structure Article1895OralLeaseParticulars where
  statesLessorNameAndAddress : Bool
  statesLesseeName : Bool
  statesRent : Bool
  statesLeasedPropertyAddress : Bool
  reproducesPrescribedParticulars : Bool
  deriving Repr

inductive Article1895Delivery where
  | writtenLeaseCopy (usesMandatoryForm : Bool)
  | oralLeaseWriting (usesMandatoryForm : Bool) (particulars : Article1895OralLeaseParticulars)
  deriving Repr

def Article1895Delivery.checkForm (delivery : Article1895Delivery) : Bool :=
  match delivery with
  | .writtenLeaseCopy mandatory => mandatory
  | .oralLeaseWriting mandatory particulars =>
    mandatory && particulars.statesLessorNameAndAddress && particulars.statesLesseeName &&
      particulars.statesRent && particulars.statesLeasedPropertyAddress &&
      particulars.reproducesPrescribedParticulars

/--
Classified delivery of the copy or oral-lease writing. Elapsed days since
conclusion are supplied for a delivery to the lessee.
-/
def article1895DeliverySatisfied (delivery : Option (Article1895Delivery × Nat)) : Bool :=
  match delivery with
  | none => false
  | some (document, daysSinceConclusion) => document.checkForm && decide (daysSinceConclusion ≤ 10)

theorem article1895_noTimelyDeliveryAfterTenDays (document : Article1895Delivery)
    (days : Nat) (tooLate : 10 < days) :
    article1895DeliverySatisfied (some (document, days)) = false := by
  simp [article1895DeliverySatisfied, Nat.not_le_of_lt tooLate]

def article1895RenewalWritingSatisfied (renewedWithAgreedChanges
    writingEvidencingChangesGivenBeforeRenewal : Bool) : Bool :=
  !renewedWithAgreedChanges || writingEvidencingChangesGivenBeforeRenewal

def article1895MayResiliateSolelyForNoncompliance : Bool := false

/--
One supplied entry per personal service in the lease. A missing entry means
that the schedule omits the part of the rent relating to that service.
-/
def article1895_1ServiceBreakdownSatisfied (relevantScheduleUsed : Bool)
    (rentPortionPerService : List (Option Nat)) : Bool :=
  rentPortionPerService.isEmpty ||
    (relevantScheduleUsed && rentPortionPerService.all Option.isSome)

inductive Article1896PriorRentInformation where
  | lowestPaidWithinTwelveMonths (amountInCents : Nat)
  | courtFixedWithinTwelveMonths (amountInCents : Nat)
  | lastPaidBeforeLookback (amountInCents : Nat) (paymentDate : Std.Time.PlainDate)
  deriving Repr, DecidableEq

structure Article1896Notice where
  givenToNewLesseeAtConclusion : Bool
  statesPriorRentInformation : Article1896PriorRentInformation
  containsOtherPrescribedParticulars : Bool
  deriving Repr

/-- Check a notice when the required prior-rent information has been established. -/
def article1896NoticeSatisfied (leaseIsExemptUnderArticles1955To1956 : Bool)
    (requiredInformation : Article1896PriorRentInformation) (notice : Option Article1896Notice) :
    Bool :=
  if leaseIsExemptUnderArticles1955To1956 then true
  else
    match notice with
    | none => false
    | some given =>
      given.givenToNewLesseeAtConclusion &&
        decide (given.statesPriorRentInformation = requiredInformation) &&
        given.containsOtherPrescribedParticulars

/-- Article 1896 allows a claim for punitive damages on either supplied ground. -/
def article1896MayDemandPunitiveDamages
    (noticeContainsMisrepresentation lessorKnowinglyOmittedObligatoryNotice : Bool) : Bool :=
  noticeContainsMisrepresentation || lessorKnowinglyOmittedObligatoryNotice

/-- The article 1897 language rule applies to the lease and the immovable's by-laws. -/
def article1897LanguageSatisfied (documentDrawnUpInFrench
    partiesExpresslyWishedForOtherLanguage : Bool) : Bool :=
  documentDrawnUpInFrench || partiesExpresslyWishedForOtherLanguage

theorem article1897_languageSatisfied_iff (french expressWish : Bool) :
    article1897LanguageSatisfied french expressWish = true ↔
      french = true ∨ expressWish = true := by
  simp [article1897LanguageSatisfied]

end QuebecLaw.ResidentialLease
