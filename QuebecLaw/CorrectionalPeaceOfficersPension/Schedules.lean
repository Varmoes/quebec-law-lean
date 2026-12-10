import QuebecLaw.GovernmentEmployeesRetirement.Schedules

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Schedules

open QuebecLaw.GovernmentEmployeesRetirement.Schedules
  (RatePeriod rateOn fundReturnRates externalIndexRates)

 /-- Schedule I caps by age, from 35 or younger through 66 or older. -/
def instalmentAgeBands : List Nat :=
  [32, 31, 30, 30, 29, 28, 27, 27, 26, 25, 25, 24,
    23, 22, 22, 21, 20, 19, 19, 18, 17, 17, 16, 15,
    15, 14, 13, 13, 12, 12, 11, 10]

def instalmentAgeCap (age : Nat) : Option Nat :=
  instalmentAgeBands[min (age - 35) 31]?

/-- Schedule I. Both the age cap and five times the arrears service years apply. -/
def instalmentPeriodAllowed
    (verifiedScheduleApplies : Prop) (age serviceYears paymentYears : Nat) : Prop :=
  verifiedScheduleApplies ∧ ∃ cap, instalmentAgeCap age = some cap ∧
    paymentYears ≤ cap ∧ paymentYears ≤ 5 * serviceYears

/-- Schedule II’s employee contribution fund rates beginning June 1, 2014. -/
def employeeFundRates : List RatePeriod :=
  [⟨20140601, 20150531, 871⟩, ⟨20150601, 20160531, 1162⟩,
    ⟨20160601, 20170531, 1149⟩, ⟨20170601, 20180531, 937⟩,
    ⟨20180601, 20190531, 838⟩, ⟨20190601, 20200531, 692⟩,
    ⟨20200601, 20210531, 826⟩, ⟨20210601, 20220531, 851⟩,
    ⟨20220601, 20230531, 1118⟩, ⟨20230601, 20240531, 456⟩,
    ⟨20240601, 20250531, 348⟩, ⟨20250601, 20260531, 198⟩,
    ⟨20260601, 20270531, 766⟩]

/-- The first forty R-10 records match Part I; Part II uses the plan’s own rates.
    Dates in this lookup must be independently validated. -/
def fundReturnRateOn (date : Nat) : Option Int :=
  if date < 20140601 then rateOn (fundReturnRates.take 40) date
  else rateOn employeeFundRates date

/-- All Schedule III periods match the external-index series published in R-10. -/
def externalIndexRateOn (date : Nat) : Option Int :=
  rateOn externalIndexRates date

/-- Repeal schedule, S.Q. 1987, c. 107 as in force March 1, 1988. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInMarch1988Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInMarch1988Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 266

end QuebecLaw.CorrectionalPeaceOfficersPension.Schedules
