/-! Partial legal models of Professional Code chapter VI.1. -/
namespace QuebecLaw.ProfessionalCode.PsychotherapyAuthorizationAndOversight

inductive Profession where
  | physician | psychologist | marriageAndFamilyTherapist | guidanceCounsellor | criminologist
  | occupationalTherapist | nurse | psychoeducator | sexologist | socialWorker | other
  deriving DecidableEq

/-- Each listed category assumes the person has the required professional status. -/
def Profession.exemptProfession : Profession → Prop
  | .physician | .psychologist | .marriageAndFamilyTherapist => True
  | _ => False

def Profession.eligibleForOrdinaryPermit : Profession → Prop
  | .guidanceCounsellor | .criminologist | .occupationalTherapist | .nurse
  | .psychoeducator | .sexologist | .socialWorker => True
  | _ => False

/-- Section 187.1. Legal definition, with clinical evidence supplied as facts. -/
def isPsychotherapyUnderCode (psychologicalTreatment qualifyingConditionOrDistress
    aimsForSignificantListedChange goesBeyondEverydaySupportOrAdvice : Prop) : Prop :=
  psychologicalTreatment ∧ qualifyingConditionOrDistress ∧ aimsForSignificantListedChange ∧
    goesBeyondEverydaySupportOrAdvice

inductive OriginalRestriction where
  | suspensionOrFullRestriction | partialRestriction
  deriving DecidableEq

inductive PenalMatter where
  | unlawfulPractice | unauthorizedTitle
  deriving DecidableEq

inductive ProsecutingOrder where
  | psychologists | socialWorkersAndMarriageFamilyTherapists | other
  deriving DecidableEq


/-- Section 187.1. Reserved practice and representation, exempt professions, ordinary permit and interprovincial route. Also models legal definition. -/
def psychotherapyAuthorizationGateMet
    (profession : Profession) (holdsOrdinaryPermit holdsInterprovincialPermit : Prop) : Prop :=
  profession.exemptProfession ∨ (profession.eligibleForOrdinaryPermit ∧ holdsOrdinaryPermit) ∨ holdsInterprovincialPermit

/-- Section 187.2. Four statutory professional requirements plus governing law. -/
def psychotherapyProfessionalRulesCompliant
    (applicableProfessionalRulesRespected structuredInteraction rigorousInitialEvaluation communicationBasedMethods recognizedModelsAndValidatedDignityRespectingMethods : Prop) : Prop :=
  applicableProfessionalRulesRespected ∧ structuredInteraction ∧ rigorousInitialEvaluation ∧ communicationBasedMethods ∧ recognizedModelsAndValidatedDignityRespectingMethods

/-- Section 187.3. Application to board of psychologists’ order and stated annual fees. -/
def permitApplicationCompliant
    (appliedToPsychologistsOrderBoard paidAnnualFeesSetByBoard : Prop) : Prop :=
  appliedToPsychologistsOrderBoard ∧ paidAnnualFeesSetByBoard

/-- Section 187.3.1. Office’s title, issuance and continuing education framework with sanctions and applicable dispensations. -/
def corePsychotherapyRegulationCompliant
    (titleConditions issuanceStandards educationFramework penalties exemptionsIfAny : Prop) : Prop :=
  titleConditions ∧ issuanceStandards ∧ educationFramework ∧ penalties ∧ exemptionsIfAny

/-- Section 187.3.1.1. Regulation may identify Canadian authorizations and standards and must specify applicable legal provisions. -/
def interprovincialPermitRouteRegulationCompliant
    (recognizedOtherProvinceOrTerritoryAuthorizations issuanceStandards applicableCodeAndRegulatoryProvisionsSpecified : Prop) : Prop :=
  recognizedOtherProvinceOrTerritoryAuthorizations ∧ issuanceStandards ∧ applicableCodeAndRegulatoryProvisionsSpecified

/-- Section 187.3.1.2. Interprovincial regulatory power subject to Charter of the French language ss. 35, 37 and 38. -/
def interprovincialRouteLanguageGate
    (charterSection35Satisfied charterSection37SatisfiedIfApplicable charterSection38SatisfiedIfApplicable : Prop) : Prop :=
  charterSection35Satisfied ∧ charterSection37SatisfiedIfApplicable ∧ charterSection38SatisfiedIfApplicable

/-- Section 187.3.2. Limited six-year regulatory authority from 2012-06-21, with retroactive effect no earlier than that date. -/
def transitionalAuthorityAvailable
    (adoptionDate effectiveDate : Nat) : Prop :=
  20120621 ≤ adoptionDate ∧ adoptionDate < 20180621 ∧ 20120621 ≤ effectiveDate

/-- Section 187.3.3. Office may specify selected activities, categories including trainees, conditions and standards for non-holders. -/
def nonHolderActivityAllowedUnderRegulation
    (activitySpecified actorCategorySpecified termsAndApplicableStandardsMet : Prop) : Prop :=
  activitySpecified ∧ actorCategorySpecified ∧ termsAndApplicableStandardsMet

/-- Section 187.4. Expert participation and communication among professional order boards. -/
def oversightCoordinationCompliant
    (specificInspectionOrInquiry psychologistOrderExpertRetained coveredRecommendationOrDecision psychologistsOrderBoardInformed : Prop) : Prop :=
  (specificInspectionOrInquiry → psychologistOrderExpertRetained) ∧ (coveredRecommendationOrDecision → psychologistsOrderBoardInformed)

/-- Section 187.4.1. Discretionary permit suspension or revocation for listed defaults and appeal path. -/
def discretionaryPermitSanctionGround
    (maintainsOrderMembership annualFeesPaid titleConditionsMet issuanceStandardsMet : Prop) : Prop :=
  ¬ maintainsOrderMembership ∨ ¬ annualFeesPaid ∨ ¬ titleConditionsMet ∨ ¬ issuanceStandardsMet

/-- Section 187.4.2. Mandatory corresponding sanction on qualifying board or final discipline or tribunal decision, with duration or condition matching and notice. -/
def crossOrderPermitActionCompliant
    (originalDecisionQualifies : Prop) (restriction : OriginalRestriction) (matchedMeasure : Prop) (homeOrderNotified : Prop) (permitSuspendedOrRevoked : Prop) : Prop :=
  originalDecisionQualifies ∧ matchedMeasure ∧ (permitSuspendedOrRevoked → homeOrderNotified) ∧ (restriction = .suspensionOrFullRestriction → permitSuspendedOrRevoked)

/-- Section 187.4.3. Psychologists’ order prosecutes illegal practice and title use. Other named order may prosecute practice with couple or family. -/
def prosecutionAuthorityEstablished
    (offence : PenalMatter) (order : ProsecutingOrder) (withCoupleOrFamily resolutionOfBoardOrExecutive : Prop) : Prop :=
  resolutionOfBoardOrExecutive ∧ (order = .psychologists ∨ (order = .socialWorkersAndMarriageFamilyTherapists ∧ offence = .unlawfulPractice ∧ withCoupleOrFamily))

end QuebecLaw.ProfessionalCode.PsychotherapyAuthorizationAndOversight
