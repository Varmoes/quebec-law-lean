namespace QuebecLaw.ProfessionalCode.TrainingCoordinationAndOrderScope

/-- Section 16.24. Training within the Hub’s mandate. -/
def hubTrainingScope
    (orderRequiresTraining underListedRegulatoryAuthority : Prop) : Prop :=
  orderRequiresTraining ∧ underListedRegulatoryAuthority

/-- Section 16.25. Chair and member designation. -/
def hubConstitution
    (officeChairPresides otherMembersDesignatedByGovernmentAfterOfficeConsultation : Prop) : Prop :=
  officeChairPresides ∧ otherMembersDesignatedByGovernmentAfterOfficeConsultation

/-- Section 16.26. Annual report and public posting. -/
def hubReport
    (annualGovernmentReport publishedOnOfficeSite : Prop) : Prop :=
  annualGovernmentReport ∧ publishedOnOfficeSite

/-- Section 16.27. Written follow-up to training recommendations. -/
def recommendationResponse
    (daysAfterReceipt : Nat)
    (writtenResponse declines reasonsIncluded : Prop) : Prop :=
  daysAfterReceipt ≤ 60 ∧ writtenResponse ∧ (declines → reasonsIncluded)

/-- Section 17. Statutory names. -/
def interprofessionalCouncilName
    (name : String) : Prop :=
  name = "Conseil interprofessionnel du Québec" ∨ name = "Québec Interprofessional Council"

/-- Section 18. Legal personality. -/
def councilLegalPerson
    (isCouncil isLegalPerson : Prop) : Prop :=
  isCouncil → isLegalPerson

/-- Section 19. Mandatory advice on matters referred by Minister. -/
def councilAdviceDuty
    (referredByMinister adviceProvided : Prop) : Prop :=
  referredByMinister → adviceProvided

/-- Section 19.1. Minister-set deadline for Council advice. -/
def referredAdviceTiming
    (givenWithinMinisterDeadline : Prop) : Prop :=
  givenWithinMinisterDeadline

/-- Section 20. Order representation. -/
def orderRepresentationOnCouncil
    (orderPresidentRepresents boardDesignatedMemberRepresents : Prop) : Prop :=
  orderPresidentRepresents ∨ boardDesignatedMemberRepresents

/-- Section 20.1. Commencement on fifteenth day after adoption. -/
def councilAffairsBylawCommencement
    (daysAfterAdoption : Nat) : Prop :=
  daysAfterAdoption = 15

/-- Section 21. Order’s annual contribution. -/
def annualContribution
    (isOrder madeAnnualRequiredContribution : Prop) : Prop :=
  isOrder → madeAnnualRequiredContribution

/-- Section 22. Report to Minister and tabling rules. -/
def councilAnnualReport
    (submittedBySeptemberThirty assemblyInSession tabledInSession : Prop)
    (tabledWithinThirtyDaysOfNextOpening : Prop) : Prop :=
  submittedBySeptemberThirty ∧ (assemblyInSession → tabledInSession) ∧ (¬ assemblyInSession → tabledWithinThirtyDaysOfNextOpening)

/-- Section 23. Principal function and practice supervision. -/
def orderPublicProtection
    (principalFunctionPublicProtection supervisesMemberPractice : Prop) : Prop :=
  principalFunctionPublicProtection ∧ supervisesMemberPractice

/-- Section 24. Constitutional routes for Schedule I listings. -/
def orderConstitutionRoute
    (firstScheduleParagraph : Bool)
    (constitutedBySpecialAct constitutedUnderCode : Prop) : Prop :=
  if firstScheduleParagraph then constitutedBySpecialAct else constitutedUnderCode

/-- Section 25. Listed formation or integration factors. -/
def orderFormationConsiderations
    (consideredKnowledgeAutonomyRelationshipHarmAndConfidentiality : Prop) : Prop :=
  consideredKnowledgeAutonomyRelationshipHarmAndConfidentiality

/-- Section 26. Conditions for exclusive practice. -/
def exclusivePracticeGrant
    (grantedByAct qualifiedMembersNecessaryForPublicProtection : Prop) : Prop :=
  grantedByAct ∧ qualifiedMembersNecessaryForPublicProtection

/-- Section 27. Conditions before letters patent constitution. -/
def constitutionByLettersPatent
    (daysAfterPublication : Nat)
    (publicProtectionRequiresTitle consultedOfficeAndCouncil gazettePublicationWithNotice : Prop) : Prop :=
  publicProtectionRequiresTitle ∧ consultedOfficeAndCouncil ∧ gazettePublicationWithNotice ∧ 60 ≤ daysAfterPublication

/-- Section 27.1. Amendment before expiry. -/
def supplementaryLettersPatent
    (beforeOriginalCeases adaptedSection27Requirements : Prop) : Prop :=
  beforeOriginalCeases ∧ adaptedSection27Requirements

/-- Section 27.2. Consultation, notice and waiting period for amalgamation or integration. -/
def amalgamationOrIntegration
    (daysAfterPublication : Nat)
    (gazettePublicationWithNotice appropriateConsultationCompleted publicProtectionGround : Prop) : Prop :=
  gazettePublicationWithNotice ∧ 60 ≤ daysAfterPublication ∧ appropriateConsultationCompleted ∧ publicProtectionGround

