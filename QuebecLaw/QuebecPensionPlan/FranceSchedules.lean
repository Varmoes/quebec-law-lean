namespace QuebecLaw.QuebecPensionPlan.FranceSchedules

/-- Applying either amendment requires verified treaty and domestic applicability. -/
def inApplicableEdition (verified rule : Prop) : Prop := verified ∧ rule

/-- Schedule 1, art. 1. The territorial definition for France includes Saint Pierre and
Miquelon. The two terminology amendments use the term "family member". -/
def frenchTerritorialScope (originalTerritory saintPierreAndMiquelon : Prop) : Prop :=
  originalTerritory ∨ saintPierreAndMiquelon

/-- Schedule 1, art. 2. The added Saint Pierre and Miquelon branch excludes these schemes. -/
def newFrenchSchemeCoverage (localSocialSecurity unemployment nonContributorySolidarity : Prop) :
    Prop :=
  localSocialSecurity ∧ ¬ unemployment ∧ ¬ nonContributorySolidarity

/-- Schedule 1, art. 3. The amended three-month requirement of art. 9(2) is calendar-year based. -/
def sameYearThreeMonths (coveredMonthsInCalendarYear : Nat) : Prop :=
  3 ≤ coveredMonthsInCalendarYear

/-- Schedule 1, art. 4, and Schedule 2, art. 3. Both corresponding chapter headings
insert disability. -/
def chapterOneHeadingAddition : String := "disability"

/-- Schedule 1, art. 5. The art. 14 insertion applies to both jurisdictions. -/
inductive Party where
  | quebec
  | france
  deriving DecidableEq

def article14DisabilityInsertion : Party → String
  | .quebec => "after retirement"
  | .france => "after old age"

/-- Schedule 1, art. 6, replaced art. 16(1). General totalization counts eligible period
identifiers only once. Each identifier represents a common unit of calendar time. -/
def eligibleInsurancePeriods (domestic foreign : List Nat) (isEligible : Nat → Bool) :
    List Nat :=
  ((domestic ++ foreign).filter isEligible).eraseDups

def periodEligibleForTotalization (beganOnOrAfterJan1966 inQuebecContributionPeriod : Prop) :
    Prop :=
  beganOnOrAfterJan1966 ∧ inQuebecContributionPeriod

/-- Replaced art. 16(2). Affiliation at the insured event may be deemed satisfied. -/
def deemedAffiliationAtEvent (contributingOtherParty assimilatedOtherParty : Prop) : Prop :=
  contributingOtherParty ∨ assimilatedOtherParty

/-- Replaced art. 16(3). Foreign periods may satisfy the immediately preceding period condition. -/
def priorPeriodCondition (provedUnderOtherParty withinRequiredImmediatelyPriorPeriod : Prop) :
    Prop :=
  provedUnderOtherParty ∧ withinRequiredImmediatelyPriorPeriod

/-- Replaced art. 16(4)–(5). For the ordinary special-plan rule, the occupation or employment
must match. The specified French plans are excluded from this ordinary rule. -/
def ordinarySpecialPlanMatchingRule
    (ordinarySpecialPlan sameOccupationOrEmployment : Prop) : Prop :=
  ordinarySpecialPlan ∧ sameOccupationOrEmployment

/-- Schedule 1, art. 7, and Schedule 2, art. 4. The Chapter 2 repeals are subject to the saving
in art. 8 of the agreement amendment. -/
def chapterTwoRepealApplies (repealInForce savedByArticleEight : Prop) : Prop :=
  repealInForce ∧ ¬ savedByArticleEight

/-- Schedule 1, art. 8(2). Retain the former shared-cost disability pension if the sum of the
recalculated pensions is lower. -/
def preserveSharedCostPension (original quebecRecalculated franceRecalculated : Nat) : Prop :=
  quebecRecalculated + franceRecalculated < original

