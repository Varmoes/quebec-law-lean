import QuebecLaw.OccupationalHealthAndSafety.CommissionGovernanceAndAccountability

namespace QuebecLaw.OccupationalHealthAndSafety

example : ministerMustAppointActingCommissionOfficer .viceChair true = true := by decide
example : requiredCommissionBoardCommitteesInPlace true true true false true = false := by decide
example : writtenCommissionDecisionEquivalentToOrdinarySitting true false = false := by decide
example : (commissionInquiryPowers true).imprisonmentPower = false := by decide
example : designatedCommissionInquirerDisclosureProhibited true false false true = false := by decide
example : commissionGoodFaithActImmuneFromSuit true true false = false := by decide
example : payEquityIndividualDecisionPanelMeetsComposition true 1 = false := by decide
example : payEquitySittingHasQuorum true 1 = true := by decide
example : payEquityCommissionerTermWithinLimit 6 = false := by decide
example : payEquityCommissionerHoldsOver true false = true := by decide
example : soloPayEquityPowerAuthorized true false = false := by decide
example : governmentMayAppointAdditionalPayEquityCommissioner true false = false := by decide
example : commissionStrategicPlanDurationCompliant 12 = false := by decide
example : commissionFiscalPeriodEnds = (12, 31) := by decide
example : commissionAnnualReportTablingTimely (.nextOpeningOrResumption 15) = true := by decide
example : commissionAnnualReportTablingTimely (.nextOpeningOrResumption 16) = false := by decide
example : commissionMustFurnishInformationToMinister true true = false := by decide

end QuebecLaw.OccupationalHealthAndSafety
