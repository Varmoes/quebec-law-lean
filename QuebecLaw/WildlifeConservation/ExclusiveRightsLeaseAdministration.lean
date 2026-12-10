namespace QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseAdministration

inductive ExclusiveRight where
  | hunting | trapping | salmonRiverFishing | generalOtherWaterFishing | smallWaterFishing
  deriving DecidableEq

/-- Section 3. The small-water category is strictly below twenty hectares. -/
def smallWaterArea (areaSquareMetres : Nat) : Prop :=
  areaSquareMetres < 200000

/-- Section 4. Cents per square kilometre and minimum cents in the archived schedule of rates. -/
def rentTerms : ExclusiveRight → Option (Nat × Nat)
  | .hunting | .generalOtherWaterFishing | .smallWaterFishing => some (2443, 22201)
  | .trapping => some (222, 2220)
  | .salmonRiverFishing => none

private def rentDueMonthDay : ExclusiveRight → Nat × Nat
  | .hunting | .trapping => (7, 31)
  | _ => (5, 31)

/-- Sections 8, 13 and 18 share a factual gate, with the licence checked at the relevant time. -/
def smallWaterApplicantEligible (qualifyingLicence ownsListedLodging sameAdministrativeRegion
    otherSmallWaterLeasesAndApplicableLawCompliedWith : Prop) (distanceMetres : Nat) : Prop :=
  qualifyingLicence ∧ ownsListedLodging ∧ sameAdministrativeRegion ∧
    distanceMetres < 10000 ∧ otherSmallWaterLeasesAndApplicableLawCompliedWith

/-- Section 1. Scope over exclusive rights leased under Act §86 with specified trapping regime exclusion. -/
def exclusiveRightsRegulationApplies
    (exclusiveHuntingFishingOrTrappingLease leasedByMinisterUnder86 trappingLeaseGovernedByRegulation3ChapterTwoDivisionFour : Prop) : Prop :=
  exclusiveHuntingFishingOrTrappingLease ∧ leasedByMinisterUnder86 ∧ ¬ trappingLeaseGovernedByRegulation3ChapterTwoDivisionFour

/-- Section 2. Classifies outfitting-purpose exclusive-rights lease. -/
def outfittingExclusiveLease
    (huntingOrFishingLease grantsExclusiveHuntingFishingOrTrappingRights forOperationsActivities : Prop) : Prop :=
  huntingOrFishingLease ∧ grantsExclusiveHuntingFishingOrTrappingRights ∧ forOperationsActivities

/-- Section 3. Nine years for small-water fishing, eighteen otherwise, with April 1 commencement. -/
def statutoryLeaseTerm
    (right : ExclusiveRight) (termYears : Nat) : Prop :=
  termYears = (if right = .smallWaterFishing then 9 else 18)

/-- Section 4. Archived April 2026 rates and floors applied to exact area-based calculations in cents. -/
def nonSalmonAnnualRentExact
    (right : ExclusiveRight) (areaSquareMetres payableNumerator payableDenominator : Nat) : Prop :=
  0 < payableDenominator ∧ (match rentTerms right with | none => False | some (rateCents, minimumCents) => payableNumerator * 1000000 = (max (rateCents * areaSquareMetres) (minimumCents * 1000000)) * payableDenominator)

/-- Section 5. One payment by July 31 for hunting/trapping, May 31 for fishing. -/
def annualRentPaymentCompliant
    (right : ExclusiveRight) (month day : Nat) (singlePayment : Prop) : Prop :=
  singlePayment ∧ (100 * month + day ≤ 100 * (rentDueMonthDay right).1 + (rentDueMonthDay right).2)

/-- Section 6. Tender requirement for specified principal exclusive leases. -/
def publicTenderRequirementMet
    (huntingOrSalmonOrGeneralOtherWaterFishing participatedInPublicTenderUnderAct861 : Prop) : Prop :=
  huntingOrSalmonOrGeneralOtherWaterFishing → participatedInPublicTenderUnderAct861

/-- Section 7. Trapping rights added to qualifying existing lease as an integral part. -/
def trappingRightsMayBeAdded
    (holdsExistingHuntingSalmonOrGeneralOtherWaterLease appliedToMinister : Prop) : Prop :=
  holdsExistingHuntingSalmonOrGeneralOtherWaterLease ∧ appliedToMinister

