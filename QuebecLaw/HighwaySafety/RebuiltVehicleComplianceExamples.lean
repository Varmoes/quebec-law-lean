import QuebecLaw.HighwaySafety.RebuiltVehicleCompliance

namespace QuebecLaw.HighwaySafety.RebuiltVehicleCompliance

private def frenchCertificates : Certificates := ⟨true, false, true⟩

example : rebuildingRecordComplies ⟨true, true, true, true, true, true, false, true, true⟩ =
    false := by decide
example : recordDeliveryRequired true = true := rfl
example : technicalCertificateRequired true true true false = false := by decide
example : ownerOrDriverMustBeAdvised true = true := rfl
example : promptlyForwardAppraisal true true = true := by decide
example : rebuildingRecordRequiredAtAppraisal true true false = false := by decide
example : rebuildingRecordRequiredAtAppraisal true true true = true := by decide
example : returnAfterRebuildAuthorized .french true false false frenchCertificates = true := by decide
example : returnAfterRebuildAuthorized .english true false false frenchCertificates = false := by decide
example : societeMayProhibitReturn true (some .mustRebuild) = true := by decide
example : discretionaryProhibitionMayBeLifted .french .cannotRebuild true true frenchCertificates =
    false := by decide
example : societeMustProhibitIdentifiedVehicle (some .peaceOfficer) .mustRebuild = true := by decide
example : mandatoryProhibitionMayBeLifted .mustRebuild true frenchCertificates = true := by decide
example : vehicleConditionMustBeRegistered true = true := rfl
example : recalibrationExceptionApplies true true false = false := by decide
example : forwardingOrNoticeFine false true false = none := by decide
example : forwardingOrNoticeFine false false true = some (100, 200) := by decide
example : unauthorizedReturnFine true = some (300, 600) := rfl
example : falseAppraisalFine false true = some (300, 600) := by decide
example : societeMayAdmitEvidence true false = false := by decide

end QuebecLaw.HighwaySafety.RebuiltVehicleCompliance
