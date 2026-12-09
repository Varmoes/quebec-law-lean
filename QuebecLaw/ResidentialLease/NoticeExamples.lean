import QuebecLaw.ResidentialLease.NoticeDates
import QuebecLaw.ResidentialLease.NoticeContent
import QuebecLaw.ResidentialLease.RenewalResponse
import QuebecLaw.ResidentialLease.RentFixingRestriction
import QuebecLaw.ResidentialLease.SeniorsConversionLease
import QuebecLaw.ResidentialLease.RenewalAndNonRenewal
import QuebecLaw.ResidentialLease.OccupancyAndSuccession
import QuebecLaw.ResidentialLease.SubleaseOccupancy
import QuebecLaw.ResidentialLease.RentFixingApplications
import QuebecLaw.ResidentialLease.RentDetermination
import QuebecLaw.ResidentialLease.RepossessionGrounds
import QuebecLaw.ResidentialLease.RepossessionProcedure
import QuebecLaw.ResidentialLease.RepossessionConsequences
import QuebecLaw.ResidentialLease.LeaseResiliation
import QuebecLaw.ResidentialLease.AdditionalResiliationExamples
import QuebecLaw.ResidentialLease.DepartureAfterLeaseExamples
import QuebecLaw.ResidentialLease.StudentHousingExamples
import QuebecLaw.ResidentialLease.LowRentalEligibilityExamples
import QuebecLaw.ResidentialLease.LowRentalContinuationExamples
import QuebecLaw.ResidentialLease.LowRentalLeaseChangesExamples
import QuebecLaw.ResidentialLease.MobileHomeSiteLeaseExamples
import QuebecLaw.ResidentialLease.SpecialDwellingProvisionsExamples
import QuebecLaw.ResidentialLease.DwellingAssignmentExamples
import QuebecLaw.ResidentialLease.LeaseApplicationExamples
import QuebecLaw.ResidentialLease.DwellingLeaseTermsExamples
import QuebecLaw.ResidentialLease.DwellingRentExamples
import QuebecLaw.ResidentialLease.DwellingConditionExamples
import QuebecLaw.ResidentialLease.DwellingConditionRemediesExamples
import QuebecLaw.ResidentialLease.MajorDwellingWorkExamples
import QuebecLaw.ResidentialLease.MajorWorkProceedingsExamples
import QuebecLaw.ResidentialLease.DwellingAccessExamples
import QuebecLaw.ResidentialLease.CoreOccupancyRightExamples

namespace QuebecLaw.ResidentialLease

example : noticeWindow ⟨some false, some .fixedAtLeastTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .calendarMonths, 3, 6⟩ := rfl

example : noticeWindow ⟨some false, some .fixedUnderTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .calendarMonths, 1, 2⟩ := rfl

example : noticeWindow ⟨some false, some .indeterminate⟩ =
    .ok ⟨.proposedModification, .calendarMonths, 1, 2⟩ := rfl

example : noticeWindow ⟨some true, some .fixedAtLeastTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .days, 10, 20⟩ := rfl

example : noticeWindow ⟨some true, some .fixedUnderTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .days, 10, 20⟩ := rfl

example : noticeWindow ⟨some true, some .indeterminate⟩ =
    .ok ⟨.proposedModification, .days, 10, 20⟩ := rfl

example : noticeWindow ⟨none, some .fixedAtLeastTwelveMonths⟩ =
    .error .whetherRoomLease := rfl

example : noticeWindow ⟨some true, none⟩ = .error .leaseTerm := rfl

private def roomWindow : NoticeWindow := ⟨.leaseExpiry, .days, 10, 20⟩

example : roomWindow.contains 9 = false := by decide
example : roomWindow.contains 10 = true := by decide
example : roomWindow.contains 20 = true := by decide
example : roomWindow.contains 21 = false := by decide
example : roomWindow.contains (-1) = false := by decide

open Std.Time

private def shortLeaseWindow : NoticeWindow := ⟨.leaseExpiry, .calendarMonths, 1, 2⟩

