namespace QuebecLaw.ResidentialLease

/-- Recognition of the building's owner under the applicable regulation is a classified fact. -/
inductive StudentHousingSource where
  | educationalInstitution
  | recognizedOwner
  deriving Repr, DecidableEq

/-- The institution named here is the one leasing the dwelling, when applicable. -/
inductive StudentEnrollment where
  | fullTimeAtLeasingInstitution
  | fullTimeAtAnotherInstitution
  | notFullTime
  deriving Repr, DecidableEq

/-- Whether the student has a right to maintain occupancy under art. 1979. -/
def article1979MayMaintainOccupancy (source : StudentHousingSource)
    (enrollment : StudentEnrollment) (summerOnlyLease : Bool) : Bool :=
  !summerOnlyLease &&
    match source, enrollment with
    | .educationalInstitution, .fullTimeAtLeasingInstitution => true
    | .recognizedOwner, .fullTimeAtLeasingInstitution | .recognizedOwner, .fullTimeAtAnotherInstitution =>
      true
    | _, _ => false

theorem article1979_summerOnlyExcludesOccupancy (source : StudentHousingSource)
    (enrollment : StudentEnrollment) :
    article1979MayMaintainOccupancy source enrollment true = false := rfl

inductive StudentRenewalNoticePeriod where
  | oneMonthBeforeExpiry
  | threeToSixMonthsBeforeExpiry
  deriving Repr, DecidableEq

/-- The relative period for giving notice of intent to renew under art. 1980. -/
def article1980RenewalNoticePeriod (source : StudentHousingSource) : StudentRenewalNoticePeriod :=
  match source with
  | .educationalInstitution => .oneMonthBeforeExpiry
  | .recognizedOwner => .threeToSixMonthsBeforeExpiry

structure StudentRelocationFacts where
  seriousReasons : Bool
  sameDwellingType : Bool
  sameNeighbourhood : Bool
  equivalentRent : Bool
  deriving Repr

/-- Either housing provider may relocate the student under these conditions in art. 1980. -/
def StudentRelocationFacts.checkArticle1980 (facts : StudentRelocationFacts) : Bool :=
  facts.seriousReasons && facts.sameDwellingType && facts.sameNeighbourhood && facts.equivalentRent

theorem StudentRelocationFacts.checkArticle1980_iff (facts : StudentRelocationFacts) :
    facts.checkArticle1980 = true ↔
      facts.seriousReasons = true ∧ facts.sameDwellingType = true ∧
        facts.sameNeighbourhood = true ∧ facts.equivalentRent = true := by
  simp [checkArticle1980, and_assoc]

/-- The same art. 1981 restriction applies to subletting and assignment. -/
def article1981MaySubletOrAssign (source : StudentHousingSource)
    (ownerConsents : Bool) : Bool :=
  match source with
  | .educationalInstitution => false
  | .recognizedOwner => ownerConsents

inductive StudentLeaseResiliationInitiator where
  | housingProvider (tenantCeasedFullTimeStudy : Bool)
  | studentPursuingStudies
  deriving Repr, DecidableEq

/-- Eligibility to use art. 1982, before checking whether notice was effective. -/
def article1982MayInitiateResiliation (source : StudentHousingSource)
    (initiator : StudentLeaseResiliationInitiator) : Bool :=
  match initiator with
  | .housingProvider ceased => ceased
  | .studentPursuingStudies =>
    match source with
    | .educationalInstitution => true
    | .recognizedOwner => false

/-- The notice period in art. 1982, in months, for an eligible initiator. -/
def article1982ResiliationNoticeMonths (source : StudentHousingSource)
    (initiator : StudentLeaseResiliationInitiator) : Option Nat :=
  if article1982MayInitiateResiliation source initiator then some 1 else none

/-- A notice from the housing provider may be contested on its merits within a month of receipt. -/
def article1982ProviderNoticeContestMonthsFromReceipt : Nat := 1

/-- Article 1983 ends an institution lease by operation of law on either classified event. -/
def article1983EndsByOperationOfLaw (source : StudentHousingSource)
    (finishedStudies ceasedEnrollmentAtLeasingInstitution : Bool) : Bool :=
  match source with
  | .educationalInstitution => finishedStudies || ceasedEnrollmentAtLeasingInstitution
  | .recognizedOwner => false

theorem article1983_endsByOperationOfLaw_iff (source : StudentHousingSource)
    (finished ceased : Bool) :
    article1983EndsByOperationOfLaw source finished ceased = true ↔
      source = .educationalInstitution ∧ (finished = true ∨ ceased = true) := by
  cases source <;> simp [article1983EndsByOperationOfLaw]

end QuebecLaw.ResidentialLease
