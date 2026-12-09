import QuebecLaw.LabourStandards.PayrollAndOvertime

namespace QuebecLaw.LabourStandards

example : section45PriorWorkingDayPaymentRequired true = true := rfl
example : section46ParticularRequired .grossWages true true false = false := rfl
example : section46ParticularRequired .requiredByRegulation true true true = true := rfl
example : section46PaySheetComplies false true true = false := rfl
example : section47SigningFormalityPermitted false = false := rfl
example : section48PaySheetAcceptanceEntailsWaiver = false := rfl
example : section49DeductionAuthorized (.specificWrittenConsent true false) = false := rfl
example : section49DeductionAuthorized (.specificWrittenConsent true true) = true := rfl
example : section49ConsentMayBeRevoked true = false := rfl
example : section49RemittanceComplies false = false := rfl
example : section50EmployeeOwnsTip .serviceChargeOnBill true = true := rfl
example : section50EmployeeOwnsTip .administrationCostOnBill true = false := rfl
example : section50WageTreatmentComplies true 16 17 = false := rfl
example : section50EmployerTipRemittanceComplies true false = false := rfl
example : section50TipSharingComplies true true = false := rfl
example : section50IndemnityWageBase .section84_0_13 true 100 20 = 120 := rfl
example : section50IndemnityWageBase .other true 100 20 = 100 := rfl
example : section50_1CreditCardCostRequirementProhibited true = true := rfl
example : section50_2RefusalProhibited true true = true := rfl
example : section51RoomAndBoardChargeWithinCap 75 75 = true := rfl
example : section51_0_1RoomAndBoardChargeProhibited true true true = true := rfl
example : section51_1ContributionReimbursementProhibited true = true := rfl
example : section52RegularWorkweekHours none = 40 := rfl
example : section52RegularWorkweekHours (some 44) = 44 := rfl
example : section53StaggeringPermitted .individualWrittenAgreement 40 1 [30, 50] = true :=
  by decide
example : section53StaggeringPermitted .individualWrittenAgreement 40 1 [29, 51] = false :=
  by decide
example : section53StaggeringPermitted .collectiveAgreementOrDecree 40 1 [29, 51] = true :=
  by decide
example : section53IndividualStaggeringAgreementTerminationTimely 13 = false := rfl
example : section54Section52ThresholdApplies .farmWorker = false := rfl
example : section54GovernmentMayPrescribeThreshold .farmWorker = true := rfl
example : section54Section52ThresholdApplies (.exclusiveCareInRecipientsDwelling true) = true :=
  rfl
example : section54GovernmentMayPrescribeThreshold .managerialPersonnel = false := rfl
example : section55OvertimeDuration 45 40 = 5 := rfl
example : section55PremiumPercent = 50 := rfl
example : section55TwiceOvertimePremiumPerHour 21 3 = 18 := rfl
example : section55PaidLeaveSubstitutionPermitted false true = true := rfl
example : section55TwicePaidLeaveDuration 5 = 15 := rfl
example : section55DefaultLeaveTimingComplies true 13 = false := rfl
example : section55PaymentDueInsteadOfLeave false false = true := rfl
example : section55OvertimeDueWithFinalWages true = true := rfl

end QuebecLaw.LabourStandards
