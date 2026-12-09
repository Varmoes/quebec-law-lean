import QuebecLaw.Property.SubstitutionRightsAndOpening

namespace QuebecLaw.Property

example : article1233SaleTitleAndRecourseAgainstInstituteOnly true true = false := rfl
example : article1234AdvanceRenunciationAllowed true true false true = false := rfl
example : article1235SubstituteMayActOnEventualRight .conserve true = true := rfl
example : article1236SubstituteMayInventoryAtInstitutesExpense true false = false := rfl
example : article1237InitialSecurityRequired false true = true := rfl
example : article1238CourtMayOrderProtectiveRemedy .restoreCapital true false = false := rfl
example : article1239CuratorMayExerciseRights true (.courtAppointment true false) = false := rfl
example : article1240NaturalPersonOpeningDay 60 (some 55) = 55 := by decide
example : article1240LegalPersonOpeningWithinLimit .gift true = false := rfl
example : article1241RightVestedButExerciseSuspended true true false = false := rfl
example : article1242QualifiesOrProtected false true true true = true := rfl
example : article1242QualifiesOrProtected false true true false = false := rfl
example : article1243SubstituteTakesDirectlyAndSeised true true = true := rfl
example : article1244DeliveryObject (some "original") (some "replacement") 100 =
    .original "original" := rfl
example : article1244DeliveryObject (none : Option String) (some "replacement") 100 =
    .reinvested "replacement" := rfl
example : article1244DeliveryObject (none : Option String) none 100 = .alienationValue 100 := rfl
example : article1245InstituteLiableForLoss false true = false := rfl
example : article1246ResidueDelivery ["remaining"] 50 = (["remaining"], 50) := rfl
example : article1247RevenueExpenseProportional 100 1 2 50 = true := by decide
example : article1248UsefulDisbursementReimbursable true false = false := rfl
example : article1249ClaimOrDebtRevives true true true = false := rfl
example : article1250MayRetainSubstitutedProperty true = true := rfl
example : article1251ContinuationRequired true false true = true := rfl
example : article1252TestamentaryLapseBeneficiary .institute false = .substitute := rfl
example : article1253DonorMayRevokeAsToSubstitute true false true false = false := rfl
example : article1254RevocationBeneficiary .substitute true = .cosubstitutes := rfl
example : article1255DonorExerciseIsNotRevocation true true = true := rfl

end QuebecLaw.Property
