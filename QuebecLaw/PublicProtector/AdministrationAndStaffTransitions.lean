namespace QuebecLaw.PublicProtector.AdministrationAndStaffTransitions

/-- Section 35.1: coded citations for the exclusions from the Public Administration Act. -/
inductive PublicAdministrationCitation where
  | section (number : Nat)
  | decimalSection (base subdivision : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  | subparagraph (sectionNumber paragraphNumber subparagraphNumber : Nat)
  | decimalSubparagraph (sectionNumber paragraphNumber base subdivision : Nat)

private def wholePublicAdministrationSectionExcluded (number : Nat) : Prop :=
  (10 ≤ number ∧ number ≤ 23) ∨ (25 ≤ number ∧ number ≤ 28) ∨ number = 46 ∨
  (64 ≤ number ∧ number ≤ 66) ∨ (74 ≤ number ∧ number ≤ 75) ∨ number = 78

private def wholePublicAdministrationParagraphExcluded (sectionNumber paragraphNumber : Nat) :
    Prop :=
  wholePublicAdministrationSectionExcluded sectionNumber ∨
  (sectionNumber = 9 ∧ paragraphNumber = 2) ∨
  ((sectionNumber = 24 ∨ sectionNumber = 57) ∧ paragraphNumber = 3)

def excludedPublicAdministrationCitation : PublicAdministrationCitation → Prop
  | .section number => wholePublicAdministrationSectionExcluded number
  | .decimalSection base subdivision => base = 77 ∧ subdivision = 3
  | .paragraph sectionNumber paragraphNumber =>
    wholePublicAdministrationParagraphExcluded sectionNumber paragraphNumber
  | .subparagraph sectionNumber paragraphNumber subparagraphNumber =>
    wholePublicAdministrationParagraphExcluded sectionNumber paragraphNumber ∨
    (sectionNumber = 9 ∧ paragraphNumber = 1 ∧ subparagraphNumber = 6) ∨
    (sectionNumber = 24 ∧ paragraphNumber = 2 ∧ subparagraphNumber = 3)
  | .decimalSubparagraph sectionNumber paragraphNumber base subdivision =>
    wholePublicAdministrationParagraphExcluded sectionNumber paragraphNumber ∨
    (sectionNumber = 24 ∧ paragraphNumber = 2 ∧ base = 1 ∧ subdivision = 1)

def reportingAndPlanRequirementsMet (section24ReportIncludedInAnnualReport
    section8PlanTabledByAssemblyPresident : Prop) : Prop :=
  section24ReportIncludedInAnnualReport ∧ section8PlanTabledByAssemblyPresident

/-- Section 35.2: a contract regulation concerns authorized contracts. Approval sets the force date. -/
def mayRegulateContractTerms (contractWithinAuthority : Prop) : Prop := contractWithinAuthority

def contractRegulationForceDate (officeApprovalDate : Option Nat) : Option Nat := officeApprovalDate

def contractRegulationPublicationRequired (contractRegulation : Prop) : Prop := contractRegulation

/-- Section 35.3: only budget-funded-body provisions other than sections 30 and 31 apply. -/
def financialAdministrationRuleApplies (sectionNumber : Nat)
    (appliesToBudgetFundedBodies governsProtectorFinancialResources : Prop) : Prop :=
  appliesToBudgetFundedBodies ∧ governsProtectorFinancialResources ∧
    sectionNumber ≠ 30 ∧ sectionNumber ≠ 31

inductive ProtectorRole where
  | publicProtector | deputy | publicServant | employee

/-- Section 36: general exclusion of the Public Service Act for the listed roles. -/
def publicServiceActGenerallyApplies (_role : ProtectorRole) : Prop := False

/-- Section 37: valid civil dates use YYYYMMDD encoding. -/
def transferOrPromotionAccess (protectorStaff : Prop) (appointmentDate : Nat)
    (immediatelyPriorPermanentPublicService priorPermanentPublicServiceAppointment
    regularPermanentProtectorPositionOn19870623 : Prop) : Prop :=
  protectorStaff ∧
    ((appointmentDate < 20240530 ∧ immediatelyPriorPermanentPublicService) ∨
      (priorPermanentPublicServiceAppointment ∧ regularPermanentProtectorPositionOn19870623))

structure ClassificationCriteria where
  departureClassificationConsidered : Prop
  subsequentExperienceConsidered : Prop
  subsequentFormalTrainingConsidered : Prop

/-- Section 37.2: opinion, transfer conforming to the opinion, and promotion based on its criteria. -/
def mayRequestClassificationOpinion (qualifiesUnder37 appliesForTransferOrPromotion : Prop) : Prop :=
  qualifiesUnder37 ∧ appliesForTransferOrPromotion

def classificationCriteriaConsidered (criteria : ClassificationCriteria) : Prop :=
  criteria.departureClassificationConsidered ∧ criteria.subsequentExperienceConsidered ∧
    criteria.subsequentFormalTrainingConsidered

def compliantTransferClassification (assignedByDeputyMinisterOrAgencyHead conformsToOpinion : Prop) :
    Prop := assignedByDeputyMinisterOrAgencyHead ∧ conformsToOpinion

def compliantPromotionClassification (criteria : ClassificationCriteria) : Prop :=
  classificationCriteriaConsidered criteria

/-- Section 37.3: reserve entitlement and classification preserved from prior public service. -/
def reservePlacementEntitled (qualifiesUnder37 partialOrCompleteCessation lackOfWork : Prop) : Prop :=
  qualifiesUnder37 ∧ (partialOrCompleteCessation ∨ lackOfWork)

def retainsFormerClassification (placedOnReserveUnder37_3 : Prop) : Prop := placedOnReserveUnder37_3

def compliantChairClassificationIfRequired (assignmentRequired assignedByConseilDuTresorChair : Prop)
    (criteria : ClassificationCriteria) : Prop :=
  assignmentRequired → assignedByConseilDuTresorChair ∧ classificationCriteriaConsidered criteria

/-- Section 37.4: reserve staff remain until placement by the chair becomes possible. -/
def remainsWithPublicProtector (onReserveUnder37_3 chairCanPlace : Prop) : Prop :=
  onReserveUnder37_3 ∧ ¬chairCanPlace

end QuebecLaw.PublicProtector.AdministrationAndStaffTransitions
