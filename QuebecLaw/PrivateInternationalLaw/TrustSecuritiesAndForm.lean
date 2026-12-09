namespace QuebecLaw.PrivateInternationalLaw

structure TrustConnections (Law : Type) where
  administration : Law → Prop
  propertyLocation : Law → Prop
  trusteeResidenceOrEstablishment : Law → Prop
  objectsOfTrust : Law → Prop
  placesObjectsFulfilled : Law → Prop

/-- The closest-connection assessment remains a legal input, including factors beyond those listed. -/
def article3107_closestConnectionFallback {Law : Type}
    (expresslyDesignated certainlyInferred providesForTrusts : Law → Prop)
    (connections : TrustConnections Law) (mostCloselyConnected : TrustConnections Law → Law → Prop)
    (applicable : Law) : Prop :=
  (¬ ∃ law, (expresslyDesignated law ∨ certainlyInferred law) ∧ providesForTrusts law) ∧
  mostCloselyConnected connections applicable

def article3107_distinctAspectLawPermitted (severable : Prop) : Prop := severable

inductive TrustQuestionKind where
  | validity | administration

def article3108_characterizationByTrustLaw {Law : Type}
    (trustLaw : Law) (characterizesAs : Law → TrustQuestionKind → Prop)
    (kind : TrustQuestionKind) : Prop :=
  characterizesAs trustLaw kind

inductive TrustLawReplacementTarget where
  | wholeTrust | severableAspect

def article3108_replacementAllowed {Law : Type} (trustLaw currentTargetLaw replacement : Law)
    (target : TrustLawReplacementTarget) (differentState : Law → Law → Prop)
    (permitsWithConditionsSatisfied : Law → TrustLawReplacementTarget → Law → Prop) : Prop :=
  differentState currentTargetLaw replacement ∧ permitsWithConditionsSatisfied trustLaw target replacement

inductive SecuritiesIssuer (Law : Type) where
  | constituted (constitutingLaw : Law) (headOfficeUnitLaw : Option Law)
  | state (stateLaw : Law) (hasDistinctLegislativeUnits : Bool)

def article3108_1_securityValidityLaw {Law : Type} : SecuritiesIssuer Law → Law
  | .constituted law _ | .state law _ => law

inductive IssuerMatter where
  | transferRegistrationRightsAndDuties | transferRegistrationValidity
  | issuerDutyToAdverseClaimant | adverseClaimAgainstRegisteredTransferee
  | adverseClaimAgainstControllerOfUncertificatedSecurity

/-- An optional specified law represents a designation permitted by the governing State law. -/
def article3108_2_constitutedIssuerMatterLaw {Law : Type}
    (constitutingLaw : Law) (headOfficeUnitLaw permittedSpecifiedLaw : Option Law)
    (_matter : IssuerMatter) : Law :=
  permittedSpecifiedLaw.getD (headOfficeUnitLaw.getD constitutingLaw)

def article3108_3_stateIssuerMatterLaw {Law : Type} (stateLaw : Law)
    (permittedSpecifiedLaw : Option Law) (_matter : IssuerMatter) : Law :=
  permittedSpecifiedLaw.getD stateLaw

def article3108_4_quebecIssuerMaySpecifyLaw
    (quebecStateIssuer constitutedUnderQuebecLaw : Prop) : Prop :=
  quebecStateIssuer ∨ constitutedUnderQuebecLaw

def article3108_5_otherDefectOrDefenceLaw {Law : Type} (issuer : SecuritiesIssuer Law)
    (stateDesignation : Option Law) : Law :=
  match issuer with
  | .constituted law unitLaw => unitLaw.getD law
  | .state law true => stateDesignation.getD law
  | .state law false => law

def article3108_6_certificatedDeliveryAdverseClaimLaw {Law : Type}
    (lawAtCertificateLocation : Nat → Law) (deliveryTime : Nat) : Law :=
  lawAtCertificateLocation deliveryTime

