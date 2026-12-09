namespace QuebecLaw.Persons

inductive Article144CivilStatusPublication where
  | copyOfAct
  | certificate
  | attestation
  deriving Repr, DecidableEq

inductive Article144DocumentEffect where
  | publicationRequirementsUnmet
  | publishedAuthentic
  | publishedSubjectToArticle137
  deriving Repr, DecidableEq

/-- A foreign act that remains semi-authentic under article 137 is classified
separately from the general authenticity rule. -/
def article144DocumentEffect (_document : Article144CivilStatusPublication)
    (issuedWithRegistrarsVidimus issueDateStated remainsSubjectToArticle137 : Bool) :
    Article144DocumentEffect :=
  if !issuedWithRegistrarsVidimus || !issueDateStated then .publicationRequirementsUnmet
  else if remainsSubjectToArticle137 then .publishedSubjectToArticle137
  else .publishedAuthentic

def article145MeetsCopyDefinition
    (reproducesAllCurrentStatementsAndNonexcludedNotations
      excludesRegulatedNonessentialNotations : Bool) : Bool :=
  reproducesAllCurrentStatementsAndNonexcludedNotations && excludesRegulatedNonessentialNotations

structure Article146CivilStatusCertificateFacts where
  nameAndSexDesignationStated : Bool
  birthPlaceAndDateStated : Bool
  parentNamesStated : Bool
  deathPlaceAndDateStatedIfApplicable : Bool
  marriageOrCivilUnionPlaceDateAndSpouseStatedIfApplicable : Bool
  deriving Repr

def Article146CivilStatusCertificateFacts.requirementsMet
    (facts : Article146CivilStatusCertificateFacts) : Bool :=
  facts.nameAndSexDesignationStated && facts.birthPlaceAndDateStated && facts.parentNamesStated &&
    facts.deathPlaceAndDateStatedIfApplicable &&
    facts.marriageOrCivilUnionPlaceDateAndSpouseStatedIfApplicable

inductive Article146LimitedCertificateKind where
  | birth
  | marriage
  | civilUnion
  | death
  deriving Repr, DecidableEq

def article146LimitedCertificateMayIssue (_kind : Article146LimitedCertificateKind)
    (onlyRegulationSpecifiedParticulars : Bool) : Bool :=
  onlyRegulationSpecifiedParticulars

inductive Article147AttestationContents where
  | presenceOrAbsenceOfAct
  | presenceOrAbsenceOfLegallyRequiredNotation
  | birthAttestationInformationAndNatureOfAnyChanges
  deriving Repr, DecidableEq

def article147AttestationScopeMet (detailed : Bool) (contents : Article147AttestationContents) :
    Bool :=
  match contents with
  | .presenceOrAbsenceOfAct | .presenceOrAbsenceOfLegallyRequiredNotation => !detailed
  | .birthAttestationInformationAndNatureOfAnyChanges => detailed

inductive Article148DocumentRequest where
  | copyOrCertificate (personNamedInActOrInterestEstablished : Bool)
  | attestation (factOrParticularOfCertificateKind interestEstablished : Bool)
  | detailedAttestation (requesterIsPersonWhoseBirthAttested : Bool)
  deriving Repr, DecidableEq

def article148ApplicantEligible : Article148DocumentRequest → Bool
  | .copyOrCertificate eligible => eligible
  | .attestation onCertificate interest => onCertificate || interest
  | .detailedAttestation requesterIsSubject => requesterIsSubject

def article148MayRequireIdentityOrInterestVerification
    (applicationForCopyOfActOrCertificate verificationInformationNecessary : Bool) : Bool :=
  applicationForCopyOfActOrCertificate && verificationInformationNecessary

/-- The ordinary replacement case is distinct from the adoption-specific routes. -/
def article149OriginalActCopyAvailableAfterNonAdoptionReplacement
    (newActDrawnUp requesterMentionedInNewAct : Bool) : Bool :=
  newActDrawnUp && requesterMentionedInNewAct

inductive Article149AdoptionOriginalActRequester where
  | adoptee (article583ConditionsMet : Bool)
  | firstDegreeDescendantOfDeceasedAdoptee (applicableConditionsMet : Bool)
  | designatedIdentityDisclosureAuthority (qualifyingDisclosureApplication : Bool)
  | other
  deriving Repr, DecidableEq

