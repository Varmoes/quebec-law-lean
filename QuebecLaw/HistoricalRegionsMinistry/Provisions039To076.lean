/-! Partial models for M-25.001 archive positions 39–76. -/

namespace QuebecLaw.HistoricalRegionsMinistry.Provisions039To076

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 20040323 ∨ verifiedSaving)


/-- Section 35.3. Necessary powers of municipalities party to section 35.1 agreement, including dispute proceedings. -/
def municipalAgreementPower (applies : Prop) (localOrRegionalCountyMunicipality partyToSection351Agreement powerNeededForCommitmentOrDispute : Prop) : Prop :=
  applies ∧ (localOrRegionalCountyMunicipality ∧ partyToSection351Agreement ∧ powerNeededForCommitmentOrDispute)

/-- Section 35.4. I-15 exception for assistance granted pursuant to a section 35.1 agreement. -/
def municipalAidProhibitionDisapplied (applies : Prop) (assistanceGrantedUnder351Agreement : Prop) : Prop :=
  applies ∧ (assistanceGrantedUnder351Agreement)

/-- Section 35.5. A-19.1 section 188(3) does not apply to covered entry decisions. -/
def landUseVoteRuleDisapplied (applies : Prop) (regionalCountyCouncilDecision entersSection351Agreement : Prop) : Prop :=
  applies ∧ (regionalCountyCouncilDecision ∧ entersSection351Agreement)

/-- Section 35.6. By-law power over votes, population attribution and contribution criteria for municipalities outside or partly covered. -/
def partialCoverageBylawAuthorized (applies : Prop) (regionalCountyCouncil bylaw section351Agreement municipalityNotEntirelyCovered : Prop) : Prop :=
  applies ∧ (regionalCountyCouncil ∧ bylaw ∧ section351Agreement ∧ municipalityNotEntirelyCovered)

/-- Section 36. Committee advises Minister on referred matters within purview. -/
def consultativeCommitteeMustAdvise (applies : Prop) (tableQuebecRegions matterWithinPurview ministerSubmitted : Prop) : Prop :=
  applies ∧ (tableQuebecRegions ∧ matterWithinPurview ∧ ministerSubmitted)

/-- Section 37. Minister determines consultative committee composition. -/
def ministerDeterminesCommitteeComposition (applies : Prop) (actorIsMinister : Prop) : Prop :=
  applies ∧ (actorIsMinister)

/-- Section 38. Ministry directed by Minister appointed under E-18. -/
def ministryUnderMinister (applies : Prop) (ministerOfRegions appointedUnderExecutivePowerAct : Prop) : Prop :=
  applies ∧ (ministerOfRegions ∧ appointedUnderExecutivePowerAct)

/-- Section 39. Government appoints Deputy under Public Service Act. -/
def deputyAppointmentCompliant (applies : Prop) (governmentAppointment compliesWithPublicServiceAct : Prop) : Prop :=
  applies ∧ (governmentAppointment ∧ compliesWithPublicServiceAct)

/-- Section 40. Deputy administers under ministerial direction. -/
def deputyAdministersMinistry (applies : Prop) (deputyMinister administersUnderMinisterDirection : Prop) : Prop :=
  applies ∧ (deputyMinister ∧ administersUnderMinisterDirection)

/-- Section 41. Authority of Minister while performing deputy duties. -/
def deputyHasMinisterAuthority (applies : Prop) (deputyMinister exercisingDeputyMinisterialFunctions : Prop) : Prop :=
  applies ∧ (deputyMinister ∧ exercisingDeputyMinisterialFunctions)

/-- Section 42. Subdelegation must be authorized by instrument with recipient title. -/
def subdelegationAuthorized (applies : Prop) (writtenDelegation instrumentAllowsSpecifiedFunction eligibleRecipient titleSpecified : Prop) : Prop :=
  applies ∧ (writtenDelegation ∧ instrumentAllowsSpecifiedFunction ∧ eligibleRecipient ∧ titleSpecified)

/-- Section 43. Appointment rules for necessary staff. -/
def ministryStaffAppointment (applies : Prop) (neededForMinisterialFunctions appointedUnderPublicServiceAct : Prop) : Prop :=
  applies ∧ (neededForMinisterialFunctions ∧ appointedUnderPublicServiceAct)