/-- Schedule 1, art. 8(3). Cost sharing ceases upon receipt of either party's retirement
or old-age pension, where the shared-cost pension was maintained. -/
def terminateContinuedCostSharing (maintained receivesRetirementOrOldAge : Prop) : Prop :=
  maintained ∧ receivesRetirementOrOldAge

/-- Schedule 1, art. 9. Repealed articles of the original agreement. -/
def agreementArticlesRepealed : List Nat := [46, 47]

/-- Schedule 1, art. 10, replaced art. 48(a). France covers listed family benefits for
accompanying children of persons falling under the cross-referenced provisions. -/
def familyBenefitEligibility
    (referencedPerson frenchStatutes accompanyingChild listedBenefit : Prop) : Prop :=
  referencedPerson ∧ frenchStatutes ∧ accompanyingChild ∧ listedBenefit

/-- Schedule 1, art. 11, replaced art. 49(2). The arrangement designates liaison agencies. -/
def liaisonAgencyDesignation (designatedInAdministrativeArrangement : Prop) : Prop :=
  designatedInAdministrativeArrangement

/-- Schedule 1, art. 12, replaced art. 53(1). The requested institution arranges the listed
medical reports, controls and documents for a person resident or staying in its territory. -/
def crossBorderDocumentationDuty (competentRequest residentOrStaying : Prop) : Prop :=
  competentRequest ∧ residentOrStaying

/-- Replaced art. 53(2). Location alone cannot justify rejecting a report or control. -/
def soleForeignLocationRejectionBar (reportOrControlMadeInOtherParty soleReason : Prop) : Prop :=
  reportOrControlMadeInOtherParty ∧ soleReason

/-- Schedule 1, art. 13, replaced art. 54(2). Interparty agency release is confined to
data or information needed to apply the Agreement. -/
def releaseBetweenPartiesAllowed (necessaryForAgreement : Prop) : Prop :=
  necessaryForAgreement

/-- Replaced art. 54(3). Permitted use by the receiving agency. -/
def receivingAgencyUseAllowed
    (agreementPurpose consent compatibleDirectlyRelevant clearlyBenefitsPerson
      necessaryToAdministerAct : Prop) : Prop :=
  agreementPurpose ∨ consent ∨ compatibleDirectlyRelevant ∨ clearlyBenefitsPerson ∨
    necessaryToAdministerAct

/-- Replaced art. 54(4). Permitted onward disclosure to another agency of the receiving party. -/
def receivingPartyOnwardReleaseAllowed
    (agreementPurpose consent necessaryForAgencyPowers clearlyBenefitsPerson
      necessaryToAdministerAct : Prop) : Prop :=
  agreementPurpose ∨ consent ∨ necessaryForAgencyPowers ∨ clearlyBenefitsPerson ∨
    necessaryToAdministerAct

/-- Replaced art. 54(8). Ordinary end-of-purpose destruction remains subject to statutory
retention requirements. -/
def destroyAfterPurpose (purposeComplete statutoryRetentionGoverns : Prop) : Prop :=
  purposeComplete ∧ ¬ statutoryRetentionGoverns

/-- Schedule 1, art. 14. Both types of production are now included in art. 57(2). -/
def article57CoveredProduction (medicalExaminationReport administrativeControl : Prop) : Prop :=
  medicalExaminationReport ∨ administrativeControl

/-- Schedule 1, art. 15(2), and Schedule 2, art. 12. Using linear month numbers, the
ordinary commencement is the first day of the second month after last notification. -/
def ordinaryCommencementMonth (lastNotificationMonth : Nat) : Nat :=
  lastNotificationMonth + 2

/-- Schedule 1, art. 15(3). For arts. 7 and 8, use the January after the ordinary
commencement date. This function returns the year of that January. -/
def disabilityTransitionCommencementYear (ordinaryCommencementYear : Nat) : Nat :=
  ordinaryCommencementYear + 1

