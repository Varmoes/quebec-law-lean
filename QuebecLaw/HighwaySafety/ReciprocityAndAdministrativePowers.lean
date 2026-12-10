namespace QuebecLaw.HighwaySafety.ReciprocityAndAdministrativePowers

/-- Section 592.5. Notice and privacy requirements for photographic proof. -/
def approvedPhotoNotice
    (approvedPhotoProof deliveredStatementAndPhotoToProperRecipientAtLastAddress photoShowsPlaceDateTimeAndPlate : Prop)
    (occupantsNotVisible : Prop) : Prop :=
  approvedPhotoProof ∧ deliveredStatementAndPhotoToProperRecipientAtLastAddress ∧ photoShowsPlaceDateTimeAndPlate ∧ occupantsNotVisible

/-- Section 594. Authority to sign and certify required documents. -/
def authorizedProsecutionSignature
    (authorizedByDirectorOfCriminalAndPenalProsecutions requiredChapterDocument : Prop) : Prop :=
  authorizedByDirectorOfCriminalAndPenalProsecutions ∧ requiredChapterDocument

/-- Section 595. Rebuttable proof of ownership by Société document. -/
def registrationOwnershipProof
    (societeAttestedOwnershipMatchingPlate documentFiled contraryEvidence : Prop) : Prop :=
  societeAttestedOwnershipMatchingPlate ∧ documentFiled ∧ ¬ contraryEvidence

/-- Section 595.1. Legal approval and verification requirements for prescribed photograph device. -/
def approvedTollPhotoDevice
    (approvedByTransportMinister applicableVerificationOrCertificationMet canDeterminePlaceDateTime : Prop) : Prop :=
  approvedByTransportMinister ∧ applicableVerificationOrCertificationMet ∧ canDeterminePlaceDateTime

/-- Section 595.2. Rebuttable proof of road presence and displayed information. -/
def tollPhotoRebuttableProof
    (prosecutionUnder417Point2 platePhotoFromApprovedDevice contraryEvidence : Prop) : Prop :=
  prosecutionUnder417Point2 ∧ platePhotoFromApprovedDevice ∧ ¬ contraryEvidence

/-- Section 596.1. Party liability through participation. -/
def partyToCoveredOffence
    (underlyingCoveredOffence counselsEncouragesIncitesOrAids : Prop) : Prop :=
  underlyingCoveredOffence ∧ counselsEncouragesIncitesOrAids

/-- Section 596.2. Deemed participation in legal person’s offence. -/
def corporateOffenceParticipation
    (legalPersonCommittedCoveredOffence actorWithinCoveredRole prescribedAuthorizedConsentedAcquiescedOrParticipated : Prop) : Prop :=
  legalPersonCommittedCoveredOffence ∧ actorWithinCoveredRole ∧ prescribedAuthorizedConsentedAcquiescedOrParticipated

/-- Section 596.3. Proof of notice in specified inspection proceedings. -/
def noticeProofForInspectionOffence
    (prosecutionUnder523Or539Point1 filedSignedDuplicateAttestsDelivery : Prop) : Prop :=
  prosecutionUnder523Or539Point1 ∧ filedSignedDuplicateAttestsDelivery

/-- Section 596.4. Proof of notice under section 531. -/
def noticeProofForRepairOffence
    (prosecutionUnder531 filedSignedDuplicateAttestsDelivery : Prop) : Prop :=
  prosecutionUnder531 ∧ filedSignedDuplicateAttestsDelivery

/-- Section 597. Territorial authority for municipal and specified Indigenous prosecutions. -/
def territorialProsecutionAuthority
    (municipalOffenceOnOwnTerritory territoryCoveredBySecondParagraphAgreement listedIndigenousProsecutor : Prop)
    (governmentAgreementAuthorizes withinApplicableTerritory : Prop) : Prop :=
  (municipalOffenceOnOwnTerritory ∧ ¬ territoryCoveredBySecondParagraphAgreement) ∨ (listedIndigenousProsecutor ∧ governmentAgreementAuthorizes ∧ withinApplicableTerritory)

