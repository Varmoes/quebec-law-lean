import QuebecLaw.CreditAssessment.ImplementationOrders

namespace QuebecLaw.PrivacyRegulations.Law25Commencement

inductive AmendmentsWithVerifiedCommencement where
  | defaultAmendments
  | listed2021Exceptions
  | publicBodyIncidentProvisions
  | privateSectorPrivacyResponsibility
  | privateSectorIncidentProvisions
  | privateSectorCommercialTransactions
  | privateSectorIncidentRegulationAuthority
  | publicSectorSection30
  | privateSectorDataPortability
  | creditAssessmentOffence
  deriving DecidableEq

inductive Commencement where
  | date (yyyymmdd : Nat)
  | whenCreditAssessmentAgentsActSection108Commences
  deriving DecidableEq

def commencement : AmendmentsWithVerifiedCommencement → Commencement
  | .defaultAmendments => .date 20230922
  | .listed2021Exceptions => .date 20210922
  | .publicBodyIncidentProvisions
  | .privateSectorPrivacyResponsibility
  | .privateSectorIncidentProvisions
  | .privateSectorCommercialTransactions
  | .privateSectorIncidentRegulationAuthority => .date 20220922
  | .publicSectorSection30
  | .privateSectorDataPortability => .date 20240922
  | .creditAssessmentOffence => .whenCreditAssessmentAgentsActSection108Commences

def effectiveOn (rule : Commencement) (candidateDate : Nat)
    (creditAssessmentAgentsActSection108Commenced : Prop) : Prop :=
  match rule with
  | .date date => date ≤ candidateDate
  | .whenCreditAssessmentAgentsActSection108Commences =>
      creditAssessmentAgentsActSection108Commenced

def creditAssessmentOffenceEffectiveOn (candidateDate : Nat) : Prop :=
  effectiveOn (commencement .creditAssessmentOffence) candidateDate
    (QuebecLaw.CreditAssessment.ImplementationOrders.creditAssessmentAgentsActSection108CommencementDate ≤
      candidateDate)

end QuebecLaw.PrivacyRegulations.Law25Commencement
