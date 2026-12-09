import QuebecLaw.OccupationalHealthAndSafety.IncidentReportingAndHazardousProductInformation

namespace QuebecLaw.OccupationalHealthAndSafety

example : incidentReportRequired false false 2 0 150000 = true := by decide
example : incidentReportRequired false false 0 150000 200000 = false := by decide
example : commissionIncidentReportCompliant true true 24 = true := by decide
example : incidentSceneMustRemainUnchanged false true false = false := by decide
example : hazardousProductOrdinaryRequirementsMet false true true true false true =
    true := by decide
example : hazardousProductOrdinaryRequirementsMet false true true true false false =
    false := by decide
example : hazardousProductStorageRequirementsMet false true true true true true =
    false := by decide
example : hazardousProductDocumentLanguageCompliant true true = false := by decide
example : hazardousProductProgramEstablishment true true true =
    .committeeDisagreementSection79 := by decide
example : safetyDataSheetRecipient false true true .certifiedAssociation = false := by decide
example : safetyDataSourceDisclosureRequired true false false true true false false
    .interestedWorkerOfEstablishment = true := by decide
example : hazardousProductOrdinaryDisclosureStayed true true false = true := by decide
example : hazardousProductFinalExemptionInEffect true 3 = false := by decide
example : hazardousProductExemptionAppealEligible .otherInterestedPerson true = true := by decide
example : hazardousProductAppealMayOrderTargetedDisclosure true true = true := by decide
example : targetedDisclosureRecipientProhibitedFromSharingWithOthers true = true := by decide
example : hazardousProductInformationDisclosureRequired true true
    .nurseForFirstAidInEmergency = true := by decide
example : hazardousProductInformationDisclosureRequired true false .commission = false := by decide
example : hazardousProductMandatoryDisclosureConfidential true = true := by decide

end QuebecLaw.OccupationalHealthAndSafety