/-- Section 597.1. Exclusion of section 597 for detection-system prosecutions. -/
def detectionProsecutionExclusion
    (prosecutionForDetectionSystemPhotographedOffence : Prop) : Prop :=
  prosecutionForDetectionSystemPhotographedOffence

/-- Section 597.2. Section 597 exclusion for toll offence. -/
def tollProsecutionExclusion
    (prosecutionUnder417Point2 : Prop) : Prop :=
  prosecutionUnder417Point2

/-- Section 598. Municipal court venue for Code offence. -/
def municipalCourtVenue
    (offenceWithinMunicipality competentMunicipalCourtExists : Prop) : Prop :=
  offenceWithinMunicipality ∧ competentMunicipalCourtExists

/-- Section 601.1. Sections 112, 587.1 and 649 apply as stipulated. -/
def incorporatedIndigenousAgreementRules
    (indigenousEntityHasProsecutionRightsAgreement applicableAgreementTermsSatisfied : Prop) : Prop :=
  indigenousEntityHasProsecutionRightsAgreement ∧ applicableAgreementTermsSatisfied

/-- Section 602. Adapted city charter procedure in place of sections 575–590. -/
def cityCharterProcedure
    (proceedingByQuebecCityOrMontreal : Prop) : Prop :=
  proceedingByQuebecCityOrMontreal

/-- Section 602.1. Scope of supplementary procedural chapter. -/
def supplementaryDetectionRules
    (offenceOrFailureObservedByDetectionSystem : Prop) : Prop :=
  offenceOrFailureObservedByDetectionSystem

/-- Section 602.2. Admissibility in designated proceeding types. -/
def detectionPhotoAdmissible
    (photoOrSeriesTakenByDetectionSystem coveredPenalProsecution coveredMonetaryAdministrativePenaltyProceeding : Prop) : Prop :=
  photoOrSeriesTakenByDetectionSystem ∧ (coveredPenalProsecution ∨ coveredMonetaryAdministrativePenaltyProceeding)

/-- Section 602.3. When public-highway designation must be proven. -/
def designationProofRequired
    (noticeDays : Nat)
    (allegedMinisterialDesignation personNamedInStatementOrClaimRequestsProof prosecutorOrSocieteWaivedNotice : Prop) : Prop :=
  allegedMinisterialDesignation ∧ personNamedInStatementOrClaimRequestsProof ∧ (30 ≤ noticeDays ∨ prosecutorOrSocieteWaivedNotice)

/-- Section 602.4. Photograph contents and privacy, with separately commenced extension. -/
def photoPrivacyRequirement
    (prescribedElementsShown occupantsNotIdentifiable otherPersonClauseVerifiedInForce : Prop)
    (otherPeopleNotIdentifiable : Prop) : Prop :=
  prescribedElementsShown ∧ occupantsNotIdentifiable ∧ (otherPersonClauseVerifiedInForce → otherPeopleNotIdentifiable)

/-- Section 602.5. Owner exemption for listed vehicles from conviction and administrative monetary penalty. -/
def listedVehicleOwnerExemption
    (ownerOfListedVehicle observationByDetectionSystemPhotograph : Prop) : Prop :=
  ownerOfListedVehicle ∧ observationByDetectionSystemPhotograph

/-- Section 602.6. Exception to default absence of demerit points. -/
def demeritPointsException
    (driverIntercepted driverServedStatementForObservedOffence : Prop) : Prop :=
  driverIntercepted ∧ driverServedStatementForObservedOffence

/-- Section 602.7. Bar on specified relief on sole signage ground. -/
def noReliefSolelyForSignIssue
    (coveredDetectionCase soleGroundIsMissingOrInadequateSignage : Prop) : Prop :=
  coveredDetectionCase ∧ soleGroundIsMissingOrInadequateSignage

end QuebecLaw.HighwaySafety.ReciprocityAndAdministrativePowers
