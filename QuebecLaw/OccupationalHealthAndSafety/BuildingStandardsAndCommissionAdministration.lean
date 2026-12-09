namespace QuebecLaw.OccupationalHealthAndSafety

def section176_0_0_1CommissionMayRegulate (buildingIdentifiedByCommission
    exemptFromConstructionCodeChapterI exemptFromSafetyCodeChapterVIII : Bool) : Bool :=
  buildingIdentifiedByCommission &&
    (exemptFromConstructionCodeChapterI || exemptFromSafetyCodeChapterVIII)

inductive Section176_0_0_2Alternative where
  | designMethodMaterialOrEquipment (equivalentQualityFound premisesSafetyEnsured : Bool)
  | differentMeasures (regulatoryMeasuresNotReasonablyApplicableShown : Bool)
  deriving Repr, DecidableEq

def section176_0_0_2CommissionMayAuthorize (constructionWorkOnBuildingUnder176_0_0_1
    alternativeToRegulationUnder176_0_0_1 conditionsSetByCommissionMet : Bool)
    (alternative : Section176_0_0_2Alternative) : Bool :=
  constructionWorkOnBuildingUnder176_0_0_1 && alternativeToRegulationUnder176_0_0_1 &&
    conditionsSetByCommissionMet &&
    match alternative with
    | .designMethodMaterialOrEquipment equivalent safe => equivalent && safe
    | .differentMeasures notReasonablyApplicable => notReasonablyApplicable

inductive Section176_0_0_3ChallengeRoute where
  | commissionReviewUnderA_3_001Sections358_1Through358_5
  | directAdministrativeLabourTribunalContest
  deriving Repr, DecidableEq

def section176_0_0_3ChallengeAvailable (_chosenRoute : Section176_0_0_3ChallengeRoute)
    (personBelievesWrongedByCommissionDecisionUnder176_0_0_2 : Bool)
    (daysAfterDecisionNotification : Nat) : Bool :=
  personBelievesWrongedByCommissionDecisionUnder176_0_0_2 &&
    decide (daysAfterDecisionNotification ≤ 30)

def section176_0_0_4TribunalContestAvailable
    (personBelievesWrongedByCommissionDecisionAfter176_0_0_3Review : Bool)
    (daysAfterDecisionNotification : Nat) : Bool :=
  personBelievesWrongedByCommissionDecisionAfter176_0_0_3Review &&
    decide (daysAfterDecisionNotification ≤ 30)

inductive Section176_0_1CommissionExclusion where
  | financialAdministrationAct
  | firstParagraphOfC_7_01Section9 (nonInformationResourcesService : Bool)
  | other
  deriving Repr, DecidableEq

def section176_0_1DoesNotApplyToCommission : Section176_0_1CommissionExclusion → Bool
  | .financialAdministrationAct => true
  | .firstParagraphOfC_7_01Section9 nonInformationResourcesService => nonInformationResourcesService
  | .other => false

/-- A decimal provision after section 40 is beyond the upper endpoint.
The actual provision identifier and its existence are caller inputs. -/
def section176_0_2PublicAdministrationActProvisionApplies (sectionNumber : Nat)
    (decimal : Option Nat) (concernsHumanResourcesManagement : Bool) : Bool :=
  (decide (30 ≤ sectionNumber ∧ sectionNumber < 40)) ||
    (sectionNumber == 40 && decimal.isNone) ||
    (sectionNumber == 78 && decimal.isNone && concernsHumanResourcesManagement)

end QuebecLaw.OccupationalHealthAndSafety