/-- Schedule 2, art. 1, replaced art. 4(1)(a). Québec personnel category gate. -/
def quebecAdministrativePersonnel
    (publicServiceEmployee assignedToListedFrenchOffice mandatedToRepresentQuebec : Prop) :
    Prop :=
  publicServiceEmployee ∨ assignedToListedFrenchOffice ∨ mandatedToRepresentQuebec

/-- Schedule 2, art. 1, replaced art. 4(1)(b). France personnel category gate. -/
def frenchAdministrativePersonnel
    (publicOrMilitary otherPublicEmployeeInQuebecRetainingFrenchCoverage
      listedDiplomaticExpatriateOrICAOPersonnel : Prop) : Prop :=
  publicOrMilitary ∨ otherPublicEmployeeInQuebecRetainingFrenchCoverage ∨
    listedDiplomaticExpatriateOrICAOPersonnel

/-- Schedule 2, art. 2. Replacement institution in art. 5(2). -/
def articleFiveInstitution : String := "Retraite Québec"

/-- Schedule 2, art. 5. Replacement full and short institutional names. -/
def labourCommissionNames : String × String :=
  ("Commission des normes, de l’équité, de la santé et de la sécurité du travail", "CNESST")

/-- Schedule 2, art. 6, replaced art. 28. French benefits listed by the arrangement. -/
def frenchFamilyBenefit (familyAllowance earlyChildhoodBirthGrant earlyChildhoodAdoptionGrant :
    Prop) : Prop :=
  familyAllowance ∨ earlyChildhoodBirthGrant ∨ earlyChildhoodAdoptionGrant

/-- Schedule 2, art. 7. Repealed article of the original arrangement. -/
def arrangementArticleRepealed : Nat := 29

/-- Schedule 2, art. 8, replaced art. 30. Article 48 travellers from France to Québec
must notify their French competent institution by presenting the art. 3 certificate. -/
def frenchCertificateMustBePresented (referredToInArticle48 travelsFranceToQuebec : Prop) : Prop :=
  referredToInArticle48 ∧ travelsFranceToQuebec

/-- Schedule 2, art. 9, replaced art. 31. Ordinary liaison names for cases outside the
listed reimbursement exceptions. -/
def ordinaryLiaisonName : Party → String
  | .quebec => "Bureau des ententes de sécurité sociale de Retraite Québec"
  | .france => "Centre des liaisons européennes et internationales de sécurité sociale"

/-- Schedule 2, art. 10, replaced art. 37(1). Form and content are jointly adopted. -/
def certificatesJointlyAdopted (competentInstitutionsAgree liaisonAgenciesAgree : Prop) : Prop :=
  competentInstitutionsAgree ∧ liaisonAgenciesAgree

/-- Schedule 2, art. 10, replaced art. 37(2)–(3). Validated forms and agreed changes
go through the mutual notification procedure. -/
def formMutualNotificationRequired (validatedForm agreedFormModification : Prop) : Prop :=
  validatedForm ∨ agreedFormModification

/-- Replaced art. 37(4). Competent institutions and liaison agencies may agree to secure
means for exchanging data to facilitate implementation. -/
def secureExchangeAgreement
    (implementationPurpose competentInstitutionsAgree liaisonAgenciesAgree secureMeans : Prop) :
    Prop :=
  implementationPurpose ∧ competentInstitutionsAgree ∧ liaisonAgenciesAgree ∧ secureMeans

/-- Schedule 2, art. 11. The repealed 2004 supplementary arrangement's forms and certificates
remain in force under the saving. -/
def formerSupplementaryFormSaved (providedIn2004Supplement : Prop) : Prop :=
  providedIn2004Supplement

/-- Schedule 2, art. 12. The arrangement amendment commences with the agreement amendment. -/
def arrangementCommencementMonth (agreementCommencementMonth : Nat) : Nat :=
  agreementCommencementMonth

end QuebecLaw.QuebecPensionPlan.FranceSchedules
