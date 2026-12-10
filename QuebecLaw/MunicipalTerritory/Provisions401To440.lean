namespace QuebecLaw.MunicipalTerritory.Provisions401To440


/-- Section 213. Personal information required on a document is public for A-2.1 purposes. -/
def documentInformationIsPublicUnderAccessAct
    (personalInformation requiredOnDocumentUnderThisAct : Prop) : Prop :=
  personalInformation ∧ requiredOnDocumentUnderThisAct

/-- Section 214. Paroisse de Notre-Dame-des-Anges deemed within Communauté métropolitaine de Québec for O-9. -/
def deemedQuebecMetropolitanTerritory
    (parishNotreDameDesAnges : Prop) : Prop :=
  parishNotreDameDesAnges

/-- Section 214.1. Gazette publication with effective date upon qualifying RCM territory change, and separate enumeration update. -/
def regionalTerritoryDescriptionPublicationCompliant
    (qualifyingTerritorialChange changesRegionalTerritory publishedNewDescriptionInGazette includesEffectiveDateNotice : Prop) : Prop :=
  qualifyingTerritorialChange ∧ changesRegionalTerritory → publishedNewDescriptionInGazette ∧ includesEffectiveDateNotice

/-- Section 214.2. Government order changes must be authorized, with clerical error and obvious omission exceptions. -/
def governmentOrderAmendmentAllowed
    (orderUnderAct correctsWritingError suppliesObviousOmission amendmentWithinStatutoryAuthority : Prop) : Prop :=
  orderUnderAct ∧ (correctsWritingError ∨ suppliesObviousOmission ∨ amendmentWithinStatutoryAuthority)

/-- Section 214.2.1. Conditions may set current or future roll duration for partial territorial changes. -/
def assessmentRollDurationTermsAllowed
    (coveredOrderAnnexationBylawOrAgreement territorialChangeAffectsPartOfAssessmentJurisdiction concernsCurrentOrFutureRollOfBody : Prop) : Prop :=
  coveredOrderAnnexationBylawOrAgreement ∧ territorialChangeAffectsPartOfAssessmentJurisdiction ∧ concernsCurrentOrFutureRollOfBody

/-- Section 214.3. Transitional rules and derogations, with special section 108 conditions exempted from transitional duration. -/
def transitionRuleOrDerogationAllowed
    (coveredInstrumentOrSection210ThreeNineCondition createsMunicipalRuleOrDerogatesFromCoveredSource ensuresTransition : Prop) : Prop :=
  coveredInstrumentOrSection210ThreeNineCondition ∧ createsMunicipalRuleOrDerogatesFromCoveredSource ∧ ensuresTransition

/-- Section 214.4. Section 110.2 applies through a deemed published joint application. -/
def section110TwoAppliesToSpecialAmalgamation
    (localMunicipality amalgamationUnderUncommencedSpecialAct amalgamationUnderMinisterProposedSpecialLegislation : Prop) : Prop :=
  localMunicipality ∧ (amalgamationUnderUncommencedSpecialAct ∨ amalgamationUnderMinisterProposedSpecialLegislation)

/-- Section 214.1. Constitution, amalgamation or name changes that affect the
enumeration require a replacement enumeration and same effective-date notice. -/
def regionalMunicipalityEnumerationPublicationCompliant (qualifyingConstitutionAmalgamationOrRename
    changesMunicipalityEnumeration publishedReplacementEnumerationInGazette
    includesEffectiveDateNotice : Prop) : Prop :=
  qualifyingConstitutionAmalgamationOrRename ∧ changesMunicipalityEnumeration →
    publishedReplacementEnumerationInGazette ∧ includesEffectiveDateNotice

/-- Section 214.3. Terms in a section 108 order on the specified subjects need
not be limited to a transitional duration. -/
def section108TermsNotLimitedToTransition (section108Order
    subjectUnder108ThirdParagraphOneThroughSevenOr86One : Prop) : Prop :=
  section108Order ∧ subjectUnder108ThirdParagraphOneThroughSevenOr86One

end QuebecLaw.MunicipalTerritory.Provisions401To440
