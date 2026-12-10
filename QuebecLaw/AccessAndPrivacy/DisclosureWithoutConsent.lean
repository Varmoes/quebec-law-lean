namespace QuebecLaw.AccessAndPrivacy.DisclosureWithoutConsent

/-- Section 59. Sensitivity turns on the high reasonable expectation of privacy. -/
def sensitiveInformation
    (natureEntailsHighPrivacyExpectation contextEntailsHighPrivacyExpectation : Prop) : Prop :=
  natureEntailsHighPrivacyExpectation ∨ contextEntailsHighPrivacyExpectation

/-- Section 59. Consent for sensitive information must be express. -/
def consentAuthorizesDisclosure (personConsented sensitive consentExpress : Prop) : Prop :=
  personConsented ∧ (sensitive → consentExpress)

/-- Section 59(8). A cross-reference does not by itself establish compliance. -/
def incorporatedDisclosureSections : List String :=
  ["61", "61.1", "61.2", "63.8", "66", "67", "67.1", "67.2", "67.2.1", "68"]

/-- Sections 59 and 60. Facts for each no-consent route, with verification in the relevant route. -/
inductive DisclosureRoute where
  | bodyAttorneyProsecution (bodyAttorney necessaryForOffenceUnderAdministeredAct
      necessityAscertained : Prop)
  | directorProsecution (directorOfCriminalAndPenalProsecutions necessaryForOffenceUnderApplicableAct
      necessityAscertained : Prop)
  | otherJudicialProceedings (bodyAttorneyOrAttorneyGeneralActingForBody
      necessaryForOtherJudicialProceedings necessityAscertained : Prop)
  | statutoryEnforcement (recipientHasStatutoryEnforcementDuty necessaryForProsecutionUnderApplicableAct
      necessityAscertained : Prop)
  | immediateEmergency (recipientNeedsInformation urgentDangerToSubjectLifeHealthOrSafety
      urgencyAndDangerAscertained : Prop)
  | incorporatedAuthority (sectionNumber : String) (incorporatedProvisionCompliedWith : Prop)
  | incidentIdentity (recipientInvolved statutoryOrPoliceReport identityOfAnotherParticipant
      identityIsWitnessInformerOrPersonLikelyEndangered : Prop)

def disclosureWithoutConsentAllowed : DisclosureRoute → Prop
  | .bodyAttorneyProsecution recipient necessary ascertained
  | .directorProsecution recipient necessary ascertained
  | .otherJudicialProceedings recipient necessary ascertained
  | .statutoryEnforcement recipient necessary ascertained
  | .immediateEmergency recipient necessary ascertained => recipient ∧ necessary ∧ ascertained
  | .incorporatedAuthority sectionNumber complied =>
      sectionNumber ∈ incorporatedDisclosureSections ∧ complied
  | .incidentIdentity recipient report identity excluded => recipient ∧ report ∧ identity ∧ ¬ excluded

/-- Section 60. The designated privacy officer records release under section 59(1)–(4). -/
def section60RecordingRequired (route : DisclosureRoute) (informationReleased : Prop) : Prop :=
  match route with
  | .bodyAttorneyProsecution .. | .directorProsecution .. | .otherJudicialProceedings ..
  | .statutoryEnforcement .. | .immediateEmergency .. => informationReleased
  | .incorporatedAuthority .. | .incidentIdentity .. => False

/-- Section 59.1. Affected persons, their representatives or persons able to assist. -/
def protectiveDisclosureRecipientEligible
    (personExposed representativeOfPersonExposed ableToAssist : Prop) : Prop :=
  personExposed ∨ representativeOfPersonExposed ∨ ableToAssist

/-- Sections 59.1 and 60.1. Protective purpose, serious risk, urgency and minimum disclosure. -/
def protectiveDisclosureAllowed
    (protectivePurpose identifiablePersonOrGroup reasonableCauseSeriousRiskOfDeathOrSeriousInjury
      threatUrgent eligibleRecipient compliedWithAuthorityDirective necessaryInformationOnly : Prop) :
    Prop :=
  protectivePurpose ∧ identifiablePersonOrGroup ∧
    reasonableCauseSeriousRiskOfDeathOrSeriousInjury ∧ threatUrgent ∧ eligibleRecipient ∧
    compliedWithAuthorityDirective ∧ necessaryInformationOnly

/-- Section 59.1. Good-faith immunity for the body and persons acting on its behalf. -/
def goodFaithImmunityApplies
    (disclosureUnderSection59point1 goodFaith bodyOrParticipantActingForBody : Prop) : Prop :=
  disclosureUnderSection59point1 ∧ goodFaith ∧ bodyOrParticipantActingForBody

/-- Section 60.1. The privacy officer records this release in the dedicated register. -/
def protectiveRegisterComplies
    (releasedUnderSection59point1 privacyOfficerRecordedInDedicatedRegister : Prop) : Prop :=
  releasedUnderSection59point1 → privacyOfficerRecordedInDedicatedRegister

end QuebecLaw.AccessAndPrivacy.DisclosureWithoutConsent
