import Std

namespace QuebecLaw.Derivatives.CustomerCollateralReportingAmendment

inductive CalendarReportingPeriod where
  | calendarMonth | calendarQuarter
  deriving DecidableEq

/-- The text enacted by M.O. I-14.01-2022-10 or the original text it amended.
Select the legally applicable text for the particular report. -/
inductive ApplicableText where
  | original2017 | asAmended2022
  deriving DecidableEq

/-- Amending section 1 changes the section 43 reporting interval. -/
def section43ReportingInterval : ApplicableText → CalendarReportingPeriod
  | .original2017 => .calendarMonth
  | .asAmended2022 => .calendarQuarter

/-- Amending section 2 changes footnote 13 to the same period. -/
def formF3Footnote13ReportingPeriod : ApplicableText → CalendarReportingPeriod
  | .original2017 => .calendarMonth
  | .asAmended2022 => .calendarQuarter

/-- The July amendment preserves section 43's requirement for electronic
delivery of the completed form to the applicable recipient within ten
business days after the end of the applicable reporting period. The business
day calculation, period boundary, and applicable recipient are inputs. -/
def section43ReportComplies (text : ApplicableText) (reportedPeriod : CalendarReportingPeriod)
    (businessDaysAfterPeriodEnd : Nat)
    (reportCoversRequiredPeriod completedForm electronicallyDeliveredToApplicableRecipient :
      Prop) : Prop :=
  reportedPeriod = section43ReportingInterval text ∧ reportCoversRequiredPeriod ∧
    completedForm ∧ electronicallyDeliveredToApplicableRecipient ∧ businessDaysAfterPeriodEnd ≤ 10

/-- Amending section 3. Use valid Gregorian dates encoded as YYYYMMDD.
Commencement alone does not determine transitional treatment of a report. -/
def amendmentCommencement : Nat := 20220726

def amendmentCommencedBy (date : Nat) : Bool :=
  decide (amendmentCommencement ≤ date)

end QuebecLaw.Derivatives.CustomerCollateralReportingAmendment
