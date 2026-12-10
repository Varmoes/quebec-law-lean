namespace QuebecLaw.ForestryArchive

/-- One repeal schedule per paired consolidation. The S-12 schedule contains two clauses. -/
inductive RepealSchedule where
  | timberDriving | privateForestryCredit | forestryCredit | landsAndForests | forestEngineers
  | forestryMeritFormer | forestryMerit | forestrySchools | forestResources | forestryCorporation
  | pulpwoodPrice | farmForestryLoanInsurance

/-- C-78 preserves only a part of section 49. Identifying that part requires the source text. -/
def RepealSchedule.repealsSection (schedule : RepealSchedule) (sectionNumber : Nat)
    (fallsInPreservedPartOfForestryCreditSection49 : Prop) : Prop :=
  match schedule with
  | .timberDriving => sectionNumber ≠ 66 ∧ sectionNumber ≠ 67
  | .privateForestryCredit => sectionNumber ≠ 72
  | .forestryCredit =>
    sectionNumber ≠ 54 ∧
      (sectionNumber = 49 → ¬ fallsInPreservedPartOfForestryCreditSection49)
  | .forestryMerit => sectionNumber ≠ 14
  | .forestryCorporation => (sectionNumber < 30 ∨ 34 < sectionNumber) ∧ sectionNumber ≠ 36
  | .landsAndForests | .forestEngineers | .forestryMeritFormer | .forestrySchools
  | .forestResources | .pulpwoodPrice | .farmForestryLoanInsurance => True

/-- The edition of the predecessor law and the commencement of the consolidation
    named by the schedule are independently verified. -/
def repealScheduleApplies (schedule : RepealSchedule) (sectionNumber : Nat)
    (verifiedScheduleApplies coveredPredecessorVersionAndProvision consolidationInForce
      fallsInPreservedPartOfForestryCreditSection49 : Prop) : Prop :=
  verifiedScheduleApplies ∧ coveredPredecessorVersionAndProvision ∧ consolidationInForce ∧
    schedule.repealsSection sectionNumber fallsInPreservedPartOfForestryCreditSection49

/-- The second clause of the S-12 schedule concerns the version of section 11a
    in force on November 1, 1980 and the commencement of that consolidation update. -/
def forestryCorporationSection11aRepealed
    (verifiedScheduleApplies concernsNamedVersion updatedConsolidationInForce : Prop) : Prop :=
  verifiedScheduleApplies ∧ concernsNamedVersion ∧ updatedConsolidationInForce

/-- C-42 Form 1. The form specifies $20 shares and a stock subscription summary.
    Names, addresses, signatures, dates and descriptions are verified content facts. -/
def timberDrivingMemorandumCoreComplies
    (verifiedFormApplies companyMeetingAndWorkDetails firstDirectorsNamed
      subscriptionDetailsAndAssentRecorded : Prop)
    (totalCapitalDollars totalShares sharePriceDollars : Nat) : Prop :=
  verifiedFormApplies ∧ companyMeetingAndWorkDetails ∧ firstDirectorsNamed ∧
    subscriptionDetailsAndAssentRecorded ∧ sharePriceDollars = 20 ∧
    totalCapitalDollars = totalShares * sharePriceDollars

end QuebecLaw.ForestryArchive
