namespace QuebecLaw.LabourStandards

def section1_defaultDefinitionApplies (contextIndicatesDifferentMeaning : Prop) : Prop :=
  ¬ contextIndicatesDifferentMeaning

def section1_delivery
    (pregnancyEndsByChildbirth naturalOrLawfullyMedicallyInduced : Prop) (_childViable : Prop) : Prop :=
  pregnancyEndsByChildbirth ∧ naturalOrLawfullyMedicallyInduced

def section1_commissionName : String :=
  "Commission des normes, de l’équité, de la santé et de la sécurité du travail"

def section1_ministerTitle : String := "Minister of Labour"

def section1_deemedCohabitation (temporarilyAbsent permanentlyElsewhereForHealthOrImprisonment
    employeeCohabitsWithAnotherStatutorySpouse : Prop) : Prop :=
  temporarilyAbsent ∨
    (permanentlyElsewhereForHealthOrImprisonment ∧ ¬ employeeCohabitsWithAnotherStatutorySpouse)

def section1_spouses (marriedOrCivilUnion cohabiting deFactoUnion parentsOfSameChild
    livingTogetherInDeFactoUnionAtLeastOneYear : Prop) : Prop :=
  (marriedOrCivilUnion ∧ cohabiting) ∨
  (deFactoUnion ∧ cohabiting ∧ parentsOfSameChild) ∨ livingTogetherInDeFactoUnionAtLeastOneYear

inductive LabourStandardsAgreementKind where
  | individualEmploymentContract | collectiveAgreementUnderLabourCode
  | otherEmploymentConditionsAgreement | governmentRegulationGivingEffect

def section1_agreementKindIncluded (_kind : LabourStandardsAgreementKind) : Prop := True

def section1_decree (adoptedUnderCollectiveAgreementDecreesAct : Prop) : Prop :=
  adoptedUnderCollectiveAgreementDecreesAct

def section1_domestic (employeeOfNaturalPerson primarilyHouseholdDutiesInEmployersDwelling
    primarilyCaresForCoveredPerson performsHouseholdDutiesInDwellingUnrelatedToImmediateNeeds : Prop) :
    Prop :=
  employeeOfNaturalPerson ∧
    (primarilyHouseholdDutiesInEmployersDwelling ∨
      (primarilyCaresForCoveredPerson ∧ performsHouseholdDutiesInDwellingUnrelatedToImmediateNeeds))

def section1_employer (hasWorkDoneByEmployee : Prop) : Prop := hasWorkDoneByEmployee

def section1_wages (cashRemunerationOrBenefitsOfPecuniaryValue dueForWorkOrServices : Prop) : Prop :=
  cashRemunerationOrBenefitsOfPecuniaryValue ∧ dueForWorkOrServices

structure ContractWorkerFacts where
  specifiedWorkUnderOtherPersonsMethodsAndMeans : Prop
  suppliesChosenMaterialsAndUsesThemAsDirected : Prop
  retainsContractSumNetOfExpensesAsRemuneration : Prop

def section1_contractWorkerIncluded (facts : ContractWorkerFacts) : Prop :=
  facts.specifiedWorkUnderOtherPersonsMethodsAndMeans ∧ facts.suppliesChosenMaterialsAndUsesThemAsDirected ∧
    facts.retainsContractSumNetOfExpensesAsRemuneration

def section1_employee (worksForEmployer entitledToWage : Prop) (contractWorker : ContractWorkerFacts) :
    Prop :=
  (worksForEmployer ∧ entitledToWage) ∨ section1_contractWorkerIncluded contractWorker

/-- The endpoints denote successive midnight boundaries in a common day index. -/
def section1_week (firstMidnight lastMidnight : Nat) : Prop :=
  lastMidnight = firstMidnight + 7

def section1_uninterruptedService (continuousEmploymentContractDespiteAnyPauseInWork
    successiveFixedTerms noInterruptionIndicatingNonRenewal : Prop) : Prop :=
  continuousEmploymentContractDespiteAnyPauseInWork ∨ (successiveFixedTerms ∧ noInterruptionIndicatingNonRenewal)

