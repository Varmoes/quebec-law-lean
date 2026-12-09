namespace QuebecLaw.AntiCorruption.OfficeOaths

inductive Office where
  | commissioner | associateCommissionerInvestigations | associateCommissionerAudits
  | oversightCommitteeMember | oversightCommitteePersonnel | designatedPerson
  deriving DecidableEq

inductive OathSchedule where
  | first | second | third
  deriving DecidableEq

/-- The three schedules apply to the offices under sections 7, 8, 8.1 and 35.16. -/
def requiredOathSchedule : Office → OathSchedule
  | .commissioner | .associateCommissionerInvestigations => .first
  | .associateCommissionerAudits => .second
  | .oversightCommitteeMember | .oversightCommitteePersonnel | .designatedPerson => .third

def oathRequiresPoliceEthicsConformity (schedule : OathSchedule) : Bool :=
  schedule == .first

def performanceMatchesOath (schedule : OathSchedule) (honest just policeEthicsConforming :
    Bool) : Bool :=
  honest && just && (!oathRequiresPoliceEthicsConformity schedule || policeEthicsConforming)

def benefitConsistentWithOath (benefitForPerformanceOfDuties authorizedByLaw : Bool) : Bool :=
  !benefitForPerformanceOfDuties || authorizedByLaw

def disclosureConsistentWithOath (informationObtainedInOrInConnectionWithDuties
    dulyAuthorized : Bool) : Bool :=
  !informationObtainedInOrInConnectionWithDuties || dulyAuthorized

end QuebecLaw.AntiCorruption.OfficeOaths
