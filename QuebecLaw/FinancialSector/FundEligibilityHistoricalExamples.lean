import QuebecLaw.FinancialSector.FundEligibilityHistorical

namespace QuebecLaw.FinancialSector.FundEligibilityHistorical

example : prescribedFilingRecipient .originalText = .secretaryOfFundBoard := rfl

example : prescribedFilingRecipient .amended2006Baseline = .authority := rfl

example : prescribedExtensionDecisionMaker .originalText = .fundBoard := rfl

example : extensionWording .french ≠ extensionWording .english := by decide

example : ¬ claimantClassBar .insurer True := fun barred => barred.2 trivial

example : evidenceRequesterAuthorized .originalText .fundDirector := Or.inr rfl

example : ¬ evidenceRequesterAuthorized .amended2006Baseline .fundDirector := by
  unfold evidenceRequesterAuthorized
  decide

example : compensationWithinHistoricalCap 20000000 := by
  unfold compensationWithinHistoricalCap
  decide

example : ¬ enactmentWindow 20260604 .amended2006Baseline :=
  fun active => (by decide : ¬ 20260604 < replacementAmendmentCommencement) active.2

example : ¬ verifiedHistoricalVersionApplies .originalText 19991001 False :=
  fun active => active.2

end QuebecLaw.FinancialSector.FundEligibilityHistorical
