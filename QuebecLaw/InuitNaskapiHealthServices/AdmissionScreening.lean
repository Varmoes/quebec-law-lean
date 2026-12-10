namespace QuebecLaw.InuitNaskapiHealthServices.AdmissionScreening

/-- Verify the applicable regulation and enabling statute for the territory and date. -/
structure Context where
  regulationApplies : Prop

/-- Section 1 requires covered hospital operators to adopt an admission or
registration screening by-law conforming to the referenced Medical Act standards. -/
def bylawRequired (context : Context)
    (publicInstitution privateInstitutionUnderAgreement operatesHospitalCentre : Prop) : Prop :=
  context.regulationApplies ∧
    (publicInstitution ∨ privateInstitutionUnderAgreement) ∧ operatesHospitalCentre

/-- Section 1 compliance for an operator subject to the by-law duty. -/
def bylawComplies (context : Context)
    (publicInstitution privateInstitutionUnderAgreement operatesHospitalCentre
      bylawAdopted coversScreeningOnAdmissionOrRegistration conformsToMedicalActStandards :
      Prop) : Prop :=
  bylawRequired context publicInstitution privateInstitutionUnderAgreement
    operatesHospitalCentre ∧
    bylawAdopted ∧ coversScreeningOnAdmissionOrRegistration ∧ conformsToMedicalActStandards

end QuebecLaw.InuitNaskapiHealthServices.AdmissionScreening
