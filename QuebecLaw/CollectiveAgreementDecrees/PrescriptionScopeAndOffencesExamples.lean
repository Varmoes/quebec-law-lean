import QuebecLaw.CollectiveAgreementDecrees.PrescriptionScopeAndOffences

namespace QuebecLaw.CollectiveAgreementDecrees

example : ministerMayAppointParityCommitteeLiquidator true = true := rfl
example : decreeCivilPrescriptionOrigin true true = .committeesKnowledgeOfFraud := rfl
example : decreePrescriptionInterruptedByComplaintNotice true true false true = false := rfl
example : decreePrescriptionInterruptedByArbitration true true true = false := rfl
example : governmentMayRegulateDecreeExpensesFeesAndAmounts = true := rfl
example : CollectiveAgreementDecreesActivity.excludedBySection29 .railwayHotelOperation =
    false := rfl
example : CollectiveAgreementDecreesActivity.excludedBySection29
    (.rehabilitationTraining true .governmentBody) = true := rfl
example : decreeEmployerRetaliationConstitutesOffence .dismissal
    .gaveCommitteeRepresentativesCoveredInformation true true = false := rfl
example : decreeRetaliationComplaintTimely .concernedCommittee 45 = true := by decide
example : decreeDismissalPunitiveDamagesMonths false true false = some 3 := rfl
example : committeeMemberDutyOffenceFineMaximum true true = some 25 := rfl
example : DecreeRecordsAndAccessViolation.constitutesOffence
    .professionalEmployerFailsToKeepCompulsoryRecords = true := rfl
example : DecreeFalsificationViolation.constitutesOffence (.sendsFalseOrInexactInformation false) =
    false := rfl
example : decreeQualificationCertificateOffence true false = false := rfl
example : mandatoryWageRebateConstitutesOffence true true true = true := rfl
example : decreeIndustrialActionFineMaximum .subsequentWithinTwelveMonths = some 1000 := rfl
example : decreeOfficialObstructionFineBounds .legalPerson true = (2000, 20000) := rfl

end QuebecLaw.CollectiveAgreementDecrees