example : shortLeaseWindow.datesWithMonthClipping (.ofYearMonthDayClip 2024 3 31) =
    ⟨.ofYearMonthDayClip 2024 1 31, .ofYearMonthDayClip 2024 2 29⟩ := by decide

example : shortLeaseWindow.datesWithMonthClipping (.ofYearMonthDayClip 2025 3 31) =
    ⟨.ofYearMonthDayClip 2025 1 31, .ofYearMonthDayClip 2025 2 28⟩ := by decide

example : shortLeaseWindow.datesWithMonthClipping (.ofYearMonthDayClip 2025 1 31) =
    ⟨.ofYearMonthDayClip 2024 11 30, .ofYearMonthDayClip 2024 12 31⟩ := by decide

private def roomDates := roomWindow.datesWithMonthClipping (.ofYearMonthDayClip 2025 1 8)

example : roomDates =
    ⟨.ofYearMonthDayClip 2024 12 19, .ofYearMonthDayClip 2024 12 29⟩ := by decide

example : roomDates.contains (.ofYearMonthDayClip 2024 12 18) = false := by decide
example : roomDates.contains (.ofYearMonthDayClip 2024 12 19) = true := by decide
example : roomDates.contains (.ofYearMonthDayClip 2024 12 29) = true := by decide
example : roomDates.contains (.ofYearMonthDayClip 2024 12 30) = false := by decide

example : noticeDatesWithMonthClipping ⟨some true, some .indeterminate⟩
    ⟨some (.ofYearMonthDayClip 2025 9 1), some (.ofYearMonthDayClip 2025 1 8)⟩ =
    .ok roomDates := rfl

example : noticeDatesWithMonthClipping ⟨some true, some .indeterminate⟩
    ⟨some (.ofYearMonthDayClip 2025 9 1), none⟩ =
    .error (.missingAnchorDate .proposedModification) := rfl

example : noticeDatesWithMonthClipping ⟨none, some .indeterminate⟩ ⟨none, none⟩ =
    .error (.missingLeaseFact .whetherRoomLease) := rfl

private def noticeContent : NoticeContentFacts where
  informsOfArticle1945 := true
  informsOfArticle1947 := true
  containsPrescribedParticulars := true
  proposesTermChange := false
  statesProposedTerm := false
  proposesRentIncrease := false
  rentIncreaseExpression := none
  rentFixingOrReviewAlreadyFiled := false

example : noticeContent.checkArticle1943 = true := by decide

example : ({ noticeContent with informsOfArticle1945 := false }).checkArticle1943 =
    false := by decide

example : ({ noticeContent with informsOfArticle1947 := false }).checkArticle1943 =
    false := by decide

example : ({ noticeContent with containsPrescribedParticulars := false }).checkArticle1943 =
    false := by decide

example : ({ noticeContent with proposesTermChange := true }).checkArticle1943 =
    false := by decide

example : ({ noticeContent with proposesTermChange := true, statesProposedTerm := true }).checkArticle1943 = true := by decide

private def rentIncrease := { noticeContent with proposesRentIncrease := true }

example : rentIncrease.checkArticle1943 = false := by decide

example : ({ rentIncrease with rentIncreaseExpression := some .newRentInDollars }).checkArticle1943 = true := by decide

example : ({ rentIncrease with rentIncreaseExpression := some .increaseInDollars }).checkArticle1943 = true := by decide

example : ({ rentIncrease with rentIncreaseExpression := some .percentageOfCurrentRent }).checkArticle1943 = true := by decide

private def courtPercentage := { rentIncrease with rentIncreaseExpression := some .percentageOfRentToBeDetermined }

example : courtPercentage.checkArticle1943 = false := by decide

example : ({ courtPercentage with rentFixingOrReviewAlreadyFiled := true }).checkArticle1943 =
    true := by decide

example : article1945Effect .none none = .deemedAgreementToProposedRenewal := rfl
example : article1945Effect .willVacate none = .lesseeWillVacate := rfl
example : article1945Effect .objects (some false) = .objection := rfl
example : article1945Effect .objects (some true) = .mustVacateAtTermination := rfl
example : article1945Effect .objects none = .needsArticle1955Assessment := rfl

