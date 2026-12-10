import QuebecLaw.HighwaySafety.FinalProvisions

namespace QuebecLaw.HighwaySafety.FinalProvisions

example : responsibleAuthority .trafficSupervision = .publicSecurityMinister := rfl
example : responsibleAuthority .offenceProceedings = .attorneyGeneral := rfl
example : responsibleAuthority .other = .transportMinister := rfl
example : deemedIssuedUnderCurrentCode .highwayCode .dealerLicence = true := rfl
example : deemedIssuedUnderCurrentCode .highwayCode .registrationPlate = false := rfl
example : deemedIssuedUnderCurrentCode .highwaySafetyCode .registrationPlate = true := rfl
example : convertsToMopedLicence true = true := rfl
example : formerConvictionCountsFor204 .section142_3 true = true := by decide
example : priorDemeritPointsCount true true false = false := by decide
example : predecessorReferenceRedirected false true = false := by decide
example : predecessorAgreementContinues true true false = false := by decide
example : medicalExemptionEnd 100 (some 60) = 60 := by decide
example : medicalExemptionEnd 100 (some 140) = 100 := by decide
example : backSeatObligationApplies true 19891231 = false := by decide
example : backSeatObligationApplies true 19900101 = true := by decide
example : chiefJudgePensionRightsRetained true false true = false := by decide
example : predecessorRegulationContinues true true false = false := by decide
example : predecessorDisposition true true = .replaced := rfl
example : predecessorDisposition false true = .repealed := rfl
example : retroactiveToSeptember1985 (.paragraph 619 17) = false := by decide
example : retroactiveToSeptember1985 (.paragraph 619 18) = true := by decide
example : retroactiveToSeptember1985 (.wholeSection 618) = false := by decide
example : retroactiveToSeptember1985 (.wholeSection 663) = true := by decide

end QuebecLaw.HighwaySafety.FinalProvisions
