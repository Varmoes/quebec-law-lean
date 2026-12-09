import QuebecLaw.CourtsOfJustice.InquiryReportingAndFinalProvisions

namespace QuebecLaw.CourtsOfJustice.InquiryReportingAndFinalProvisions

example : ¬ inquiryReportDelivered True True True False := by
  unfold inquiryReportDelivered
  decide

example : suspensionDaysForOutcome .recommendCourtApplication = some 30 := rfl
example : suspensionDaysForOutcome .reprimand = none := rfl

example : ¬ courtApplicationSuspends True True := by
  unfold courtApplicationSuspends
  decide

example : councilFiscalYearEnd = (3, 31) := rfl

example : councilAuditRequired False True := by
  unfold councilAuditRequired
  decide

example : councilFundingSource true = .consolidatedRevenueFund := rfl
example : councilFundingSource false = .annualAssemblyAppropriations := rfl

example : ¬ consultationCompleted True True False := by
  unfold consultationCompleted
  decide

example : ¬ screeningStaffAuthorized True True False := by
  unfold screeningStaffAuthorized
  decide

example : interiorScreeningGrounds True False :=
  entryExemptionDoesNotDisplaceInteriorGrounds True True False ⟨trivial, Or.inl trivial⟩

example : ¬ securityNoticeCompliant True True True False := by
  unfold securityNoticeCompliant
  decide

example : administeringMinister = .justice := rfl

end QuebecLaw.CourtsOfJustice.InquiryReportingAndFinalProvisions
