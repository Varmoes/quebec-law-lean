namespace QuebecLaw.PublicHealth.Provisions145To189

/-- Verify the legal version, territorial application, operative rules and any transitional conditions. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 133. National director can authorize protected information disclosure on reasonable grounds of population threat and protective necessity, subject to set conditions. -/
def domesticHealthDisclosureAuthority (c : Context) (receivedFromPublicHealthDirector reasonableGroundsOfPopulationHealthThreat disclosureRequiredForProtection satisfiesDirectorConditions : Prop) : Prop :=
  c.sectionApplies "133" ∧
    (receivedFromPublicHealthDirector ∧ reasonableGroundsOfPopulationHealthThreat ∧ disclosureRequiredForProtection ∧ satisfiesDirectorConditions)

/-- Section 134. Sections 131–133 extend with adaptations to information obtained in specified statutory functions. -/
def confidentialityRulesAdaptation (c : Context) (obtainedByMinisterOrNationalDirector inCoveredStatutoryFunctions necessaryModificationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "134" ∧
    (obtainedByMinisterOrNationalDirector ∧ inCoveredStatutoryFunctions ∧ necessaryModificationsMade ∧ 131 ≤ source ∧ source ≤ 133)

/-- Section 135. Commissioner powers apply for specified information purposes except power to impose imprisonment. -/
def commissionerInformationPowers (c : Context) (healthAuthority actingForSpecifiedInformationPurpose commissionerPower : Prop) (imprisonmentPower : Bool) : Prop :=
  c.sectionApplies "135" ∧
    (healthAuthority ∧ actingForSpecifiedInformationPurpose ∧ commissionerPower ∧ imprisonmentPower = false)

/-- Section 136. One ministerial regulatory authority concerns civil-status certificate content, transmission, preservation and use. -/
def ministerialCivilStatusReportingRegulation (c : Context) (ministerialRegulation concernsCertificateContentsOrTransmissionPreservationUse : Prop) : Prop :=
  c.sectionApplies "136" ∧
    (ministerialRegulation ∧ concernsCertificateContentsOrTransmissionPreservationUse)

/-- Section 137. Government sets statutory compensation conditions and covered vaccine list by regulation. -/
def governmentCompensationRegulation (c : Context) (governmentRegulation determinesCompensationClaimConditions listsCoveredVaccines : Prop) : Prop :=
  c.sectionApplies "137" ∧
    (governmentRegulation ∧ determinesCompensationClaimConditions ∧ listsCoveredVaccines)

/-- Section 138. Base fines of $600–$1,200 for listed failures to submit required reports or notices. -/
def requiredPublicHealthReportFine (c : Context) (failureToMakeStatutorilyRequiredReportOrNotice : Prop) (fine : Nat) : Prop :=
  c.sectionApplies "138" ∧
    (failureToMakeStatutorilyRequiredReportOrNotice ∧ 600 ≤ fine ∧ fine ≤ 1200)

/-- Section 139. Base fine of $1,000–$6,000 for verified Chapter XI obstruction offence. -/
def obstructionFine (c : Context) (withinChapterXI verifiedStatutoryOffence : Prop) (fine : Nat) : Prop :=
  c.sectionApplies "139" ∧
    (withinChapterXI ∧ verifiedStatutoryOffence ∧ 1000 ≤ fine ∧ fine ≤ 6000)

/-- Section 140. One-year limitation from prosecutor’s knowledge with five-year outer limit from offence, using verified calendar endpoints. -/
def deceptiveInformationProsecutionLimit (c : Context) (statutoryDeceptiveInformationOffence learnedBeforeProceedings : Prop) (proceedings prosecutorialAnniversary offenceFifthAnniversary : Nat) : Prop :=
  c.sectionApplies "140" ∧
    (statutoryDeceptiveInformationOffence ∧ learnedBeforeProceedings ∧ proceedings ≤ prosecutorialAnniversary ∧ proceedings ≤ offenceFifthAnniversary)

/-- Section 141. Liability for statutory participation attracts the same penalty as the underlying offence. -/
def partyToOffenceSamePenalty (c : Context) (statutoryParticipationInOffence : Prop) (penalty principalOffencePenalty : Nat) : Prop :=
  c.sectionApplies "141" ∧
    (statutoryParticipationInOffence ∧ penalty = principalOffencePenalty)

/-- Section 142. Second or subsequent offence doubles both statutory fine bounds. -/
def repeatOffenceFineBounds (c : Context) (secondOrSubsequentOffence : Prop) (baseMin baseMax newMin newMax : Nat) : Prop :=
  c.sectionApplies "142" ∧
    (secondOrSubsequentOffence ∧ newMin = 2 * baseMin ∧ newMax = 2 * baseMax)

/-- Section 166. Unamended Act references to P-35 read as L-0.2 from December 20, 2001, with the named 1992 exception. -/
def formerActReferenceInUnamendedAct (c : Context) (referenceToP35 actProvisionNotExpresslyAmended is1992Chapter57Section17 : Prop) (date : Nat) (redirectedChapter : String) : Prop :=
  c.sectionApplies "166" ∧
    (referenceToP35 ∧ actProvisionNotExpresslyAmended ∧ ¬ is1992Chapter57Section17 ∧ 20011220 ≤ date ∧ redirectedChapter = "L-0.2")

/-- Section 167. Two terminology substitutions in French Acts and regulations. -/
def frenchPublicHealthTerminology (c : Context) (frenchActOrRegulation : Prop) (former current : String) : Prop :=
  c.sectionApplies "167" ∧
    (frenchActOrRegulation ∧ ((former = "directeur de la santé publique" ∧ current = "directeur de santé publique") ∨ (former = "direction de la santé publique" ∧ current = "direction de santé publique")))

/-- Section 168. Existing surveillance systems retained and modifications must comply with the Act. -/
def preexistingSurveillanceContinuity (c : Context) (establishedByListedAuthority onApril19_2002 : Prop) (modified : Bool) (modificationConformsToAct : Prop) : Prop :=
  c.sectionApplies "168" ∧
    (establishedByListedAuthority ∧ onApril19_2002 ∧ (modified = true → modificationConformsToAct))

/-- Section 169. Legacy data forms and procedures temporarily retained outside marriage, divorce and annulment branch. -/
def legacyDataProcedureContinuity (c : Context) (legacySystemUnderP35 marriageDivorceOrAnnulmentData replacedModifiedOrEliminatedByRegulation : Prop) : Prop :=
  c.sectionApplies "169" ∧
    (legacySystemUnderP35 ∧ ¬ marriageDivorceOrAnnulmentData ∧ ¬ replacedModifiedOrEliminatedByRegulation)

/-- Section 170. Interim statutory benchmark of 1.2 mg/L until a section 57 regulation is made. -/
def interimFluorideStandard (c : Context) (section57RegulationMade : Prop) (tenthsOfMilligramPerLitre : Nat) : Prop :=
  c.sectionApplies "170" ∧
    (¬ section57RegulationMade ∧ tenthsOfMilligramPerLitre = 12)

/-- Section 171. Relevant former regulation provisions continue pending replacement or repeal, subject to exceptions. -/
def formerRegulationContinuation (c : Context) (existingP35R1Rule relatesToCoveredMatter exceptionApplies superseded : Prop) : Prop :=
  c.sectionApplies "171" ∧
    (existingP35R1Rule ∧ relatesToCoveredMatter ∧ ¬ exceptionApplies ∧ ¬ superseded)

/-- Section 172. Regional board transitional responsibility for ministerial public health program until cited paragraphs of S-4.2 take effect. -/
def regionalBoardInterimProgram (c : Context) (section371Paragraphs3And4Operative managesMinisterialProgram : Prop) : Prop :=
  c.sectionApplies "172" ∧
    (¬ section371Paragraphs3And4Operative ∧ managesMinisterialProgram)

/-- Section 173. Covered former public health motions and pending Tribunal proceedings continue under successor provisions. -/
def formerPublicHealthProceedingContinuation (c : Context) (qualifyingP35MotionBeforeCommencement pendingP35Section16_7TribunalProceeding : Prop) : Prop :=
  c.sectionApplies "173" ∧
    (qualifyingP35MotionBeforeCommencement ∨ pendingP35Section16_7TribunalProceeding)

/-- Section 174. Administrative release of specified pre-April 15, 2013 vaccination information to registry manager on either authorized path. -/
def historicalVaccinationRegistryRelease (c : Context) (informationListedUnder64 conditionsAndMannerVerified heldAndAvailableFromListedAuthority broughtToProfessionalAndValidated : Prop) (vaccinationDate : Nat) : Prop :=
  c.sectionApplies "174" ∧
    (vaccinationDate < 20130415 ∧ informationListedUnder64 ∧ conditionsAndMannerVerified ∧ (heldAndAvailableFromListedAuthority ∨ broughtToProfessionalAndValidated))

/-- Section 175. In qualifying subordinate instruments and other documents, covered P-35 references read as this Act with modifications. -/
def formerActReferenceInOtherInstruments (c : Context) (referenceToP35 qualifyingRegulationDirectiveOrDocument subjectMatterCovered adaptedAsNecessary : Prop) : Prop :=
  c.sectionApplies "175" ∧
    (referenceToP35 ∧ qualifyingRegulationDirectiveOrDocument ∧ subjectMatterCovered ∧ adaptedAsNecessary)

/-- Section 176. Minister of Health and Social Services administers the Act. -/
def responsibleMinister (c : Context) (ministerOfHealthAndSocialServicesAdministers : Prop) : Prop :=
  c.sectionApplies "176" ∧
    (ministerOfHealthAndSocialServicesAdministers)

end QuebecLaw.PublicHealth.Provisions145To189