example : article1947ObjectionEffect false false = .filingWindowOpen := rfl
example : article1947ObjectionEffect false true = .renewedOnSameConditions := rfl
example : article1947ObjectionEffect true false = .timelyApplicationFiled := rfl
example : article1947ObjectionEffect true true = .timelyApplicationFiled := rfl

private def cooperative : RentFixingRestrictionFacts where
  leasedByHousingCooperative := true
  qualifyingBuildingWithinFiveYears := false
  restrictedTermsSetOutInLease := true
  maximumRentIndicatedForFiveYears := false
  seniorsDwellingConversion := ⟨false, false, true⟩

example : cooperative.lessorMayInvoke = true := by decide

private def cooperativeWithoutDisclosure :=
  { cooperative with restrictedTermsSetOutInLease := false }

example : cooperativeWithoutDisclosure.restrictedDwelling = true := by decide
example : cooperativeWithoutDisclosure.lessorMayInvoke = false := by decide

private def qualifyingBuilding :=
  { cooperative with
    leasedByHousingCooperative := false
    qualifyingBuildingWithinFiveYears := true }

example : qualifyingBuilding.restrictedDwelling = true := by decide
example : qualifyingBuilding.lessorMayInvoke = false := by decide

private def qualifyingBuildingWithMaximum :=
  { qualifyingBuilding with maximumRentIndicatedForFiveYears := true }

example : qualifyingBuildingWithMaximum.lessorMayInvoke = true := by decide

private def convertedSeniorsDwelling :=
  { qualifyingBuildingWithMaximum with seniorsDwellingConversion := ⟨true, true, true⟩ }

example : convertedSeniorsDwelling.restrictedDwelling = false := by decide
example : convertedSeniorsDwelling.lessorMayInvoke = false := by decide

private def ceasedDwellingUse : SeniorsDwellingConversion := ⟨true, true, false⟩

example : ceasedDwellingUse.isArticle1955_1Conversion = false := by decide

example : article1955_1AppliesToLease ⟨true, true, true⟩ true = true := by decide
example : article1955_1AppliesToLease ⟨true, true, true⟩ false = false := by decide
example : article1955_1AppliesToLease ⟨true, true, false⟩ true = false := by decide

private def conversionRent : ConversionRentFacts := ⟨100000, [10000, 5000], 2000⟩

example : conversionRent.matchesRequiredRent 87000 = true := by decide
example : conversionRent.matchesRequiredRent 85000 = false := by decide
example : ({ conversionRent with permittedAdjustmentInCents := -2000 }).matchesRequiredRent
    83000 = true := by decide

private def conversionNotice : ConversionNoticeFacts := ⟨true, true, true, true⟩

example : conversionNotice.checkArticle1955_1 = true := by decide
example : ({ conversionNotice with givenToNewLesseeAtLeaseConclusion := false }).checkArticle1955_1 =
    false := by decide
example : ({ conversionNotice with statesCostOfEachDiscontinuedBenefit := false }).checkArticle1955_1 =
    false := by decide

example : article1955_1ApplicationPeriod .receivedWithoutMisrepresentation =
    ⟨.leaseConclusion, 1⟩ := rfl
example : article1955_1ApplicationPeriod .notReceived = ⟨.leaseBeginning, 2⟩ := rfl
example : article1955_1ApplicationPeriod .receivedWithMisrepresentation =
    ⟨.awarenessOfMisrepresentation, 2⟩ := rfl

example : article1941RenewalTerm .atMostTwelveMonths false = .sameTerm := rfl
example : article1941RenewalTerm .overTwelveMonths false = .twelveMonths := rfl
example : article1941RenewalTerm .overTwelveMonths true = .agreedTerm := rfl
example : article1941RenewalTerm .atMostTwelveMonths true = .agreedTerm := rfl

