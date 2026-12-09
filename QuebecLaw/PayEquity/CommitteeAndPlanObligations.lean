namespace QuebecLaw.PayEquity

inductive CommitteeDesignationApplicant where
  | employer | certifiedAssociation | unrepresentedEmployee | other
  deriving DecidableEq, Repr

inductive EmployeeCommitteeDesignationRoute where
  | ordinarySection20 | agreementForTwelve | commissionMayDetermineForTwelve | unresolved
  deriving DecidableEq, Repr

/-- E-12.001, s. 21. If the ordinary count exceeds 12, only the designation
method changes. The resulting employee delegation is capped at 12. -/
def employeeCommitteeDesignationRoute
    (section20EmployeeMembers : Nat) (employerAndEmployeesAgree : Bool)
    (applicant : CommitteeDesignationApplicant) : EmployeeCommitteeDesignationRoute :=
  if section20EmployeeMembers ≤ 12 then .ordinarySection20
  else if employerAndEmployeesAgree then .agreementForTwelve
  else if applicant != .other then .commissionMayDetermineForTwelve
  else .unresolved

def commissionCommitteeDesignationFactorsConsidered
    (relativeRepresentationOfEmployeesByCertifiedAssociations consideredFemaleAndMaleJobClasses :
      Bool) : Bool :=
  relativeRepresentationOfEmployeesByCertifiedAssociations && consideredFemaleAndMaleJobClasses

/-- E-12.001, s. 21.1. The last two employee seats represent separately
qualifying education and health or social services associations or groups. -/
structure Section21_1CommitteeComposition where
  csq : Nat
  csn : Nat
  fiiq : Nat
  ftq : Nat
  apts : Nat
  independentEducationAssociations : Nat
  independentHealthAndSocialServicesAssociations : Nat
  employerRepresentatives : Nat

def Section21_1CommitteeComposition.compliant (c : Section21_1CommitteeComposition)
    (educationAssociationsEligible healthAndSocialServicesAssociationsEligible : Bool) : Bool :=
  (c.csq == 2) && (c.csn == 2) && (c.fiiq == 2) && (c.ftq == 2) && (c.apts == 1) &&
    (c.independentEducationAssociations == 1) && (c.independentHealthAndSocialServicesAssociations == 1) &&
    (c.employerRepresentatives == 5) && educationAssociationsEligible &&
    healthAndSocialServicesAssociationsEligible

def section21_1IndependentSeatAssociationEligible
    (representsEmployeesWithCoveredCertification outsideNamedAssociationsAndGroups
      notPartOfNorAffiliatedWithNamedAssociationsAndGroups : Bool) : Bool :=
  representsEmployeesWithCoveredCertification && outsideNamedAssociationsAndGroups &&
    notPartOfNorAffiliatedWithNamedAssociationsAndGroups

/-- E-12.001, s. 22. -/
def mayApplyForSection20RepresentationCountReview (applicant : CommitteeDesignationApplicant) :
    Bool :=
  applicant == .certifiedAssociation || applicant == .unrepresentedEmployee

/-- E-12.001, s. 23. The employer allows a workplace meeting for designation,
and the Commission may authorize another method. -/
def employerMustAllowUnrepresentedEmployeeDesignationMeeting
    (employeesUnrepresented meetingForDesignationOfCommitteeRepresentatives : Bool) : Bool :=
  employeesUnrepresented && meetingForDesignationOfCommitteeRepresentatives

def commissionMayAuthorizeAlternativeUnrepresentedDesignation
    (employeesUnrepresented : Bool) : Bool :=
  employeesUnrepresented

/-- E-12.001, s. 24. Designations must support representation of both groups
of major job classes. -/
def committeeDesignationPromotesJobClassRepresentation
    (promotesMajorPredominantlyFemaleClasses promotesMajorPredominantlyMaleClasses : Bool) : Bool :=
  promotesMajorPredominantlyFemaleClasses && promotesMajorPredominantlyMaleClasses

/-- E-12.001, s. 25. The employee group and employer group each have one vote. -/
def employeeAndEmployerCommitteeGroupVotes : Nat × Nat := (1, 1)

def employerDecidesPayEquityCommitteeQuestion (employeeRepresentativesReachedMajority : Bool) :
    Bool :=
  !employeeRepresentativesReachedMajority

/-- E-12.001, s. 26. The covered training cost is deemed eligible under D-8.3, s. 5. -/
def employerMustTrainPayEquityCommitteeMember
    (employeeIsMember participatesInEstablishingPlan : Bool) : Bool :=
  employeeIsMember && participatesInEstablishingPlan

def payEquityTrainingCostDeemedEligible (costOfTrainingRequiredUnder26 : Bool) : Bool :=
  costOfTrainingRequiredUnder26

/-- E-12.001, s. 27. -/
def committeeOperatingRulesRequirementMet
    (committeeSetItsOwnRules includesMeetingRules : Bool) : Bool :=
  committeeSetItsOwnRules && includesMeetingRules

/-- E-12.001, s. 28. Required committee time counts as work at normal pay. -/
def committeeParticipationTimeCountsAsPaidWork
    (employeeIsCommitteeMember timeRequiredForTrainingMeetingOrTask : Bool) : Bool :=
  employeeIsCommitteeMember && timeRequiredForTrainingMeetingOrTask

/-- E-12.001, s. 29. The committee's confidentiality duty is separate from
the employer's duties to disclose and facilitate collection. -/
def payEquityCommitteeEmployerInformationDutiesMet
    (necessaryInformationDisclosed necessaryDataCollectionFacilitated : Bool) : Bool :=
  necessaryInformationDisclosed && necessaryDataCollectionFacilitated

def committeeInformationMustBeProtected (informationOrDataObtainedInCommitteeRole : Bool) : Bool :=
  informationOrDataObtainedInCommitteeRole

/-- E-12.001, s. 30. -/
def employerMustEstablishPayEquityPlanAlone
    (certifiedAssociationOrEmployeesFailedToDesignateRepresentatives : Bool) : Bool :=
  certifiedAssociationOrEmployeesFailedToDesignateRepresentatives

def employerAloneNoticeDutiesMet
    (noticeToCommissionIdentifiesNonparticipationAndSolePlanPreparation
      copyPostedProminentlyAndAccessibly : Bool) : Bool :=
  noticeToCommissionIdentifiesNonparticipationAndSolePlanPreparation &&
    copyPostedProminentlyAndAccessibly

/-- E-12.001, s. 30.1. Posting the s. 30 notice precludes this authorization. -/
def commissionMayAuthorizeDifferentPayEquityCommittee
    (applicant : CommitteeDesignationApplicant)
    (formationSeriouslyDifficult associationOrEmployeesNotParticipating
      section30NoticeSentAndPosted : Bool) : Bool :=
  applicant != .other && (formationSeriouslyDifficult || associationOrEmployeesNotParticipating) &&
    !section30NoticeSentAndPosted

/-- E-12.001, s. 31. -/
def midSizeEnterprisePayEquityPlanRequired (employees : Nat) : Bool :=
  (50 ≤ employees) && (employees < 100)

def midSizeEmployerMayApplyForSeparateEstablishmentPlan
    (employees : Nat) (regionalDisparitiesWarrantPlan coveredBySection32SecondParagraphAgreement :
      Bool) : Bool :=
  midSizeEnterprisePayEquityPlanRequired employees && regionalDisparitiesWarrantPlan &&
    !coveredBySection32SecondParagraphAgreement

def midSizeEmployerMayElectPayEquityCommittee (employees : Nat) : Bool :=
  midSizeEnterprisePayEquityPlanRequired employees

/-- E-12.001, s. 32. Joint plans on request cover the represented employees.
A separate establishment plan by agreement uses the second-paragraph path. -/
def jointPayEquityPlanRequired
    (certifiedAssociationRepresentingEnterpriseEmployeesMakesRequest : Bool) : Bool :=
  certifiedAssociationRepresentingEnterpriseEmployeesMakesRequest

def agreedSeparateEstablishmentPayEquityPlanAllowed
    (employerAndOneOrMoreCertifiedAssociationsAgree establishmentsCoveredBySection31Authorization :
      Bool) : Bool :=
  employerAndOneOrMoreCertifiedAssociationsAgree && !establishmentsCoveredBySection31Authorization

def separateUnrepresentedEmployeesPlanAllowed (qualifyingSeparatePlanAgreementUnder32 : Bool) :
    Bool :=
  qualifyingSeparatePlanAgreementUnder32

def jointPayEquityPlanCommitteeObligationsApply (jointEstablishmentUnder32 : Bool) : Bool :=
  jointEstablishmentUnder32

/-- E-12.001, ss. 33 and 36. -/
def adaptedSections12Through15ApplyInDivision (withinMidSizeOrSmallEnterpriseDivision : Bool) :
    Bool :=
  withinMidSizeOrSmallEnterpriseDivision

def compensationAdjustmentPaymentSections70Through74ApplyUnder36
    (employerInSmallEnterpriseDivision : Bool) : Bool :=
  employerInSmallEnterpriseDivision

/-- E-12.001, s. 34. -/
def smallEnterpriseCompensationAdjustmentDutiesMet (employees : Nat)
    (equalRemunerationForEquivalentWorkAdjustmentsDetermined genderNondiscriminatoryProcess : Bool) :
    Bool :=
  !(employees < 50) ||
    (equalRemunerationForEquivalentWorkAdjustmentsDetermined && genderNondiscriminatoryProcess)

def smallEnterprisePlanElectionObligationsMet
    (electedPlan conditionsForEnterprisesWithAtLeast50Met
      commissionNotified noticeCopyPostedProminentlyAndAccessibly : Bool) : Bool :=
  !electedPlan || (conditionsForEnterprisesWithAtLeast50Met && commissionNotified &&
    noticeCopyPostedProminentlyAndAccessibly)

structure SmallEnterprisePayEquityPosting where
  dated : Bool
  processSummary : Bool
  identifiedFemaleClasses : Bool
  maleComparatorClasses : Bool
  adjustmentsByFemaleClassAndPaymentTermsOrNoAdjustmentNotice : Bool
  section76Rights : Bool
  section99RemediesAndPrescribedForm : Bool
  section101Remedy : Bool

/-- E-12.001, s. 35. The posting period begins at the expiry of the s. 37 deadline. -/
def SmallEnterprisePayEquityPosting.compliant (p : SmallEnterprisePayEquityPosting)
    (postedAtSection37Expiry prominentAndAccessible : Bool) (daysPosted : Nat) : Bool :=
  postedAtSection37Expiry && prominentAndAccessible && (60 ≤ daysPosted) && p.dated &&
    p.processSummary && p.identifiedFemaleClasses && p.maleComparatorClasses &&
    p.adjustmentsByFemaleClassAndPaymentTermsOrNoAdjustmentNotice && p.section76Rights &&
    p.section99RemediesAndPrescribedForm && p.section101Remedy

/-- E-12.001, s. 37. The four years run from the employer becoming subject to the Act. -/
def payEquityOrdinaryDeadlineYears : Nat := 4

/-- E-12.001, s. 38. The dates supplied are already computed with the applicable
four-year and two-year calendar rules respectively. -/
def payEquityCompletionDeadline
    (noPredominantlyMaleJobClass : Bool) (ordinarySection37Deadline : Nat)
    (twoYearDeadlineFromApplicableSection114Regulation : Option Nat) : Option Nat :=
  if noPredominantlyMaleJobClass then
    twoYearDeadlineFromApplicableSection114Regulation.map (max ordinarySection37Deadline)
  else some ordinarySection37Deadline

end QuebecLaw.PayEquity
