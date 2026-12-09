namespace QuebecLaw.CharterRights

inductive CharterEqualityGround where
  | race
  | colour
  | sex
  | genderIdentityOrExpression
  | pregnancy
  | sexualOrientation
  | civilStatus
  | age (exceptionProvidedByLawApplies : Bool)
  | religion
  | politicalConvictions
  | language
  | ethnicOrNationalOrigin
  | socialCondition
  | handicap
  | meansToPalliateHandicap
  | other

/-- Section 10. The age exception applies only to the extent provided by law. -/
def CharterEqualityGround.protectedBySection10 : CharterEqualityGround → Bool
  | .age exceptionApplies => !exceptionApplies
  | .other => false
  | _ => true

/-- Section 10. The connection to a protected ground and the impact on equal
    recognition or exercise of rights are supplied findings. -/
def discriminationUnderSection10
    (ground : CharterEqualityGround)
    (distinctionExclusionOrPreferenceBasedOnGround nullifiesOrImpairsEqualRight : Bool) :
    Bool :=
  ground.protectedBySection10 && distinctionExclusionOrPreferenceBasedOnGround &&
    nullifiesOrImpairsEqualRight

/-- Section 10.1. Harassment is a separate ground of prohibition. -/
def prohibitedHarassmentUnderSection10_1
    (ground : CharterEqualityGround) (harassmentBasedOnGround : Bool) : Bool :=
  ground.protectedBySection10 && harassmentBasedOnGround

inductive DiscriminatoryPublicCommunication where
  | distribute
  | publish
  | publiclyExhibit
  | authorizeSuchAct

/-- Section 11. The object is a notice, symbol or sign. -/
def communicationProhibitedUnderSection11
    (_act : DiscriminatoryPublicCommunication) (noticeSymbolOrSignInvolvesDiscrimination :
      Bool) : Bool :=
  noticeSymbolOrSignInvolvesDiscrimination

structure CharterRoomRentalFacts where
  roomInDwelling : Bool
  lessorOrFamilyResidesInDwelling : Bool
  lessorLeasesOnlyOneRoom : Bool
  roomAdvertisedByPublicSolicitation : Bool

/-- Section 14. The exemption is limited to sections 12 and 13. -/
def CharterRoomRentalFacts.exemptFromSections12And13 (facts : CharterRoomRentalFacts) : Bool :=
  facts.roomInDwelling && facts.lessorOrFamilyResidesInDwelling && facts.lessorLeasesOnlyOneRoom &&
    !facts.roomAdvertisedByPublicSolicitation

/-- Section 12, subject to section 14. -/
def refusalProhibitedUnderSection12
    (discriminatoryRefusalToMakeJuridicalAct concernsGoodsOrServicesOrdinarilyOfferedToPublic
      section14ExemptionApplies : Bool) : Bool :=
  discriminatoryRefusalToMakeJuridicalAct && concernsGoodsOrServicesOrdinarilyOfferedToPublic &&
    !section14ExemptionApplies

/-- Section 13, subject to section 14. A prohibited clause is also without effect. -/
def juridicalClauseProhibitedAndWithoutEffectUnderSection13
    (clauseInJuridicalActInvolvesDiscrimination section14ExemptionApplies : Bool) : Bool :=
  clauseInJuridicalActInvolvesDiscrimination && !section14ExemptionApplies

inductive PublicAccessInterest where
  | publicTransportation
  | publicPlace
  | goodsOrServicesAvailableThere

/-- Section 15. -/
def discriminatoryAccessInterferenceProhibited
    (_access : PublicAccessInterest) (discriminatorilyInhibitedAccess : Bool) : Bool :=
  discriminatorilyInhibitedAccess

inductive EmploymentDiscriminationMatter where
  | hiring
  | apprenticeship
  | probationDuration
  | vocationalTraining
  | promotion
  | transfer
  | displacement
  | layoff
  | suspension
  | dismissal
  | employmentConditions
  | employmentCategoriesOrClasses

/-- Section 16. -/
def discriminationInEmploymentMatterProhibited
    (_matter : EmploymentDiscriminationMatter) (discrimination : Bool) : Bool :=
  discrimination

inductive CharterAssociationKind where
  | employersAssociation
  | employeesAssociation
  | professionalOrder
  | associationOfPersonsInSameOccupation
  | other