example : (SubleaseNonRenewalFacts.mk true true true).checkArticle1944 = true := by decide
example : (SubleaseNonRenewalFacts.mk false true true).checkArticle1944 = false := by decide
example : (SubleaseNonRenewalFacts.mk true false true).checkArticle1944 = false := by decide
example : (SubleaseNonRenewalFacts.mk true true false).checkArticle1944 = false := by decide

example : article1946Effect .fixedAtLeastTwelveMonths false true = some .fixedTermNonRenewal :=
  rfl
example : article1946Effect .fixedUnderTwelveMonths false true = some .fixedTermNonRenewal := rfl
example : article1946Effect .indeterminate false true = some .indeterminateTermResiliation := rfl
example : article1946Effect .indeterminate true true = none := rfl
example : article1946Effect .indeterminate false false = none := rfl

example : (DeceasedLesseeNonRenewalFacts.mk true false true false).checkArticle1944 =
    true := by decide
example : (DeceasedLesseeNonRenewalFacts.mk true false false true).checkArticle1944 =
    true := by decide
example : (DeceasedLesseeNonRenewalFacts.mk true false false false).checkArticle1944 =
    false := by decide
example : (DeceasedLesseeNonRenewalFacts.mk true true true true).checkArticle1944 =
    false := by decide
example : (DeceasedLesseeNonRenewalFacts.mk false false true true).checkArticle1944 =
    false := by decide

example : article1947SubleaseFilingEffect true true true true =
    some .timelyApplicationFiled := rfl
example : article1947SubleaseFilingEffect true true false false = some .filingWindowOpen := rfl
example : article1947SubleaseFilingEffect true true false true =
    some .renewedOnSameConditions := rfl
example : article1947SubleaseFilingEffect false true false true = none := rfl
example : article1947SubleaseFilingEffect true false false true = none := rfl

example : article1947LateDismissalEffect true true =
    some .renewedWithOneMonthFromFinalJudgmentToSeekNewRent := rfl
example : article1947LateDismissalEffect true false = none := rfl
example : article1947LateDismissalEffect false true = none := rfl

example : article1938OccupancyAfterCohabitation .parentalUnionSpouse false true true =
    true := rfl
example : article1938OccupancyAfterCohabitation .deFactoSpouse true true true = true := rfl
example : article1938OccupancyAfterCohabitation .relative false true true = false := rfl
example : article1938OccupancyAfterCohabitation .other true true true = false := rfl
example : article1938OccupancyAfterCohabitation .marriedSpouse false false true = false := rfl
example : article1938OccupancyAfterCohabitation .civilUnionSpouse false true false = false := rfl

example : article1938OccupancyAfterDeath true true true = true := rfl
example : article1938OccupancyAfterDeath true true false = false := rfl
example : article1938OccupancyAfterDeath false true true = false := rfl

example : successionResiliationPeriod .liquidator true .noCoResidentAtDeath =
    some ⟨.death, 6, 2⟩ := rfl
example : successionResiliationPeriod .heir false .didNotExerciseByDeadline =
    some ⟨.expiryOfCoResidentExercisePeriod, 1, 1⟩ := rfl
example : successionResiliationPeriod .heir true .noCoResidentAtDeath = none := rfl
example : successionResiliationPeriod .liquidator true .occupancyRightExercised = none := rfl

example : article1939EarlyResiliation true false = true := rfl
example : article1939EarlyResiliation false true = true := rfl
example : article1939EarlyResiliation false false = false := rfl

example : (PersonalServiceCharge.mk 5000 true).payableInCents = 5000 := rfl
example : (PersonalServiceCharge.mk 5000 false).payableInCents = 0 := rfl

example : article1940SublesseeMayMaintainOccupancy = false := rfl

example : article1940SubleaseEnd (.ofYearMonthDayClip 2025 7 30)
    (.ofYearMonthDayClip 2025 6 30) = .ofYearMonthDayClip 2025 6 30 := by decide
example : article1940SubleaseEnd (.ofYearMonthDayClip 2025 5 30)
    (.ofYearMonthDayClip 2025 6 30) = .ofYearMonthDayClip 2025 5 30 := by decide

example : article1940MustVacate true .sublessor false 9 = false := by decide
example : article1940MustVacate true .sublessor false 10 = true := by decide
example : article1940MustVacate true .principalLessor false 10 = false := by decide
example : article1940MustVacate true .principalLessor true 10 = true := by decide
example : article1940MustVacate false .principalLessor true 10 = false := by decide

example : article1948ContestEffect false false = .filingWindowOpen := rfl
example : article1948ContestEffect true true = .timelyContestFiled := rfl
example : article1948ContestEffect false true = .deemedAgreementToTermination := rfl
example : article1948LateGrantRenewal true true = true := rfl
example : article1948LateGrantRenewal true false = false := rfl
example : article1948LateGrantRenewal false true = false := rfl

example : article1949MayContestAdjustment true true = true := rfl
example : article1949MayContestAdjustment false true = false := rfl
example : article1949MayContestAdjustment true false = false := rfl

example : article1950MayApply 90000 89999 false = true := by decide
example : article1950MayApply 90000 90000 false = false := by decide
example : article1950MayApply 90000 89999 true = false := by decide

example : article1950ApplicationPeriod .accurateNoticeAtConclusion =
    .tenDaysAfterConclusion := rfl
example : article1950ApplicationPeriod .noNoticeAtConclusion =
    .twoMonthsAfterBeginning := rfl
example : article1950ApplicationPeriod .noticeWithMisrepresentation =
    .twoMonthsAfterAwarenessOfMisrepresentation := rfl

example : PriorRentApplicant.newLessee.mayApplyUnderArticle1950 90000 80000 false =
    true := by decide
example : PriorRentApplicant.sublessee.mayApplyUnderArticle1950 90000 80000 false =
    true := by decide
example : PriorRentApplicant.lesseeByStatutoryContinuation.mayApplyUnderArticle1950
    90000 80000 false = false := rfl

example : article1952CheckCourtDuty true true true = true := by decide
example : article1952CheckCourtDuty true true false = false := by decide
example : article1952CheckCourtDuty true false true = false := by decide

example : article1953StandardsDutySatisfied true true := by decide
example : ¬article1953StandardsDutySatisfied true false := by decide

example : CourtFixedRentTerm.renewedLeaseTerm.checkArticle1953 = true := rfl
example : (CourtFixedRentTerm.courtSelectedWholeMonths 12).checkArticle1953 = true := by decide
example : (CourtFixedRentTerm.courtSelectedWholeMonths 13).checkArticle1953 = false := by decide
example : article1953MaySpreadArrears true 12 12 = true := by decide
example : article1953MaySpreadArrears true 13 12 = false := by decide
example : article1953MaySpreadArrears false 12 12 = false := by decide

example : article1954RentTerm false = .leaseTerm := rfl
example : article1954RentTerm true = .leaseTermWithAnnualApplication := rfl

example : article1956RequiresSpecificProcedure true = true := rfl
example : article1956RequiresSpecificProcedure false = false := rfl

example : article1957MeetsBeneficiaryRequirement false .lessor = false := rfl
example : article1957MeetsBeneficiaryRequirement true .firstDegreeDescendant = true := rfl
example : article1957MeetsBeneficiaryRequirement true (.otherRelativeOrConnectedPerson false) =
    false := rfl
example : article1957MeetsBeneficiaryRequirement true (.spouseAfterQualifyingSeparation true) =
    true := rfl

example : RepossessionOwnership.otherUndividedShare.satisfiesArticle1958 = false := rfl
example : RepossessionOwnership.undividedShareWithSpouseAsOnlyOtherOwner.satisfiesArticle1958 =
    true := rfl

example : EvictionPurpose.subdivision.isArticle1959Ground = true := rfl
example : EvictionPurpose.substantialEnlargement.isArticle1959Ground = true := rfl
example : EvictionPurpose.changeOfDestination.isArticle1959Ground = true := rfl
example : EvictionPurpose.other.isArticle1959Ground = false := rfl

private def seniorAtThreshold : SeniorOccupantFacts := ⟨65, 10, 50000, 40000⟩
private def youngerOccupant := { seniorAtThreshold with ageInCompletedYears := 64 }

example : seniorAtThreshold.protectedUnderArticle1959_1 = true := by decide
example : ({ seniorAtThreshold with income := 50001 }).protectedUnderArticle1959_1 =
    false := by decide
example : ({ seniorAtThreshold with occupancyInCompletedYears := 9 }).protectedUnderArticle1959_1 =
    false := by decide
example : article1959_1Bars .eviction youngerOccupant none = false := by decide
example : article1959_1Bars .eviction youngerOccupant (some seniorAtThreshold) = true := by decide
example : article1959_1Bars (.repossessForLessor 65) seniorAtThreshold none = false := by decide
example : article1959_1Bars (.repossessForLessor 64) seniorAtThreshold none = true := by decide
example : article1959_1Bars (.repossessForBeneficiary 65 64 false) seniorAtThreshold none =
    false := by decide
example : article1959_1Bars (.repossessForBeneficiary 64 65 true) seniorAtThreshold none =
    false := by decide
example : article1959_1Bars (.repossessForBeneficiary 64 65 false) seniorAtThreshold none =
    true := by decide

example : article1960NoticePeriod .fixedUpToSixMonths = ⟨.leaseExpiry, 1⟩ := rfl
example : article1960NoticePeriod .fixedOverSixMonths = ⟨.leaseExpiry, 6⟩ := rfl
example : article1960NoticePeriod .indeterminate = ⟨.proposedRepossessionOrEviction, 6⟩ := rfl

example : (Article1961NoticeFacts.mk true true (.repossession true true)).checkContent =
    true := by decide
example : (Article1961NoticeFacts.mk true false (.repossession true true)).checkContent =
    false := by decide
example : (Article1961NoticeFacts.mk true true (.eviction true false false false)).checkContent =
    true := by decide
example : (Article1961NoticeFacts.mk true true (.eviction true true true false)).checkContent =
    false := by decide
example : (Article1961NoticeFacts.mk true true (.eviction true true true true)).checkContent =
    true := by decide
example : article1961MayPostpone true false = false := rfl
example : article1961MayPostpone true true = true := rfl

example : article1962Effect .accepts true = .accepted := rfl
example : article1962Effect .refuses false = .refused := rfl
example : article1962Effect .none false = .awaitingResponse := rfl
example : article1962Effect .none true = .deemedRefusal := rfl

private def genuineTimelyApplication : Article1963ApplicationFacts := ⟨true, true, true⟩

example : genuineTimelyApplication.checkConditions .repossession = true := by decide
example : genuineTimelyApplication.checkConditions (.eviction false) = false := by decide
example : genuineTimelyApplication.checkConditions (.eviction true) = true := by decide
example : Article1963ApplicationFacts.checkConditions
    { genuineTimelyApplication with applicationWithinOneMonthOfRefusal := false } .repossession =
    false := by decide
example : genuineTimelyApplication.mayProceedAfterRefusal .repossession false =
    false := by decide
example : genuineTimelyApplication.mayProceedAfterRefusal .repossession true =
    true := by decide

private def qualifyingAlternativeDwelling : AlternativeDwellingFacts :=
  ⟨true, true, true, true, true⟩

example : article1964BarsRepossession false [qualifyingAlternativeDwelling] = true := by decide
example : article1964BarsRepossession true [qualifyingAlternativeDwelling] = false := by decide
example : article1964BarsRepossession false
    [{ qualifyingAlternativeDwelling with equivalentRent := false }] = false := by decide

private def compliantConversionOffer : ConversionEvictionOfferFacts :=
  ⟨true, true, true, true, true⟩

example : compliantConversionOffer.checkArticle1959_2 .accepted true = false := by decide
example : compliantConversionOffer.checkArticle1959_2 .refused false = true := by decide
example : compliantConversionOffer.checkArticle1959_2 .none false = false := by decide
example : compliantConversionOffer.checkArticle1959_2 .none true = true := by decide
example : ConversionEvictionOfferFacts.checkArticle1959_2
    { compliantConversionOffer with replacementRentCompliesWithArticle1955_1 := false }
    .refused true = false := by decide