def section2_employerHasQuebecConnection (residence domicile undertaking headOffice office : Prop) :
    Prop :=
  residence ∨ domicile ∨ undertaking ∨ headOffice ∨ office

def section2_crossBorderCoverage (employee employerHasQuebecConnection worksBothInAndOutsideQuebec
    employeeDomiciledOrResidentInQuebec worksOutsideQuebec : Prop) : Prop :=
  employee ∧ employerHasQuebecConnection ∧
    (worksBothInAndOutsideQuebec ∨ (employeeDomiciledOrResidentInQuebec ∧ worksOutsideQuebec))

def section2_stateBound : Prop := True

def section3_occasionalOrMutualHelpCareExcluded (exclusiveCoveredCareInRecipientsDwelling
    occasional workProcuresProfitForEmployer solelyFamilyOrCommunityHelp : Prop) : Prop :=
  exclusiveCoveredCareInRecipientsDwelling ∧
    ((occasional ∧ ¬ workProcuresProfitForEmployer) ∨ solelyFamilyOrCommunityHelp)

def section3_contractWorkerExclusion (facts : ContractWorkerFacts)
    (compensationOrTariffSetByGovernmentRegulationUnderAnotherAct : Prop) : Prop :=
  section1_contractWorkerIncluded facts ∧ compensationOrTariffSetByGovernmentRegulationUnderAnotherAct

def section3_schoolWorkExclusion (studentWorksDuringSchoolYear establishmentChosenBySchool
    jobInductionProgramApprovedByEducationOrHigherEducationMinistry : Prop) : Prop :=
  studentWorksDuringSchoolYear ∧ establishmentChosenBySchool ∧
    jobInductionProgramApprovedByEducationOrHigherEducationMinistry

def section3_studentAthleteExclusion (athleteTeamMembershipConditionalOnContinuedAcademicProgram :
    Prop) : Prop :=
  athleteTeamMembershipConditionalOnContinuedAcademicProgram

inductive Section3RetainedStandard where
  | secondParagraph79_1 | section79_2 (absenceFor79_1Reason : Prop) | section79_6_1
  | firstFourParagraphs79_7 | sections79_8Through79_15 | firstParagraph79_16
  | sections81_1Through81_20 | section81_20_1

def section3_constructionStandardRetained : Section3RetainedStandard → Prop
  | .section79_2 reason => reason
  | .section81_20_1 => False
  | _ => True

def section3_seniorManagerStandardRetained : Section3RetainedStandard → Prop
  | .section79_2 _ => False
  | _ => True

inductive Section3LinkedProvision where
  | secondToFourthParagraphs74 | paragraph6Of89 | chapterFourDivisionNine
  | chapterFiveDivisionOne | chapterFiveDivisionTwo | chapterFiveDivisionTwo_1 | chapterSeven

def section3_constructionOrdinaryCoverageExcluded (governedByConstructionLabourAct : Prop) : Prop :=
  governedByConstructionLabourAct

def section3_seniorManagerOrdinaryCoverageExcluded (seniorManagerialPersonnel : Prop) : Prop :=
  seniorManagerialPersonnel

def section3_linkedProvisionRetained (_provision : Section3LinkedProvision)
    (relatesToRetainedStandard : Prop) : Prop :=
  relatesToRetainedStandard

inductive UniversalLabourStandard where
  | chapterFourDivisionFive_1_2 | chapterFourDivisionFive_2 | chapterFourDivisionSix_1
  | section97_1 | section122_1 | section123_1 | chapterFiveDivisionTwo_1
  | section122FirstParagraphSubparagraph (number : Nat)
  | otherChapterFiveDivisionTwoProvision (linkedToSpecifiedRecourse : Prop)

def section3_1_appliesRegardlessOfSection3 : UniversalLabourStandard → Prop
  | .section122FirstParagraphSubparagraph number => number = 7 ∨ (10 ≤ number ∧ number ≤ 20)
  | .otherChapterFiveDivisionTwoProvision linked => linked
  | _ => True

end QuebecLaw.LabourStandards
