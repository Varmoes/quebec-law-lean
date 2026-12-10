namespace QuebecLaw.HealthInformation.Schedules

/-- The archive lists these bodies and the designated donation coordinator in Schedule I. -/
inductive ScheduleIBody where
  | healthAndWelfareCommissioner
  | commissionSurLesSoinsDeFinDeVie
  | urgencesSante
  | hemaQuebec
  | institutNationalExcellenceSanteServicesSociaux
  | institutNationalSantePubliqueDuQuebec
  | regieAssuranceMaladieDuQuebec
  | designatedOrganOrTissueDonationCoordinator
  deriving DecidableEq

/-- Each constructor represents a body already qualifying under the referenced rule. -/
inductive ScheduleIIBody where
  | privateHealthFacilityOperator
  | specializedMedicalCentreOperator
  | healthCommunicationCentre
  | assistedProcreationCentreOperator
  | medicalLaboratoryOperator
  | privateSeniorsResidenceOperator
  | intermediateOrFamilyTypeResource
  | resourceOfferingLodging
  | funeralServicesBusinessLicensee
  | ambulanceServicePermitHolder
  | palliativeCareHospice
  deriving DecidableEq

def scheduleIItem : ScheduleIBody → Nat
  | .healthAndWelfareCommissioner => 1
  | .commissionSurLesSoinsDeFinDeVie => 2
  | .urgencesSante => 3
  | .hemaQuebec => 4
  | .institutNationalExcellenceSanteServicesSociaux => 5
  | .institutNationalSantePubliqueDuQuebec => 6
  | .regieAssuranceMaladieDuQuebec => 7
  | .designatedOrganOrTissueDonationCoordinator => 8

def scheduleIIItem : ScheduleIIBody → Nat
  | .privateHealthFacilityOperator => 1
  | .specializedMedicalCentreOperator => 2
  | .healthCommunicationCentre => 3
  | .assistedProcreationCentreOperator => 4
  | .medicalLaboratoryOperator => 5
  | .privateSeniorsResidenceOperator => 6
  | .intermediateOrFamilyTypeResource => 7
  | .resourceOfferingLodging => 8
  | .funeralServicesBusinessLicensee => 9
  | .ambulanceServicePermitHolder => 10
  | .palliativeCareHospice => 11

end QuebecLaw.HealthInformation.Schedules
