namespace QuebecLaw.LegalAid.HistoricalAdvocateTariffBasics

/-- Supply independently verified applicability. Dates use YYYYMMDD.
    The effective replacement date supplies the upper bound. -/
def historicallyApplicable (verified : Prop) (date : Nat) : Prop :=
  verified ∧ date < 20130327

inductive FixedService where
  | motionToCeaseRepresenting
  | courtDoesNotProceed
  | extensionRegardingExecution
  | penalFacilitationWorkPeriod

private def fixedServiceFee : FixedService → Nat
  | .motionToCeaseRepresenting => 60
  | .courtDoesNotProceed => 100
  | .extensionRegardingExecution => 80
  | .penalFacilitationWorkPeriod => 215

/-- Section 1. Professional services under Chapter III and historical employment or contract wording. -/
def tariffScope (verified : Prop) (date : Nat)
    (notEmployedByCentreOrCommission noCommissionServicesContract acceptsCoveredChapterIIIMandate : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((notEmployedByCentreOrCommission ∨ noCommissionServicesContract) ∧ acceptsCoveredChapterIIIMandate)

/-- Section 2. Fees and expenses claimed under r. 8 reporting rules. -/
def paymentClaimProcedureSatisfied (verified : Prop) (date : Nat)
    (claimCompliesWithR8Reporting : Prop) : Prop :=
  historicallyApplicable verified date ∧ (claimCompliesWithR8Reporting)

/-- Section 3. Remuneration limited to services actually provided. -/
def remunerationEligible (verified : Prop) (date : Nat)
    (servicesActuallyRendered : Prop) : Prop :=
  historicallyApplicable verified date ∧ (servicesActuallyRendered)

/-- Section 4. Up to three work periods daily, at most one for each part of day. -/
def dailyPeriodsValid (verified : Prop) (date : Nat)
    (morning afternoon evening : Nat) : Prop :=
  historicallyApplicable verified date ∧ (morning ≤ 1 ∧ afternoon ≤ 1 ∧ evening ≤ 1)

/-- Section 5. Commission sets unlisted fees by considering analogous services where applicable. -/
def unlistedFeeDeterminationAvailable (verified : Prop) (date : Nat)
    (serviceUnlisted commissionDetermines comparedSimilarProceedingWhenApplicable : Prop) : Prop :=
  historicallyApplicable verified date ∧ (serviceUnlisted ∧ commissionDetermines ∧ comparedSimilarProceedingWhenApplicable)

/-- Section 6. Remuneration before applicable notice and for later conservatory acts preserving rights or required by court. -/
def postStatusChangeFeeEligible (verified : Prop) (date : Nat)
    (servicesUnder61Point1 noticeNotYetReceivedOrNotApplicable laterConservatoryActs : Prop) : Prop :=
  historicallyApplicable verified date ∧ (servicesUnder61Point1 ∧ (noticeNotYetReceivedOrNotApplicable ∨ laterConservatoryActs))

/-- Section 7. Four fixed service fees, penal facilitation per work period. -/
def generalServiceFeeCorrect (verified : Prop) (date : Nat)
    (service : FixedService) (feeDollars : Nat) : Prop :=
  historicallyApplicable verified date ∧ (feeDollars = fixedServiceFee service)

/-- Section 8. Division applies on qualifying Commission decision and Criminal Code designation order. -/
def designationOrderDivisionApplies (verified : Prop) (date : Nat)
    (commissionDeterminationUnder83Point12 criminalCodeDesignationOrder : Prop) : Prop :=
  historicallyApplicable verified date ∧ (commissionDeterminationUnder83Point12 ∧ criminalCodeDesignationOrder)

/-- Section 9. Private advocates share flat rate according to services actually delivered. -/
def proportionalFlatRateEntitled (verified : Prop) (date : Nat)
    (flatRate multiAdvocate privatePractice representsServicesRendered crossReferencesSatisfied : Prop) : Prop :=
  historicallyApplicable verified date ∧ (flatRate ∧ multiAdvocate ∧ privatePractice ∧ representsServicesRendered ∧ crossReferencesSatisfied)

/-- Section 10. Full flat rate for completing a mid-proceeding mandate without other covered services, or completing a section 486.3 mandate. -/
def fullFlatRateEntitled (verified : Prop) (date : Nat)
    (flatRate finishedMandate assignedDuringProceedings noOtherCoveredService orderedUnder486Point3 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (flatRate ∧ finishedMandate ∧ ((assignedDuringProceedings ∧ noOtherCoveredService) ∨ orderedUnder486Point3))

/-- Section 11. Lesser included conviction or plea uses tariff for offence charged. -/
def chargeTariffRetained (verified : Prop) (date : Nat)
    (lesserIncludedOffenceGuiltyFindingOrPlea : Prop) : Prop :=
  historicallyApplicable verified date ∧ (lesserIncludedOffenceGuiltyFindingOrPlea)

/-- Section 12. Highest remuneration plus half of each other information’s fee at qualifying same-day trial or plea hearing. -/
def sameDayMultiInformationFee (verified : Prop) (date : Nat)
    (qualifyingSameCourtDay : Prop) (highestFee otherFeesTotal totalFeeTimesTwo : Nat) : Prop :=
  historicallyApplicable verified date ∧ (qualifyingSameCourtDay ∧ totalFeeTimesTwo = 2 * highestFee + otherFeesTotal)

/-- Section 13. Increases single-client fee by 50%, 100%, 150% or 200% depending on client count. -/
def multipleClientFee (verified : Prop) (date : Nat)
    (qualifyingRelatedChargesAndHearing : Prop) (clients singleClientFee totalFeeTimesTwo : Nat) : Prop :=
  historicallyApplicable verified date ∧ (qualifyingRelatedChargesAndHearing ∧ 2 ≤ clients ∧ totalFeeTimesTwo = (min 5 clients + 1) * singleClientFee)

/-- Section 14. Exceptional mandate allows application for Commission determination of excess fees. -/
def specialFeeApplicationAvailable (verified : Prop) (date : Nat)
    (exceptionalWorkCircumstances complexCaseMakingMandateExceptional : Prop) : Prop :=
  historicallyApplicable verified date ∧ (exceptionalWorkCircumstances ∨ complexCaseMakingMandateExceptional)

/-- Section 15. Court-requested or authorized written pleading pays $160 extra. -/
def writtenPleadingSurcharge (verified : Prop) (date : Nat)
    (requestedOrAuthorizedByCourt : Prop) (feeDollars : Nat) : Prop :=
  historicallyApplicable verified date ∧ (requestedOrAuthorizedByCourt ∧ feeDollars = 160)

/-- Section 16. Subdivision applies to charges within Superior Court’s exclusive criminal jurisdiction under section 469. -/
def exclusiveSuperiorCourtTariffApplies (verified : Prop) (date : Nat)
    (indictableOffence withinSection469ExclusiveJurisdiction : Prop) : Prop :=
  historicallyApplicable verified date ∧ (indictableOffence ∧ withinSection469ExclusiveJurisdiction)

/-- Section 17. Appearance and same-day completed proceedings including preparation at $75. -/
def appearanceFeeCorrect (verified : Prop) (date : Nat)
    (appearanceAndQualifyingSameDayServices : Prop) (feeDollars : Nat) : Prop :=
  historicallyApplicable verified date ∧ (appearanceAndQualifyingSameDayServices ∧ feeDollars = 75)

/-- Section 18. Contested bail hearing actually held at $160. -/
def contestedBailHearingFeeCorrect (verified : Prop) (date : Nat)
    (hearingActuallyHeld prosecutionOpposesRelease : Prop) (feeDollars : Nat) : Prop :=
  historicallyApplicable verified date ∧ (hearingActuallyHeld ∧ prosecutionOpposesRelease ∧ feeDollars = 160)

/-- Section 19. Preliminary inquiry preparation fee of $270. -/
def preliminaryInquiryPreparationFeeCorrect (verified : Prop) (date : Nat)
    (preparationProvided : Prop) (feeDollars : Nat) : Prop :=
  historicallyApplicable verified date ∧ (preparationProvided ∧ feeDollars = 270)

end QuebecLaw.LegalAid.HistoricalAdvocateTariffBasics
