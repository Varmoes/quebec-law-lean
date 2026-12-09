namespace QuebecLaw.FrenchLanguage

inductive CoveredHigherEducationLanguageCategory where
  | french | english
  deriving DecidableEq

def section88_0_1_classifiedInstitution
    (collegeInstruction privateUnaccredited governmentBody listedUniversityInstitution : Prop) :
    Prop :=
  (collegeInstruction ∧ ¬ privateUnaccredited ∧ ¬ governmentBody) ∨ listedUniversityInstitution

def section88_0_1_languageCategory (bothMinistersDesignateEnglish : Bool) :
    CoveredHigherEducationLanguageCategory :=
  if bothMinistersDesignateEnglish then .english else .french

def section88_0_2_instructionLanguageCondition
    (inFrench otherwisePermittedUnderSubdivision inEnglish : Prop) :
    CoveredHigherEducationLanguageCategory → Prop
  | .french => inFrench ∨ otherwisePermittedUnderSubdivision
  | .english => inEnglish ∨ inFrench

def section88_0_2_requiredCoursesCompleted (qualifyingFrenchTaughtCourses additionalFrenchCourses : Nat)
    (eligibleForEnglish institutionPermitsSubstitution : Prop) : Prop :=
  3 ≤ qualifyingFrenchTaughtCourses ∨
    (eligibleForEnglish ∧ institutionPermitsSubstitution ∧ 3 ≤ additionalFrenchCourses)

def section88_0_2_institutionMustProvideRequiredCourses
    (givesCollegeInstructionInEnglish studentInDiplomaProgram providesRequiredCourses : Prop) :
    Prop :=
  (givesCollegeInstructionInEnglish ∧ studentInDiplomaProgram) → providesRequiredCourses

def section88_0_3_courseRequirements (instructionHours : Nat)
    (assessmentAndResultsComplyWithCollegeRegulations : Prop) : Prop :=
  45 ≤ instructionHours ∧ assessmentAndResultsComplyWithCollegeRegulations

def section88_0_4_otherLanguageInstructionPermitted
    (fostersLearningThatLanguage followsCollegeRegulations : Prop) : Prop :=
  fostersLearningThatLanguage ∧ followsCollegeRegulations

structure EnrolmentComparison where
  currentCovered : Nat
  currentTotal : Nat
  previousCovered : Nat
  previousTotal : Nat

def EnrolmentComparison.withinNonIncreasingShare
    (counts : EnrolmentComparison) (maximumPerThousand : Nat) : Prop :=
  counts.currentCovered ≤ counts.previousCovered ∧
    0 < counts.previousTotal ∧
    1000 * counts.currentCovered ≤ maximumPerThousand * counts.currentTotal ∧
    counts.currentCovered * counts.previousTotal ≤ counts.previousCovered * counts.currentTotal

def section88_0_5_totalForEnglishInstitutionsWithinBounds (counts : EnrolmentComparison) : Prop :=
  counts.withinNonIncreasingShare 175

def section88_0_6_englishInstructionTotalAtFrenchInstitutionsWithinBounds
    (studentsReceivingEnglishInstruction totalAtFrenchInstitutions : Nat) : Prop :=
  100 * studentsReceivingEnglishInstruction ≤ 2 * totalAtFrenchInstitutions

def section88_0_7_studentInDefinedTotal (fullTime diplomaOfCollegeStudiesOrTechnicalSpecialization
    compulsoryPathForSuccessInSuchProgram : Prop) : Prop :=
  fullTime ∧ (diplomaOfCollegeStudiesOrTechnicalSpecialization ∨ compulsoryPathForSuccessInSuchProgram)

def section88_0_8_maximumSubsidizedCount (actualCount definedTotal : Nat) : Nat :=
  min actualCount definedTotal

def section88_0_9_totalSubsidyDeduction (actualCount definedTotal prescribedPerStudent : Nat) : Nat :=
  (actualCount - definedTotal) * prescribedPerStudent