/-- Section 27.3. Amendment before expiry. -/
def amendAmalgamationOrIntegration
    (beforeOrderCeases adaptedSection27Point2Requirements : Prop) : Prop :=
  beforeOrderCeases ∧ adaptedSection27Point2Requirements

/-- Section 28. Membership and legal personality. -/
def orderCorporateStatus
    (consistsOfProfessionalMembers isLegalPerson : Prop) : Prop :=
  consistsOfProfessionalMembers ∧ isLegalPerson

/-- Section 29. Disposal trigger for unused immovable property. -/
def immovableDisposalDuty
    (consecutiveUnusedYears : Nat) : Prop :=
  7 ≤ consecutiveUnusedYears

/-- Section 30. Restriction on protected order designation. -/
def orderDesignation
    (usesProtectedDesignation coveredByCodeAsOrder : Prop) : Prop :=
  usesProtectedDesignation → coveredByCodeAsOrder

/-- Section 30.1. Prohibition on misleading presentation as an order. -/
def misleadingOrderAppearance
    (appearsToActAsOrder isOrder : Prop) : Prop :=
  appearsToActAsOrder ∧ ¬ isOrder

/-- Section 31. Division II definition. -/
def exclusivePracticeDivisionScope
    (listedInFirstScheduleParagraph : Prop) : Prop :=
  listedInFirstScheduleParagraph

/-- Section 32. Credential gate for acts and representations covered by section 32. -/
def exclusivePracticeCredentialGate
    (validAppropriatePermit enrolledInIssuingOrder legallyPermitted : Prop) : Prop :=
  (validAppropriatePermit ∧ enrolledInIssuingOrder) ∨ legallyPermitted

/-- Section 34. Regulated exception to section 32. -/
def section32RegulatoryException
    (compliesWithSection94HRegulation : Prop) : Prop :=
  compliesWithSection94HRegulation

/-- Section 35. Division III definition. -/
def reservedTitleDivisionScope
    (listedInSecondScheduleParagraph constitutedUnderSection27 : Prop) : Prop :=
  listedInSecondScheduleParagraph ∨ constitutedUnderSection27

/-- Section 36. Credential gate for protected uses under section 36. -/
def reservedTitleCredentials
    (validPermitForTitle enrolledInRelevantOrder : Prop) : Prop :=
  validPermitForTitle ∧ enrolledInRelevantOrder

/-- Section 37. Framework for activities described by section 37. -/
def describedProfessionalActivities
    (memberOfRelevantOrder activityWithinListedScope : Prop) : Prop :=
  memberOfRelevantOrder ∧ activityWithinListedScope

/-- Section 37.1. Framework for reserved activities within section 37. -/
def reservedActivities
    (memberOfRelevantOrder activityWithinSection37Scope activityWithinApplicableReservation : Prop) : Prop :=
  memberOfRelevantOrder ∧ activityWithinSection37Scope ∧ activityWithinApplicableReservation

/-- Section 37.2. Credential gate for acts and representations covered by section 37.2. -/
def reservedActivityCredentialGate
    (validAppropriatePermit enrolledInIssuingOrder legallyPermitted : Prop) : Prop :=
  (validAppropriatePermit ∧ enrolledInIssuingOrder) ∨ legallyPermitted

/-- Section 38. Sources of described activities protected from exclusivity inference. -/
def describedActivityBasis
    (describedInSection37 describedInLettersPatent describedInAmalgamationOrIntegrationOrder : Prop) : Prop :=
  describedInSection37 ∨ describedInLettersPatent ∨ describedInAmalgamationOrIntegrationOrder

/-- Section 39.2. Order indices for special-activity division. -/
def specialDivisionScope
    (index : Nat)
    (firstParagraph : Bool) : Prop :=
  if firstParagraph then index ∈ [10, 11, 14, 17, 22, 25] else index ∈ [2, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15, 16, 20]

/-- Section 39.3. Domestic and out-of-province authority for prescriptions. -/
def prescriptionAuthority
    (authorizedUnderQuebecLaw authorizedInOtherProvinceOrTerritory wouldBeAuthorizedInQuebec : Prop) : Prop :=
  authorizedUnderQuebecLaw ∨ (authorizedInOtherProvinceOrTerritory ∧ wouldBeAuthorizedInQuebec)

/-- Section 39.4. Relationship gate for listed ancillary activities. -/
def ancillaryProfessionalPractice
    (listedInformationPromotionOrPreventionActivity relatedToMemberProfessionalActivities : Prop) : Prop :=
  listedInformationPromotionOrPreventionActivity ∧ relatedToMemberProfessionalActivities

/-- Section 39.5. Regulated exception to section 37.2. -/
def section37Point2RegulatoryException
    (compliesWithSection94HRegulation : Prop) : Prop :=
  compliesWithSection94HRegulation

end QuebecLaw.ProfessionalCode.TrainingCoordinationAndOrderScope
