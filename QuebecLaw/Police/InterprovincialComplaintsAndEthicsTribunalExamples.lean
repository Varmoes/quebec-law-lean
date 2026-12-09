import QuebecLaw.Police.InterprovincialComplaintsAndEthicsTribunal

namespace QuebecLaw.Police

example : interprovincialOfficerComplaintAdmissible true true false = false := by decide
example : adaptedInterprovincialOfficerComplaintProvisionApplies 155 = false := by decide
example : adaptedInterprovincialOfficerComplaintProvisionApplies 193 = true := by decide
example : interprovincialComplaintInitialTransmissionCompliant true 21 = false := by decide
example : interprovincialComplaintRouteAuthorized false .retainedByCommissioner = false := by decide
example : interprovincialComplaintPreliminaryDispositionCompliant
    true true true true false false false 60 = false := by decide
example : interprovincialInvestigationReviewRequestEligible true 15 = true := by decide
example : interprovincialInvestigationReviewRequestEligible false 15 = false := by decide
example : interprovincialInvestigationStatusNoticeCompliant true false false 50 = true := by decide
example : commissionerInterprovincialComplaintJurisdictionEnded true true false = false := by decide
example : commissionerInterprovincialComplaintJurisdictionEnded true false false = true := by decide
example : policeEthicsTribunalHasExclusiveJurisdiction .commissionerDecisionReviewUnder181 =
    true := by decide
example : policeEthicsTribunalMaySitInPerson true true = false := by decide
example : policeEthicsTribunalAdvocateEligibility true 9 = false := by decide
example : policeEthicsTribunalMemberTermCompliant true 6 = false := by decide
example : policeEthicsTribunalMayContinueAssignedMatterAfterTerm true false = false := by decide
example : policeEthicsTribunalReplacementRoute true true = .viceChair := by decide
example : policeEthicsTribunalSittingCompositionCompliant 2 = false := by decide
example : policeEthicsTribunalFiscalYearEnd = (3, 31) := by decide

end QuebecLaw.Police
