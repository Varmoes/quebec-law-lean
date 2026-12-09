namespace QuebecLaw.FrenchLanguage

def section63EnterpriseNameCompliant (enterpriseNameInFrench : Bool) : Bool :=
  enterpriseNameInFrench

def section64FrenchNamePrerequisiteForJuridicalPersonality (nameInFrench : Bool) : Bool :=
  nameInFrench

def section65HistoricalNameChangeRequired (nameWasNotInFrench
    incorporatingActProhibitedChange : Bool) : Bool :=
  nameWasNotInFrench && !incorporatingActProhibitedChange

def section65ChangeDeadline : Nat × Nat × Nat :=
  (1980, 12, 31)

def section66Rules63Through65Apply (nameDeclaredInChapterIIEnterpriseRegister : Bool) : Bool :=
  nameDeclaredInChapterIIEnterpriseRegister

inductive Section67SpecificElement where
  | familyName
  | placeName
  | artificialCombinationOfLettersSyllablesOrFigures
  | expressionFromAnotherLanguage
  | other
  deriving Repr, DecidableEq

def section67SpecificElementPermitted (element : Section67SpecificElement)
    (relevantLegislationAndRegulationsSatisfied : Bool) : Bool :=
  element != .other && relevantLegislationAndRegulationsSatisfied

inductive Section68NameUse where
  | accompaniedVersion (frenchAtLeastAsProminent : Bool)
  | publicSignsPostersOrCommercialAdvertising (otherLanguagePermittedBy58AndRegulations : Bool)
  | textOrDocumentDraftedExclusivelyInOtherLanguage
  deriving Repr, DecidableEq

def section68NonFrenchNameUsePermitted : Section68NameUse → Bool
  | .accompaniedVersion prominent | .publicSignsPostersOrCommercialAdvertising prominent => prominent
  | .textOrDocumentDraftedExclusivelyInOtherLanguage => true

def section68_1SignCompliant (publicSignVisibleFromOutsidePremises
    enterpriseNameContainsNonFrenchExpressionUnder67 frenchMarkedlyPredominant : Bool) : Bool :=
  !publicSignVisibleFromOutsidePremises || !enterpriseNameContainsNonFrenchExpressionUnder67 ||
    frenchMarkedlyPredominant

def section70LegacyHealthOrSocialServiceNamePermitted (healthOrSocialService
    nonFrenchNameAdoptedBefore26August1977 frenchVersionAdded : Bool) : Bool :=
  healthOrSocialService && nonFrenchNameAdoptedBefore26August1977 && frenchVersionAdded

def section71EthnicGroupOrganizationNamePermitted (nonProfit
    devotedExclusivelyToCulturalDevelopmentOrSpecificInterestsOfGroup
    nameInGroupsLanguage frenchVersionAdded : Bool) : Bool :=
  nonProfit && devotedExclusivelyToCulturalDevelopmentOrSpecificInterestsOfGroup &&
    nameInGroupsLanguage && frenchVersionAdded

inductive Section72EducationLevel where
  | kindergarten
  | elementary
  | secondary
  | other
  deriving Repr, DecidableEq

inductive Section72Institution where
  | scheduleISchoolBody
  | subsidizedAccreditedPrivateInstitution (serviceCoveredByAccreditation : Bool)
  | other
  deriving Repr, DecidableEq

def section72RuleApplies (level : Section72EducationLevel)
    (institution : Section72Institution) : Bool :=
  level != .other &&
    match institution with
    | .scheduleISchoolBody => true
    | .subsidizedAccreditedPrivateInstitution covered => covered
    | .other => false

def section72InstructionCompliant (ruleApplies instructionInFrench exceptionUnderDivision
    englishInstructionToFosterEnglishLearningUnder447Regulation : Bool) : Bool :=
  !ruleApplies || instructionInFrench || exceptionUnderDivision ||
    englishInstructionToFosterEnglishLearningUnder447Regulation

inductive Section73EligibilityBasis where
  | canadianParentEducatedInEnglish
      (sameParentIsCanadianCitizenAndReceivedElementaryInstructionInEnglishInCanada
        englishInstructionWasMajorPartOfParentsElementaryInstructionInCanada : Bool)
  | applicantChildsEducation
      (parentCanadianCitizen childReceivedOrReceivingElementaryOrSecondaryEnglishInstructionInCanada
        englishInstructionMajorPartOfChildsElementaryOrSecondaryInstructionInCanada : Bool)
  | siblingOfQualifyingChild (otherChildQualifiesUnderParagraph2 : Bool)
  | other
  deriving Repr, DecidableEq

def section73MayReceiveEnglishInstruction (requestedByOneParent : Bool)
    (basis : Section73EligibilityBasis) : Bool :=
  requestedByOneParent &&
    match basis with
    | .canadianParentEducatedInEnglish parentQualified majorPart => parentQualified && majorPart
    | .applicantChildsEducation parentCitizen englishInstruction majorPart =>
        parentCitizen && englishInstruction && majorPart
    | .siblingOfQualifyingChild siblingEligible => siblingEligible
    | .other => false

inductive Section73_1FrameworkContent where
  | rulesOrAssessmentCriteria
  | weighting
  | cutoffOrPassingScore
  | interpretivePrinciples
  | casesOrConditionsForPresumptionOrDeeming
  deriving Repr, DecidableEq

def section73_1GovernmentMaySetFramework (_content : Section73_1FrameworkContent)
    (jointRecommendationOfEducationAndFrenchLanguageMinisters : Bool) : Bool :=
  jointRecommendationOfEducationAndFrenchLanguageMinisters

def section73_1DesignatedPersonMustApplyFramework (designatedUnder75 assessmentUnder73
    applicableRegulation : Bool) : Bool :=
  designatedUnder75 && assessmentUnder73 && applicableRegulation

end QuebecLaw.FrenchLanguage
