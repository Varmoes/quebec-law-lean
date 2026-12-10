import QuebecLaw.TransportAct.Provisions048To094

namespace QuebecLaw.TransportAct.Provisions048To094

example : ¬ commissionMemberConflictForfeitureApplies True True True := by
  simp [commissionMemberConflictForfeitureApplies]
example : commissionDecisionEffectiveDay 17 (some 22) = 22 := by decide
example : ¬ commissionAnnualReportTablingDeadlineSatisfied false 11 := by
  simp [commissionAnnualReportTablingDeadlineSatisfied]
example : ¬ dangerousCarrierOrderProceduralGate True True True False 9 := by
  simp [dangerousCarrierOrderProceduralGate]
example : busPermitNonserviceRevocationRequired True True False 30 := by
  simp [busPermitNonserviceRevocationRequired]
example : ¬ busPermitNonserviceRevocationRequired True True True 30 := by
  simp [busPermitNonserviceRevocationRequired]

end QuebecLaw.TransportAct.Provisions048To094