inductive SecuritiesAccountMatter where
  | entitlementAcquisition | intermediaryAndHolderRightsAndDuties | intermediaryDutyToClaimant
  | adverseClaimAgainstIntermediaryAcquirer | adverseClaimAgainstHolderAcquirer

structure SecuritiesAccountConnections (Law : Type) where
  expresslySpecifiedMatterLaw : SecuritiesAccountMatter → Option Law
  expresslySpecifiedActLaw : Option Law
  expresslyNamedEstablishmentLaw : Option Law
  accountStatementEstablishmentLaw : Option Law
  decisionCentreLaw : Law

def article3108_7_securitiesAccountLaw {Law : Type}
    (connections : SecuritiesAccountConnections Law) (matter : SecuritiesAccountMatter) : Law :=
  (connections.expresslySpecifiedMatterLaw matter).getD
    (connections.expresslySpecifiedActLaw.getD
      (connections.expresslyNamedEstablishmentLaw.getD
        (connections.accountStatementEstablishmentLaw.getD connections.decisionCentreLaw)))

inductive EncumberedSecuritiesAsset where
  | certificatedSecurity | uncertificatedSecurity | securityEntitlement

structure EncumberingSecurityConnections (Law : Type) where
  certificateLocationLaw : Law
  issuerMattersLaw : Law
  entitlementAcquisitionLaw : Law

def article3108_8_assetBasedLaw {Law : Type}
    (asset : EncumberedSecuritiesAsset) (connections : EncumberingSecurityConnections Law) : Law :=
  match asset with
  | .certificatedSecurity => connections.certificateLocationLaw
  | .uncertificatedSecurity => connections.issuerMattersLaw
  | .securityEntitlement => connections.entitlementAcquisitionLaw

def article3108_8_validityLaw {Law : Type} (asset : EncumberedSecuritiesAsset)
    (connectionsAt : Nat → EncumberingSecurityConnections Law) (creationTime : Nat) : Law :=
  article3108_8_assetBasedLaw asset (connectionsAt creationTime)

inductive EncumberingSecurityPublicationQuestion where
  | publicationByRegistration | publicationByGrantAloneWithoutDeliveryByIntermediary
  | otherPublication | publicationEffects

def article3108_8_publicationLaw {Law : Type} (asset : EncumberedSecuritiesAsset)
    (connections : EncumberingSecurityConnections Law) (grantorDomicileLaw : Law)
    (question : EncumberingSecurityPublicationQuestion) : Law :=
  match question with
  | .publicationByRegistration | .publicationByGrantAloneWithoutDeliveryByIntermediary =>
    grantorDomicileLaw
  | .otherPublication | .publicationEffects => article3108_8_assetBasedLaw asset connections

def article3109_juridicalActFormValid
    (meetsPlaceOfActLaw meetsSubstantiveLaw meetsPropertyLocationLawAtConclusion
      meetsPartyDomicileLawAtConclusion : Prop) : Prop :=
  meetsPlaceOfActLaw ∨ meetsSubstantiveLaw ∨ meetsPropertyLocationLawAtConclusion ∨
    meetsPartyDomicileLawAtConclusion

def article3109_additionalTestamentaryFormValid
    (meetsDomicileLawAtDisposition meetsNationalityLawAtDisposition meetsDomicileLawAtDeath
      meetsNationalityLawAtDeath : Prop) : Prop :=
  meetsDomicileLawAtDisposition ∨ meetsNationalityLawAtDisposition ∨ meetsDomicileLawAtDeath ∨
    meetsNationalityLawAtDeath

def article3110_actOutsideQuebecMayBeReceived
    (beforeQuebecNotary quebecRealRightSubject ordinaryBusinessOfQuebecEnterprise
      partyDomiciledInQuebec partyConstitutedInQuebec : Prop) : Prop :=
  beforeQuebecNotary ∧
    (quebecRealRightSubject ∨ ordinaryBusinessOfQuebecEnterprise ∨ partyDomiciledInQuebec ∨
      partyConstitutedInQuebec)

end QuebecLaw.PrivateInternationalLaw