def section88_0_9_regulationAndIndexingRequirements (regulationOnFrenchLanguageMinistersRecommendation
    regulationStatesAmount indexedOnJulyFirstAtStatutoryRate
    indexedResultPublishedInGazetteAndCommunicatedPublicly : Prop) : Prop :=
  regulationOnFrenchLanguageMinistersRecommendation ∧
    (regulationStatesAmount → indexedOnJulyFirstAtStatutoryRate ∧
      indexedResultPublishedInGazetteAndCommunicatedPublicly)

def section88_0_10_attestationQuotaForEnglishInstitutionsWithinBounds (counts : EnrolmentComparison) :
    Prop := counts.withinNonIncreasingShare 117

def section88_0_11_englishAttestationQuotaAtFrenchInstitutionsWithinBounds (counts : EnrolmentComparison) :
    Prop := counts.withinNonIncreasingShare 187

def section88_0_12_studentInAttestationQuota (fullTime inAttestationProgram : Prop) : Prop :=
  fullTime ∧ inAttestationProgram

def section88_0_12_subsidyRulesApplyToAttestationQuotas : Prop := True

def section88_0_13_deemedEnglishForTotals (unaccreditedPrivateCollege
    offersEnglishInQualifyingDiplomaProgramOrPath : Prop) : Prop :=
  unaccreditedPrivateCollege ∧ offersEnglishInQualifyingDiplomaProgramOrPath

def section88_0_13_permitCondition (coveredUnaccreditedCollege withinDefinedTotal : Prop) : Prop :=
  coveredUnaccreditedCollege → withinDefinedTotal

def section88_0_14_budgetaryRulesTransmittal (rulesForSubdivisionApplicable
    transmittedToFrenchLanguageMinisterBeforeTreasuryBoardSubmission : Prop) : Prop :=
  rulesForSubdivisionApplicable → transmittedToFrenchLanguageMinisterBeforeTreasuryBoardSubmission

inductive CoveredCollegeActivity where
  | workforceTraining | appliedResearch | technicalAssistance | information

def section88_0_15_otherLanguageActivityAllowed (_activity : CoveredCollegeActivity)
    (classifiedCollegeInstructionInstitution authorizedAfterConsultation : Prop) : Prop :=
  classifiedCollegeInstructionInstitution → authorizedAfterConsultation

def section88_0_16_programAuthorizationDuty (frenchOrUnaccreditedPrivateCollege
    establishesOrAltersProgramWithAnyOtherLanguage authorizedAfterConsultation : Prop) : Prop :=
  (frenchOrUnaccreditedPrivateCollege ∧ establishesOrAltersProgramWithAnyOtherLanguage) →
    authorizedAfterConsultation

def section88_0_17_diplomaLanguageRequirements (writtenFrenchRequiredKnowledge coursesCompleted :
    Prop) : Prop :=
  writtenFrenchRequiredKnowledge ∧ coursesCompleted

def section88_0_17_uniformExamException (receivedEnglishCollegeInstruction eligibleUnderDivisionOne :
    Prop) : Prop := receivedEnglishCollegeInstruction ∧ eligibleUnderDivisionOne

def section88_0_18_attestationLanguageRequirement (sufficientFrenchUnderRegulation
    receivedEnglishCollegeInstruction eligibleUnderDivisionOne : Prop) : Prop :=
  sufficientFrenchUnderRegulation ∨ (receivedEnglishCollegeInstruction ∧ eligibleUnderDivisionOne)

def section88_0_18_regulationRequirements (higherEducationAndImmigrationMinistersConsulted
    initialRegulationMadeBeforeRequirementInForce : Prop) : Prop :=
  higherEducationAndImmigrationMinistersConsulted ∧ initialRegulationMadeBeforeRequirementInForce

def section88_0_19_frenchUniversityInstructionDuty
    (frenchUniversityOffersInstructionInFrench deliveredInFrench : Prop) : Prop :=
  frenchUniversityOffersInstructionInFrench → deliveredInFrench

def section88_0_20_publicResearchFundingDuty (civilAdministrationOffersResearchFunding
    measuresTogetherSupportAndEnhanceResearchInFrench : Prop) : Prop :=
  civilAdministrationOffersResearchFunding → measuresTogetherSupportAndEnhanceResearchInFrench

end QuebecLaw.FrenchLanguage