/-- Section 8. Licence, lodging under ten kilometres in same region, compliant other small-water leases. -/
def smallWaterLeaseEligible
    (licenceWithoutOtherThanSmallWaterExclusiveHuntingOrFishingLeases ownsLodgingListedOnLicence sameAdministrativeRegion otherSmallWaterLeasesAndApplicableLawCompliedWith : Prop) (distanceMetres : Nat) : Prop :=
  smallWaterApplicantEligible licenceWithoutOtherThanSmallWaterExclusiveHuntingOrFishingLeases ownsLodgingListedOnLicence sameAdministrativeRegion otherSmallWaterLeasesAndApplicableLawCompliedWith distanceMetres

/-- Section 9. Prescribed form, conservation action plan covering lease term, and inventory. -/
def smallWaterApplicationCompliant
    (filedWithMinister onRequiredForm actionPlanForLeaseTerm inventoryIncluded : Prop) : Prop :=
  filedWithMinister ∧ onRequiredForm ∧ actionPlanForLeaseTerm ∧ inventoryIncluded

/-- Section 10. Up to four consecutive eighteen-year renewals of covered principal leases. -/
def generalRenewalCountPermitted
    (completedRenewals nextTermYears : Nat) : Prop :=
  completedRenewals < 4 ∧ nextTermYears = 18

/-- Section 11. Prescribed form, December 1 deadline, first nine years’ action plan, and licence at renewal. -/
def generalRenewalApplicationCompliant
    (appliedUsingMinisterialForm filedByPrecedingDecemberFirst firstNineYearActionPlan outfitterLicenceAtRenewal : Prop) : Prop :=
  appliedUsingMinisterialForm ∧ filedByPrecedingDecemberFirst ∧ firstNineYearActionPlan ∧ outfitterLicenceAtRenewal

/-- Section 12. Up to ten consecutive nine-year renewals. -/
def smallWaterRenewalCountPermitted
    (completedRenewals nextTermYears : Nat) : Prop :=
  completedRenewals < 10 ∧ nextTermYears = 9

/-- Section 13. Renewal form, deadline and full-term plan with qualifying licence, lodging and other lease compliance. -/
def smallWaterRenewalApplicationCompliant
    (appliedUsingMinisterialForm filedByPrecedingDecemberFirst actionPlanForRenewalTerm qualifyingOutfitterLicenceAtRenewal ownedListedLodging sameRegion otherSmallWaterLeasesAndLawCompliedWith : Prop) (distanceMetres : Nat) : Prop :=
  appliedUsingMinisterialForm ∧ filedByPrecedingDecemberFirst ∧ actionPlanForRenewalTerm ∧ smallWaterApplicantEligible qualifyingOutfitterLicenceAtRenewal ownedListedLodging sameRegion otherSmallWaterLeasesAndLawCompliedWith distanceMetres

/-- Section 14. Ordinary transfer applicant must have sent all qualifying annual reports. -/
def ordinaryTransferApplicationAvailable
    (currentLessee allAnnualActivityReportsSentUnderOutfitterRegulation : Prop) : Prop :=
  currentLessee ∧ allAnnualActivityReportsSentUnderOutfitterRegulation

/-- Section 15. Joint concurrent licence filing with form, sale promise, map and examination fee. -/
def ordinaryTransferFilingCompliant
    (jointMinisterialFiling simultaneousOutfitterLicenceTransferApplication requiredForm promiseOfSaleIncludesStructures qualifyingLodgingMap feesPaid : Prop) : Prop :=
  jointMinisterialFiling ∧ simultaneousOutfitterLicenceTransferApplication ∧ requiredForm ∧ promiseOfSaleIncludesStructures ∧ qualifyingLodgingMap ∧ feesPaid

/-- Section 16. Minister notifies applicants after acceptance and transfers lease rights/obligations on specified ownership evidence. -/
def ordinaryTransferCompletionGate
    (ministerAccepted notifiedApplicants ownershipTransferActCopyIncludesBuildingsAndStructures : Prop) : Prop :=
  ministerAccepted ∧ notifiedApplicants ∧ ownershipTransferActCopyIncludesBuildingsAndStructures

/-- Section 17. Small-water transfer application requires current lessee and all reports. -/
def smallWaterTransferApplicationAvailable
    (smallWaterLease currentLessee allAnnualActivityReportsSentUnderOutfitterRegulation : Prop) : Prop :=
  smallWaterLease ∧ ordinaryTransferApplicationAvailable currentLessee allAnnualActivityReportsSentUnderOutfitterRegulation

