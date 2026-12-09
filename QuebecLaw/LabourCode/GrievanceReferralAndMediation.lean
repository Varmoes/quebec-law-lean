namespace QuebecLaw.LabourCode

inductive GrievanceArbitrationRoute where
  | collectiveAgreementProcedure
  | arbitratorChosenByParties
  | ministerAppointsFromSection77List
  deriving DecidableEq, Repr

def section100ArbitrationRoute
    (agreementProvidesProcedure bothPartiesAbide partiesAgreeOnArbitrator : Bool) :
    GrievanceArbitrationRoute :=
  if agreementProvidesProcedure && bothPartiesAbide then .collectiveAgreementProcedure
  else if partiesAgreeOnArbitrator then .arbitratorChosenByParties
  else .ministerAppointsFromSection77List

def section100StatutoryPriority (incompatibility contraryProvision : Bool) : Bool :=
  incompatibility && !contraryProvision

def section100_0_0_1TrainingRequirementMet
    (grievanceConcernsStatutoryPsychologicalHarassment arbitratorTrainedOnSexualViolence : Bool) :
    Bool :=
  !grievanceConcernsStatutoryPsychologicalHarassment || arbitratorTrainedOnSexualViolence

def section100_0_1ContractualDelayGroundBarred
    (submittedToOtherParty soleGroundContractualDeadlineMissed : Bool)
    (daysSinceCauseArose : Nat) : Bool :=
  submittedToOtherParty && soleGroundContractualDeadlineMissed &&
    decide (daysSinceCauseArose ≤ 15)

def section100_0_1_1MediationConsiderationRequirementMet
    (consideredMediationBeforeResortingToArbitration : Bool) : Bool :=
  consideredMediationBeforeResortingToArbitration

def section100_0_1_2MediationMaterialExcluded
    (saidOrWrittenAtMediation judicialOrQuasiJudicialForum partiesConsent : Bool) : Bool :=
  saidOrWrittenAtMediation && judicialOrQuasiJudicialForum && !partiesConsent

def section100_0_1_2MediatorCompulsionBarApplies
    (informationOrDocumentFromMediatorFunctions judicialOrQuasiJudicialForum : Bool) : Bool :=
  informationOrDocumentFromMediatorFunctions && judicialOrQuasiJudicialForum

def section100_0_1_3MediatorMayArbitrateSameGrievance (partiesConsent : Bool) : Bool :=
  partiesConsent

def section100_0_2MayReferAfterSettlement
    (settlementPredatesArbitrationReferral partyRefusesToGiveEffect : Bool) : Bool :=
  settlementPredatesArbitrationReferral && partyRefusesToGiveEffect

end QuebecLaw.LabourCode
