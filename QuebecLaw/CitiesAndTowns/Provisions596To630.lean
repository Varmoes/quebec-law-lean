namespace QuebecLaw.CitiesAndTowns.Provisions596To630

/-- Section 411(1), selected limits on visits and examinations under a council by-law. -/
def inspectionAuthorized
    (authorizedMunicipalOfficer reasonableTime councilBylawCompliancePurpose
      verificationNeededForStatutorilyConferredPermission : Prop) : Prop :=
  authorizedMunicipalOfficer ∧ reasonableTime ∧
    (councilBylawCompliancePurpose ∨ verificationNeededForStatutorilyConferredPermission)

/-- Section 411(3), authority supplied by the council by-law and the circumstances of inspection. -/
def seizureAuthorized
    (authorizedByCouncilBylaw duringInspection offendingSaleOfferOrDelivery : Prop) : Prop :=
  authorizedByCouncilBylaw ∧ duringInspection ∧ offendingSaleOfferOrDelivery

/-- Section 411, last paragraph. -/
def inspectionCredentialsSatisfied
    (requested identificationProduced municipalCertificateProduced : Prop) : Prop :=
  requested → identificationProduced ∧ municipalCertificateProduced

end QuebecLaw.CitiesAndTowns.Provisions596To630