/-- Section 18. Small-water transferee needs qualifying licence, listed lodging in same region within ten kilometres, and compliance. -/
def smallWaterTransfereeEligible
    (qualifyingLicence ownsListedLodging sameRegion otherSmallWaterLeasesAndLawCompliedWith : Prop) (distanceMetres : Nat) : Prop :=
  smallWaterApplicantEligible qualifyingLicence ownsListedLodging sameRegion otherSmallWaterLeasesAndLawCompliedWith distanceMetres

/-- Section 19. Joint application on prescribed form with examination fee. -/
def smallWaterTransferFilingCompliant
    (jointMinisterialFiling requiredForm prescribedExaminationFeesPaid : Prop) : Prop :=
  jointMinisterialFiling ∧ requiredForm ∧ prescribedExaminationFeesPaid

/-- Section 20. Transfers lease rights and obligations after acceptance, notice and proof of ownership transfer. -/
def smallWaterTransferCompletionGate
    (ministerAccepted notifiedApplicants ownershipTransferActCopyReceived : Prop) : Prop :=
  ministerAccepted ∧ notifiedApplicants ∧ ownershipTransferActCopyReceived

/-- Section 21. Death route for asset acquirer with concurrent licence application. -/
def deathTransferApplicationAvailable
    (acquiredOutfittingAssetsAfterLesseesDeath leaseCoversOutfittingActivities simultaneousSection12LicenceApplication : Prop) : Prop :=
  acquiredOutfittingAssetsAfterLesseesDeath ∧ leaseCoversOutfittingActivities ∧ simultaneousSection12LicenceApplication

/-- Section 22. Bankruptcy asset acquisition and concurrent licence transfer within sixty days after sale. -/
def bankruptcyTransferApplicationAvailable
    (acquiredOutfittingAssetsAfterLesseesBankruptcy leaseCoversActivities simultaneousAssociatedLicenceTransferApplication : Prop) (daysAfterSale : Nat) : Prop :=
  acquiredOutfittingAssetsAfterLesseesBankruptcy ∧ leaseCoversActivities ∧ simultaneousAssociatedLicenceTransferApplication ∧ daysAfterSale ≤ 60

/-- Section 23. Hypothec exercise route and concurrent application within sixty days of sale or taking. -/
def hypothecTransferApplicationAvailable
    (saleOrTakingInPaymentInExerciseOfHypothec acquiredAssetsOrHypothecaryCreditor leaseCoversActivities simultaneousAssociatedLicenceTransferApplication : Prop) (daysAfterSaleOrTaking : Nat) : Prop :=
  saleOrTakingInPaymentInExerciseOfHypothec ∧ acquiredAssetsOrHypothecaryCreditor ∧ leaseCoversActivities ∧ simultaneousAssociatedLicenceTransferApplication ∧ daysAfterSaleOrTaking ≤ 60

/-- Section 24. Bankruptcy or hypothec transfer of small-water lease subject to section 18 transferee eligibility. -/
def smallWaterSpecialTransferCompliant
    (smallWaterLease transferUnder22Or23 section18ConditionsMet : Prop) : Prop :=
   (smallWaterLease ∧ transferUnder22Or23) → section18ConditionsMet

/-- Section 3. A lease takes effect on the first April 1 following all signatures.
Dates use valid, chronological YYYYMMDD encoding. -/
def leaseEffectiveDate (lastPartySignatureDate : Nat) : Nat :=
  let currentAprilFirst := lastPartySignatureDate / 10000 * 10000 + 401
  if lastPartySignatureDate < currentAprilFirst then currentAprilFirst else currentAprilFirst + 10000

/-- Section 4. Salmon rent is determined by Schedule I. -/
def salmonRentCompliant (scheduleOneFormulaApplied : Prop) : Prop :=
  scheduleOneFormulaApplied

/-- Section 15. At least one lodging map at a scale of 1:20,000 or more precise. -/
def lodgingMapCompliant (denominator : Nat) (mapsLodgingWithinLeasedTerritory : Prop) : Prop :=
  0 < denominator ∧ denominator ≤ 20000 ∧ mapsLodgingWithinLeasedTerritory

end QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseAdministration
