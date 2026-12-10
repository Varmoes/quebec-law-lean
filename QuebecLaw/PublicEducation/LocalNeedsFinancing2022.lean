import Std.Internal.Rat

namespace QuebecLaw.PublicEducation.LocalNeedsFinancing2022

open Std.Internal (Rat mkRat)

/-- I-13.3, r. 2.4, s. 1. The school year is identified by its starting year. -/
def appliesToLocalNeeds (verifiedApplicableEdition : Prop) (schoolYearStart : Nat) : Prop :=
  verifiedApplicableEdition ∧ schoolYearStart = 2022

/-- Section 2. Indexation of 0.05 percent expressed as a multiplier. -/
def indexationFactor : Rat := mkRat 2001 2000

/-- Section 2. Rates in cents, with the threshold evaluated before choosing the rate. -/
def financingRates (allowableStudents : Rat) : Nat × Nat :=
  (26129400, if allowableStudents < 1000 then 113299 else 87101)

/-- Eligible counts and full-time equivalents, after applying statutory category exclusions. -/
structure EnrolmentCounts where
  preschoolFourShort : Rat
  preschoolFourFull : Rat
  preschoolFive : Rat
  elementary : Rat
  secondary : Rat
  vocational : Rat
  adult : Rat
  studentsWithDisabilities : Rat
  preschoolFiveWelcomeAndFrancization : Rat
  elementaryWelcomeAndFrancization : Rat
  secondaryWelcomeAndFrancization : Rat
  dayCare : Rat
  exclusiveTransport2019 : Rat
  exclusiveTransport2021 : Rat
  publicTransit2019 : Rat
  publicTransit2021 : Rat

private def greater (a b : Rat) : Rat := if a < b then b else a

/-- Sections 3 and 6. Sum the weighted inputs after any applicable substitution of estimates. -/
def weightedStudentCount (counts : EnrolmentCounts) : Rat :=
  counts.preschoolFourShort +
    mkRat 180 100 * (counts.preschoolFourFull + counts.preschoolFive) +
    mkRat 155 100 * counts.elementary + mkRat 240 100 * counts.secondary +
    mkRat 340 100 * counts.vocational + mkRat 240 100 * counts.adult +
    mkRat 640 100 * counts.studentsWithDisabilities +
    mkRat 225 100 * counts.preschoolFiveWelcomeAndFrancization +
    mkRat 240 100 * counts.elementaryWelcomeAndFrancization +
    mkRat 340 100 * counts.secondaryWelcomeAndFrancization +
    mkRat 5 100 * counts.dayCare +
    mkRat 75 100 * greater counts.exclusiveTransport2019 counts.exclusiveTransport2021 +
    mkRat 40 100 * greater counts.publicTransit2019 counts.publicTransit2021

/-- Section 4(2). Convert a part-time student’s hours into a proportion of a full-time load. -/
def partTimeAttendance (actualHours requiredFullTimeHours : Rat) : Option Rat :=
  if requiredFullTimeHours ≤ 0 then none else some (actualHours / requiredFullTimeHours)

/-- Section 4(3). Minimum attendance for a student in a qualifying age and school category. -/
def dayCareAttendance (inQualifyingCategory : Prop) (periodsPerDay daysPerWeek : Nat) : Prop :=
  inQualifyingCategory ∧ 2 ≤ periodsPerDay ∧ 3 ≤ daysPerWeek

/-- Section 5. The prior count includes any applicable earlier population adjustment. -/
def populationDecline (prior current : Rat) : Rat :=
  greater 0 (mkRat 99 100 * prior - current)

/-- Section 5. Combine the nonnegative discrepancies obtained by the first three calculations. -/
def adjustedCount (weightedCount allLevels preschoolFiveAndElementary secondary : Rat) : Rat :=
  weightedCount + allLevels +
    mkRat 37 100 * greater 0 (preschoolFiveAndElementary + secondary - allLevels)

/-- Section 6. Both statutory comparison tests must be met before substituting estimates. -/
def useMinisterialEnrolmentEstimates (exceedsPriorByStatutoryThreshold
    fallsBelowEstimateByStatutoryThreshold : Prop) : Prop :=
  exceedsPriorByStatutoryThreshold ∧ fallsBelowEstimateByStatutoryThreshold

end QuebecLaw.PublicEducation.LocalNeedsFinancing2022