example : article1959_2MayChallengeReplacementLease true true = true := rfl
example : article1959_2MayChallengeReplacementLease true false = false := rfl

example : article1965IndemnityMonths 2 = 3 := by decide
example : article1965IndemnityMonths 3 = 3 := by decide
example : article1965IndemnityMonths 24 = 24 := by decide
example : article1965IndemnityMonths 25 = 24 := by decide
example : article1965IndemnityInCents 80000 10 = 800000 := by decide

example : article1965IndemnityPaymentTime false = .leaseExpiry := rfl
example : article1965IndemnityPaymentTime true = .asOrderedByCourt := rfl
example : article1965ReasonableMovingExpensesPayable true = true := rfl
example : article1965ReasonableMovingExpensesPayable false = false := rfl

example : article1967MayImposeConditions true = true := rfl
example : article1967MayAwardRepossessionMovingExpenses false = false := rfl

example : article1968MayRecoverDamages true false = true := rfl
example : article1968MayRecoverDamages true true = false := rfl
example : article1968MayRecoverDamages false false = false := rfl
example : article1968MaySeekPunitiveDamages true = true := rfl
example : article1968MaySeekPunitiveDamages false = false := rfl

example : (Article1969RenewalFacts.missedActionDate true true).rentApplicationAnchor =
    some .dateFixedForRepossessionOrEviction := rfl
example : (Article1969RenewalFacts.missedActionDate true false).rentApplicationAnchor =
    none := rfl
example : (Article1969RenewalFacts.courtRefused true).rentApplicationAnchor =
    some .finalDecision := rfl
example : (Article1969RenewalFacts.courtRefused false).rentApplicationAnchor = none := rfl

example : article1970MayUseForDifferentPurpose false = false := rfl
example : article1970MayUseForDifferentPurpose true = true := rfl
example : article1970RentDutySatisfied true true := by decide
example : ¬article1970RentDutySatisfied true false := by decide

example : article1971RentDelayGround 21 false false = false := by decide
example : article1971RentDelayGround 22 false false = true := by decide
example : article1971RentDelayGround 3 true true = true := by decide
example : article1971RentDelayGround 3 true false = false := by decide

example : article1972MayApply true = true := rfl
example : article1972MayApply false = false := rfl

example : article1973MayAllowTimeToPerform true = false := rfl
example : article1973MayAllowTimeToPerform false = true := rfl
example : article1973ResiliationAfterNoncompliance true true = true := rfl
example : article1973ResiliationAfterNoncompliance false true = false := rfl

example : Article1974Ground.lowRentalHousingAllocated.checkNoticeDocuments true false =
    true := rfl
example : Article1974Ground.seniorPermanentlyAdmittedToQualifyingFacility.checkNoticeDocuments
    true false = false := rfl
example : Article1974Ground.seniorPermanentlyAdmittedToQualifyingFacility.checkNoticeDocuments
    true true = true := rfl

example : lesseeResiliationNoticeMonths .fixedAtLeastTwelveMonths = 2 := rfl
example : lesseeResiliationNoticeMonths .fixedUnderTwelveMonths = 1 := rfl
example : lesseeResiliationNoticeMonths .indeterminate = 1 := rfl
example : lesseeResiliationMayTakeEffectEarlier false true = true := rfl
example : lesseeResiliationMayTakeEffectEarlier false false = false := rfl

example : (Article1974_1ResiliationFacts.mk (some .spousal) true true).checkRequirements =
    true := rfl
example : (Article1974_1ResiliationFacts.mk (some .sexual) true false).checkRequirements =
    false := rfl
example : Article1974_1ResiliationFacts.checkRequirements
    ⟨some .againstChildLivingInDwelling, false, true⟩ = false := by decide
example : (Article1974_1ResiliationFacts.mk none true true).checkRequirements = false := rfl

example : personalServiceChargeBeforeDeparture 4500 false = 0 := rfl
example : personalServiceChargeBeforeDeparture 4500 true = 4500 := rfl

end QuebecLaw.ResidentialLease