/-- Section 44. Binding or attribution signature requirements, including limits for personnel. -/
def ministerialAttributionSignature (applies : Prop) (signedByMinister signedByDeputy signedByPersonnelOrPositionHolder withinGovernmentDeterminedScope : Prop) : Prop :=
  applies ∧ (signedByMinister ∨ signedByDeputy ∨ (signedByPersonnelOrPositionHolder ∧ withinGovernmentDeterminedScope))

/-- Section 45. Facsimile permission and countersignature. -/
def facsimileSignaturePermitted (applies : Prop) (governmentAllows designatedDocument countersignedByAuthorizedPerson : Prop) : Prop :=
  applies ∧ (governmentAllows ∧ designatedDocument ∧ countersignedByAuthorizedPerson)

/-- Section 46. Authenticity of signed or certified records or copies. -/
def departmentalDocumentAuthentic (applies : Prop) (emanatesFromDepartmentOrRecords signedOrCertifiedByAuthorized44Person : Prop) : Prop :=
  applies ∧ (emanatesFromDepartmentOrRecords ∧ signedOrCertifiedByAuthorized44Person)

/-- Section 47. Certified intelligible transcription gives proof of stored contents. -/
def electronicTranscriptionProvesContents (applies : Prop) (intelligibleWrittenTranscription departmentComputerStoredData certifiedTrueByAuthorized44Person : Prop) : Prop :=
  applies ∧ (intelligibleWrittenTranscription ∧ departmentComputerStoredData ∧ certifiedTrueByAuthorized44Person)

/-- Section 60. Covered reference redirects to corresponding provisions. -/
def referenceRedirected (applies : Prop) (anotherActOrCoveredDocument refersToM30Sections323To329 : Prop) : Prop :=
  applies ∧ (anotherActOrCoveredDocument ∧ refersToM30Sections323To329)

/-- Section 61. Prior recognized authorities deemed recognized councils. -/
def regionalCouncilRecognitionDeemed (applies : Prop) (recognizedUnderM30Section327 : Prop) : Prop :=
  applies ∧ (recognizedUnderM30Section327)

/-- Section 62. Existing agreements deemed made under this chapter. -/
def regionalAgreementDeemed (applies : Prop) (regionalAuthorityAndMinister agreementUnderM30Section328 : Prop) : Prop :=
  applies ∧ (regionalAuthorityAndMinister ∧ agreementUnderM30Section328)

/-- Section 63. Minister continues administration. -/
def regionalProgramAdministrationContinues (applies : Prop) (divisionIIIPlanProgramOrProject orImplementationSums : Prop) : Prop :=
  applies ∧ (divisionIIIPlanProgramOrProject ∨ orImplementationSums)

/-- Section 64. Deems qualifying aid and grants received under this chapter. -/
def grantOrAidDeemed (applies : Prop) (receivedFinancialAidOrGrant underM30DivisionIII : Prop) : Prop :=
  applies ∧ (receivedFinancialAidOrGrant ∧ underM30DivisionIII)

/-- Section 65. Transfer of prescribed 1997–98 appropriations. -/
def appropriationTransferred (applies : Prop) (regionalDevelopmentAppropriation fiscal1997To98 withinGovernmentDeterminedExtent : Prop) : Prop :=
  applies ∧ (regionalDevelopmentAppropriation ∧ fiscal1997To98 ∧ withinGovernmentDeterminedExtent)

/-- Section 66. Government determines territorial and functional scope. -/
def territorialResponsibilityWithinGovernmentDetermination (applies : Prop) (municipalAffairsSportsRecreationMinister designatedTerritory designatedExtent : Prop) : Prop :=
  applies ∧ (municipalAffairsSportsRecreationMinister ∧ designatedTerritory ∧ designatedExtent)

/-- Section 67. Interim ministerial responsibility before April 1, 1998. -/
def interimDivisionIResponsibility (applies : Prop) (divisionIChapterII ministerForRelevantRegion : Prop) (date : Nat) : Prop :=
  applies ∧ (divisionIChapterII ∧ ministerForRelevantRegion ∧ date < 19980401)

/-- Section 68. General administration responsibility. -/
def ministerAdministrates (applies : Prop) (ministerOfRegionsOrActorExercisingFunctions : Prop) : Prop :=
  applies ∧ (ministerOfRegionsOrActorExercisingFunctions)

end QuebecLaw.HistoricalRegionsMinistry.Provisions039To076
