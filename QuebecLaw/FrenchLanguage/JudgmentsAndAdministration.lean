namespace QuebecLaw.FrenchLanguage

inductive WrittenJudgmentLanguage where
  | english
  | french
  | other
  deriving Repr, DecidableEq

inductive JudgmentTranslationDuty where
  | attachFrenchImmediately
  | translateIntoFrenchOnRequest
  | translateIntoEnglishOnPartyRequest
  | noDutyEstablishedUnderSection
  deriving Repr, DecidableEq

/-- Assumes a written judgment of a court of justice, or a qualifying decision
to which this rule applies with the necessary modifications under section 11. -/
def section10TranslationDuty (language : WrittenJudgmentLanguage)
    (terminatesProceedingOrOfPublicInterest anyPersonRequested partyRequested : Bool) :
    JudgmentTranslationDuty :=
  match language with
  | .english =>
      if terminatesProceedingOrOfPublicInterest then .attachFrenchImmediately
      else if anyPersonRequested || partyRequested then .translateIntoFrenchOnRequest
      else .noDutyEstablishedUnderSection
  | .french =>
      if partyRequested then .translateIntoEnglishOnPartyRequest
      else .noDutyEstablishedUnderSection
  | .other => .noDutyEstablishedUnderSection

def section10TranslationCostBearerQualifies
    (governmentDepartmentOrBodyMakesTranslationOrFundsCourtFunctions : Bool) : Bool :=
  governmentDepartmentOrBodyMakesTranslationOrFundsCourtFunctions

def section11Section10AppliesWithAdaptations
    (decisionInExerciseOfQualifyingAdjudicativeFunction agencyOrGovernmentOrMinisterAppointeeActingWithinAgency :
      Bool) : Bool :=
  decisionInExerciseOfQualifyingAdjudicativeFunction &&
    agencyOrGovernmentOrMinisterAppointeeActingWithinAgency

def section12NonFrenchProficiencyRequirementPermitted
    (ministerOfJusticeConsultedMinisterOfFrenchLanguage
      ministerOfJusticeConsidersNecessaryAndReasonableMeansUsedToAvoid : Bool) : Bool :=
  ministerOfJusticeConsultedMinisterOfFrenchLanguage &&
    ministerOfJusticeConsidersNecessaryAndReasonableMeansUsedToAvoid

inductive CivilAdministrationAdjudicatorAppointment where
  | governmentOrMinisterAppointee
      (responsibleMinisterConsultedFrenchLanguageMinister
        responsibleMinisterConsidersNecessaryAndReasonableMeansUsedToAvoid : Bool)
  | nationalAssemblyAppointeeToAccessToInformationCommission
      (frenchLanguageCommissionerConsidersNecessaryAndReasonableMeansUsedToAvoid : Bool)
  | other
  deriving Repr, DecidableEq

/-- Applies to a requirement for knowledge or a specified level of a language other than French. -/
def section13NonFrenchProficiencyRequirementPermitted :
    CivilAdministrationAdjudicatorAppointment → Bool
  | .governmentOrMinisterAppointee consulted considered => consulted && considered
  | .nationalAssemblyAppointeeToAccessToInformationCommission considered => considered
  | .other => false

structure CivilAdministrationFrenchExemplarityFacts where
  usesFrenchExemplarily : Bool
  promotesQualityAndDevelopmentInQuebecAndProtectsFrench : Bool
  takesNecessaryMeasuresToMeetCharterObligations : Bool
  adoptedExemplarityObjectives : Bool
  establishedIndicatorsToMeasureAchievement : Bool
  deriving Repr

def CivilAdministrationFrenchExemplarityFacts.section13_1RequirementsMet
    (facts : CivilAdministrationFrenchExemplarityFacts) : Bool :=
  facts.usesFrenchExemplarily && facts.promotesQualityAndDevelopmentInQuebecAndProtectsFrench &&
    facts.takesNecessaryMeasuresToMeetCharterObligations && facts.adoptedExemplarityObjectives &&
    facts.establishedIndicatorsToMeasureAchievement

/-- Tests the section ranges reserved by the writing rule. A whole number has subnumber zero. -/
def section13_2WritingGovernedByListedProvision (sectionNumber decimalSubnumber : Nat) : Bool :=
  decide ((14 ≤ sectionNumber ∧ sectionNumber < 19) ∨
    (sectionNumber = 19 ∧ decimalSubnumber = 0) ∨
    (sectionNumber = 21 ∧ decimalSubnumber ≤ 12) ∨
    (sectionNumber = 22 ∧ decimalSubnumber ≤ 1) ∨
    (sectionNumber = 27 ∧ decimalSubnumber = 0))

def section13_2WritingDefaultMet
    (writingSituationGovernedByListedProvision usesExclusivelyFrench : Bool) : Bool :=
  writingSituationGovernedByListedProvision || usesExclusivelyFrench

def section13_2OralDefaultMet (usesExclusivelyFrench mayWriteInOtherLanguageUnderDivision
    personOrallyRequestedOtherLanguage agencySeeksEligibilityInformation : Bool) : Bool :=
  usesExclusivelyFrench || mayWriteInOtherLanguageUnderDivision ||
    (personOrallyRequestedOtherLanguage && agencySeeksEligibilityInformation)

def section13_2NoSystematicUseMet (otherLanguagePermitted
    agencyConsidersExclusiveFrenchPossible usesExclusivelyFrench : Bool) : Bool :=
  !(otherLanguagePermitted && agencyConsidersExclusiveFrenchPossible) || usesExclusivelyFrench

def section14FrenchNameOnlyRequired (governmentDepartmentAdministrationAgencyOrItsService : Bool) :
    Bool :=
  governmentDepartmentAdministrationAgencyOrItsService

inductive CivilAdministrationWrittenRecipient where
  | otherGovernment
  | legalPersonEstablishedInQuebec
  | enterpriseOperatorCoveredBySection16_1
  | other
  deriving Repr, DecidableEq

/-- The XML reports a suspension for English-language school boards, except
where a partner or contracting party requires use of the official language.
The input asks whether this judicial suspension is applicable at the relevant date. -/
def sections16And16_1SchoolBoardSuspensionApplies (englishLanguageSchoolBoard
    relevantSuspensionInForce partnerOrContractingPartyRequiresOfficialLanguage : Bool) : Bool :=
  englishLanguageSchoolBoard && relevantSuspensionInForce &&
    !partnerOrContractingPartyRequiresOfficialLanguage

inductive CivilAdministrationWrittenLanguageRequirement where
  | frenchAlone
  | frenchWithAdditionalLanguagePermitted
  | suspendedUnderReportedOrder
  | noRuleEstablishedUnderTheseSections
  deriving Repr, DecidableEq

def sections16And16_1WritingRequirement (recipient : CivilAdministrationWrittenRecipient)
    (schoolBoardSuspensionApplies regulationAllowsAdditionalLanguage : Bool) :
    CivilAdministrationWrittenLanguageRequirement :=
  if recipient == .other then .noRuleEstablishedUnderTheseSections
  else if schoolBoardSuspensionApplies then .suspendedUnderReportedOrder
  else if regulationAllowsAdditionalLanguage then .frenchWithAdditionalLanguagePermitted
  else .frenchAlone

end QuebecLaw.FrenchLanguage