inductive CharterAssociationMatter where
  | admission
  | enjoymentOfBenefits
  | suspension
  | expulsion

/-- Section 17. -/
def discriminationInAssociationMatterProhibited
    (association : CharterAssociationKind) (_matter : CharterAssociationMatter)
    (discrimination : Bool) : Bool :=
  discrimination && match association with
    | .other => false
    | _ => true

inductive EmploymentBureauMatter where
  | applicationReception
  | applicationClassification
  | applicationProcessing
  | documentSubmittingApplicationToProspectiveEmployer

/-- Section 18. -/
def employmentBureauDiscriminationProhibited
    (_matter : EmploymentBureauMatter) (actorIsEmploymentBureau discrimination : Bool) : Bool :=
  actorIsEmploymentBureau && discrimination

/-- Section 18.1. Relevance to an affirmative action program is insufficient when the
    program did not exist at the time of the request. -/
def protectedInformationRequestProhibitedUnderSection18_1
    (ground : CharterEqualityGround)
    (requiredInJobApplicationOrInterview usefulToApplySection20
      usefulForAffirmativeActionProgram programExistedWhenInformationRequired : Bool) : Bool :=
  ground.protectedBySection10 && requiredInJobApplicationOrInterview &&
    !usefulToApplySection20 &&
    !(usefulForAffirmativeActionProgram && programExistedWhenInformationRequired)

inductive EmploymentConvictionPenalty where
  | dismissal
  | refusalToHire
  | otherEmploymentPenalty

/-- Section 18.2. Either lack of connection to employment or a pardon is sufficient
    after the employment measure is shown to be solely because of the conviction. -/
def employmentConvictionPenaltyProhibited
    (_measure : EmploymentConvictionPenalty) (solelyBecauseOfPenalOrCriminalConviction
      offenceUnconnectedToEmployment pardoned : Bool) : Bool :=
  solelyBecauseOfPenalOrCriminalConviction && (offenceUnconnectedToEmployment || pardoned)

inductive CommonCompensationCriterion where
  | experience
  | seniority
  | yearsOfService
  | merit
  | productivity
  | overtime
  | other

/-- Section 19. -/
def equalPayWithoutDiscriminationRequired
    (employeesOfSameEmployer equivalentWork samePlace : Bool) : Bool :=
  employeesOfSameEmployer && equivalentWork && samePlace

def payDifferenceDeemedNondiscriminatoryUnderSection19
    (criterion : CommonCompensationCriterion) (criterionCommonToAllPersonnel : Bool) : Bool :=
  criterionCommonToAllPersonnel && match criterion with
    | .other => false
    | _ => true

def payEquityMeasureDeemedNondiscriminatoryOnBasisOfSex
    (compensationAdjustmentOrPayEquityPlan establishedUnderPayEquityAct : Bool) : Bool :=
  compensationAdjustmentOrPayEquityPlan && establishedUnderPayEquityAct

inductive Section20InstitutionalNature where
  | charitable
  | philanthropic
  | religious
  | political
  | educational
  | other

/-- Section 20. Either branch requires the specified justification, beyond the institution's status. -/
def distinctionDeemedNondiscriminatoryUnderSection20
    (requiredEmploymentAptitudesOrQualificationsJustify justifiedByInstitutionalCharacter
      institutionIsNonprofit institutionExclusivelyServesEthnicGroupsWellbeing : Bool)
    (nature : Section20InstitutionalNature) : Bool :=
  requiredEmploymentAptitudesOrQualificationsJustify ||
    (justifiedByInstitutionalCharacter &&
      (institutionExclusivelyServesEthnicGroupsWellbeing ||
        (institutionIsNonprofit && match nature with | .other => false | _ => true)))

inductive Section20_1RiskBasis where
  | age
  | sex
  | civilStatus
  | health
  | other

/-- Section 20.1. The health rule is distinct from the warranted actuarial distinction route. -/
def coveredContractOrPlanRiskDistinctionNondiscriminatory
    (basis : Section20_1RiskBasis) (coveredContractOrPlan usedAsRiskDeterminationFactor
      useWarranted basedOnActuarialData : Bool) : Bool :=
  coveredContractOrPlan && usedAsRiskDeterminationFactor && match basis with
    | .age | .sex | .civilStatus => useWarranted && basedOnActuarialData
    | .health => true
    | .other => false

end QuebecLaw.CharterRights
