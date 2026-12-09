namespace QuebecLaw.LabourCode

inductive PublicServiceEssentialServicesRequest where
  | designateFacilitator | determineServicesAndManner

def section111_15_1_partyMayRequest
    (partyToNegotiations noAgreementUnderPublicServiceActSection69 : Prop)
    (_request : PublicServiceEssentialServicesRequest) : Prop :=
  partyToNegotiations ∧ noAgreementUnderPublicServiceActSection69

def section111_15_1_requestNotificationDuty
    (requestMade requestingPartyNotifiedOtherPartyWithoutDelay : Prop) : Prop :=
  requestMade → requestingPartyNotifiedOtherPartyWithoutDelay

def section111_15_1_postRequestDuties (requestSent relevantInformationSentPromptlyToTribunal
    tribunalConvenedParties partiesAttend : Prop) : Prop :=
  requestSent → relevantInformationSentPromptlyToTribunal ∧
    (tribunalConvenedParties → partiesAttend)

def section111_15_2_tribunalMayDesignateFacilitator
    (receivedSection111_15_1Request actsOnOwnInitiative eitherPartyRequestsDesignation : Prop) :
    Prop :=
  receivedSection111_15_1Request ∧ (actsOnOwnInitiative ∨ eitherPartyRequestsDesignation)

def section111_15_2_tribunalMayDetermineServicesAndManner
    (receivedSection111_15_1Request : Prop) : Prop :=
  receivedSection111_15_1Request

def section111_15_2_tribunalMayModifyDecision
    (decisionUnderThisSection eitherPartyRequestsModification : Prop) : Prop :=
  decisionUnderThisSection ∧ eitherPartyRequestsModification

inductive PublicServiceEssentialServicesInstrument where
  | publicServiceActSection69Agreement | tribunalSection111_15_2Decision

def section111_15_3_derogationProhibited (_instrument : PublicServiceEssentialServicesInstrument)
    (derogatesFromProvision : Prop) : Prop :=
  derogatesFromProvision

end QuebecLaw.LabourCode