def article149AdoptionOriginalActCopyAvailable : Article149AdoptionOriginalActRequester → Bool
  | .adoptee conditions | .firstDegreeDescendantOfDeceasedAdoptee conditions |
    .designatedIdentityDisclosureAuthority conditions => conditions
  | .other => false

/-- Tests the authorization route for the other persons mentioned in the new
act, independently of classification of the requested copy. -/
def article149CourtAuthorizationRoute
    (otherPersonMentionedInNewAct courtVerifiedOtherLegalConditionsAndAuthorized : Bool) :
    Bool :=
  otherPersonMentionedInNewAct && courtVerifiedOtherLegalConditionsAndAuthorized

def article149AnnulledActCopyAvailable (actAnnulled interestEstablished : Bool) : Bool :=
  actAnnulled && interestEstablished

def article149_1CustomaryAdoptionCopyAvailable
    (customaryAdoptionWithSubsistingRightsAndObligations personNamedInCertificate
      interestEstablished : Bool) : Bool :=
  customaryAdoptionWithSubsistingRightsAndObligations &&
    (personNamedInCertificate || interestEstablished)

def article150RegisterConsultationAllowed (registrarAuthorized : Bool) : Bool :=
  registrarAuthorized

def article150RegistrarMustSetSafeguards (registrarAuthorizedConsultation : Bool) : Bool :=
  registrarAuthorizedConsultation

inductive Article151StaffAuthorityKind where
  | temporaryReplacement (registrarAbsentOrUnableToAct : Bool)
  | delegation (functionDelegable : Bool)
  deriving Repr, DecidableEq

def article151DesignationOrDelegationEffective
    (kind : Article151StaffAuthorityKind) (staffMember written signedByRegistrar : Bool) : Bool :=
  staffMember && written && signedByRegistrar &&
    match kind with
    | .temporaryReplacement absentOrUnable => absentOrUnable
    | .delegation delegable => delegable

def article151MustPublishDesignationOrDelegation
    (designationOrDelegationMade : Bool) : Bool :=
  designationOrDelegationMade

inductive Article151RegulatedMatter where
  | additionalParticulars
  | issuanceDuties
  | preparationAlterationOrConsultationCharges
  | feeExemptPersonsOrCategories
  deriving Repr, DecidableEq

def article151MatterDeterminedByGovernmentRegulation (_matter : Article151RegulatedMatter) :
    Bool :=
  true

inductive Article152Community where
  | cree
  | inuit
  | naskapi
  deriving Repr, DecidableEq

def article152LocalOfficerMayPerformFunctions (_community : Article152Community)
    (localRegistryOfficerOrQualifyingAppointedPublicServant functionsAuthorizedWithinRegulation :
      Bool) : Bool :=
  localRegistryOfficerOrQualifyingAppointedPublicServant && functionsAuthorizedWithinRegulation

inductive Article152MohawkAgreementProcedure where
  | marriagesSolemnizedInDefinedTerritory
  | civilStatusDeclarationsConcerningMembers
  | traditionalNamesOfCommunityMembers
  deriving Repr, DecidableEq

def article152MohawkSpecialProcedureAvailable
    (governmentAgreementWithMohawkCommunity personDesignatedByCommunity : Bool)
    (_procedure : Article152MohawkAgreementProcedure) : Bool :=
  governmentAgreementWithMohawkCommunity && personDesignatedByCommunity

def article152_1CompetentToIssueCustomaryAdoptionCertificate
    (personOrBodyDomiciledInQuebec designatedByIndigenousCommunityOrNation
      partyToAdoptionWhenCalledToAct : Bool) : Bool :=
  personOrBodyDomiciledInQuebec && designatedByIndigenousCommunityOrNation &&
    !partyToAdoptionWhenCalledToAct

inductive Article152_1AuthorityNoticeKind where
  | designation
  | cessationOfCompetence
  deriving Repr, DecidableEq

/-- For a required notice, the elapsed days are assessed under the applicable
computation rules following the relevant event. -/
def article152_1AuthorityNoticeTimely (_kind : Article152_1AuthorityNoticeKind)
    (noticeToCivilStatusRegistrarDaysAfterEvent : Option Nat) : Bool :=
  match noticeToCivilStatusRegistrarDaysAfterEvent with
  | none => false
  | some days => decide (days ≤ 30)

end QuebecLaw.Persons
