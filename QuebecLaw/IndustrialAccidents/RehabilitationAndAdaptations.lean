namespace QuebecLaw.IndustrialAccidents

def section146_rehabilitationEntitlement (permanentPhysicalOrMentalImpairmentDueToEmploymentInjury
    conditionsOfDivisionMet : Prop) : Prop :=
  permanentPhysicalOrMentalImpairmentDueToEmploymentInjury ∧ conditionsOfDivisionMet

def section146_otherRegulatedMeasuresEntitlement (regulatoryCasesAndConditionsMet : Prop) : Prop :=
  regulatoryCasesAndConditionsMet

def section146_commissionPlanDuty (workerEntitledToRehabilitation
    commissionPreparesAndImplementsPersonalPlan workerCollaborates
    employerParticipationRequired employerCollaborates : Prop) : Prop :=
  workerEntitledToRehabilitation →
    commissionPreparesAndImplementsPersonalPlan ∧ workerCollaborates ∧
      (employerParticipationRequired → employerCollaborates)

def section146_planMayIncludeSocialAndProfessionalRehabilitation
    (responsiveToWorkersNeeds : Prop) : Prop :=
  responsiveToWorkersNeeds

def section146_planModificationAvailable (accountsForNewCircumstances workerCollaborates
    employerParticipationRequired employerCollaborates : Prop) : Prop :=
  accountsForNewCircumstances ∧ workerCollaborates ∧
    (employerParticipationRequired → employerCollaborates)

inductive RehabilitationPlanDecisionSource where
  | originalPersonalPlan | authorizedSection146Modification

def section147_constitutesCommissionDecision (_source : RehabilitationPlanDecisionSource) : Prop :=
  True

def section151_socialRehabilitationPurposes (addressesPersonalAndSocialConsequencesAsFarAsPossible
    supportsAdaptationToResultingSituation supportsAutonomyInUsualActivities : Prop) : Prop :=
  addressesPersonalAndSocialConsequencesAsFarAsPossible ∧ supportsAdaptationToResultingSituation ∧
    supportsAutonomyInUsualActivities

inductive SocialRehabilitationMeasure where
  | professionalPsychosocialServices | adaptedResidenceVehicleOrRecreationEquipment
  | personalHomeAssistanceCosts | childcareExpenses | ordinaryResidenceMaintenanceCosts
  | otherRegulatedMeasure

def section152_measureMayBeIncluded (regulatoryCasesAndConditionsMet : Prop) :
    SocialRehabilitationMeasure → Prop
  | .otherRegulatedMeasure => regulatoryCasesAndConditionsMet
  | _ => True

def section153_residenceAdaptationRequirements (severePermanentPhysicalImpairment
    adaptationNecessaryAndAppropriateForIndependentAccessAndUse undertakesResidenceForAtLeastThreeYears
    isLessee commissionGivenCopyOfLeaseOfAtLeastThreeYears : Prop) : Prop :=
  severePermanentPhysicalImpairment ∧ adaptationNecessaryAndAppropriateForIndependentAccessAndUse ∧
    undertakesResidenceForAtLeastThreeYears ∧
    (isLessee → commissionGivenCopyOfLeaseOfAtLeastThreeYears)

def section154_movingReimbursementGround (workerCoveredBySection153 currentResidenceNotAdaptable
    newResidenceAdaptedOrAdaptable detailedEstimatesMeetCommissionRequirements : Prop)
    (numberOfEstimates : Nat) : Prop :=
  workerCoveredBySection153 ∧ currentResidenceNotAdaptable ∧ newResidenceAdaptedOrAdaptable ∧
    detailedEstimatesMeetCommissionRequirements ∧ 2 ≤ numberOfEstimates

def section154_maximumMovingReimbursementInDollars (eligibleMovingCost : Nat) : Nat :=
  min eligibleMovingCost 3000

def section155_principalVehicleAdaptationGround (severePermanentPhysicalImpairment
    vehicleIsWorkersPrincipalVehicle adaptationNecessaryDueToInjuryForDrivingOrAccess : Prop) :
    Prop :=
  severePermanentPhysicalImpairment ∧ vehicleIsWorkersPrincipalVehicle ∧
    adaptationNecessaryDueToInjuryForDrivingOrAccess

def section155_1_recreationEquipmentAdaptationGround (severePermanentPhysicalImpairment
    adaptationNecessaryDueToInjuryForUseOrAccess : Prop) : Prop :=
  severePermanentPhysicalImpairment ∧ adaptationNecessaryDueToInjuryForUseOrAccess

end QuebecLaw.IndustrialAccidents
