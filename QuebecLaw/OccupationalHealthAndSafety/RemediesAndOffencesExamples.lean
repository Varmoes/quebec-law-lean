import QuebecLaw.OccupationalHealthAndSafety.RemediesAndOffences

namespace QuebecLaw.OccupationalHealthAndSafety

example : occupationalReprisalCommissionComplaintEligible .transfer true true true 30 =
    true := by decide
example : occupationalReprisalCommissionComplaintEligible .reprisal true true true 31 =
    false := by decide
example : occupationalReprisalGrievanceAvailable .suspension true false = false := by decide
example : occupationalSecretDisclosureOffence true true true = false := by decide
example : occupationalGeneralContraventionOffence false false true = true := by decide
example : occupationalSeriousEndangermentOffence true false = false := by decide
example : occupationalGeneralOffenceBaseFine .naturalPerson 0 = ⟨600, 1500⟩ := by decide
example : occupationalGeneralOffenceBaseFine .legalPerson 8 = ⟨6000, 12000⟩ := by decide
example : occupationalEndangermentBaseFine .legalPerson 1 = ⟨30000, 150000⟩ := by decide
example : courtMayOrderOccupationalCorrection true true false true .measureCourtConsidersPreventive =
    true := by decide
example : courtMayOrderOccupationalCorrection true true false false .complianceWithinCourtDeadline =
    false := by decide
example : occupationalEmployerOffenceEstablishedByAttribution true true true true false =
    true := by decide
example : occupationalEmployerOffenceEstablishedByAttribution true true true true true =
    false := by decide
example : occupationalWorkerReleasedFromResponsibility true true false = false := by decide
example : occupationalOrganizationParticipantLiableAsNaturalPerson true true true = true := by decide
example : associationMayInstituteOccupationalPenalProceeding true true false = false := by decide

end QuebecLaw.OccupationalHealthAndSafety
