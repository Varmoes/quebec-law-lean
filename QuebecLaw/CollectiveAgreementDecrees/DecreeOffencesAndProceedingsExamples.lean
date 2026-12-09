import QuebecLaw.CollectiveAgreementDecrees.DecreeOffencesAndProceedings

namespace QuebecLaw.CollectiveAgreementDecrees

example : section38FineRange .decree true false false = some (50, 200) := rfl
example : section38FineRange .regulationMadeObligatory true false true = some (200, 500) := rfl
example : section38FineRange .actProvision true true false = none := rfl
example : section39PenaltyOnConviction (100, 300) = (100, 300) := rfl
example : section39_1CommitteeFunctionBarred .section39RelatedToSection37_1 4 false = true :=
  by decide
example : section39_1CommitteeFunctionBarred .section37_1 5 false = false := by decide
example : section39_1CommitteeFunctionBarred .section37_1 4 true = false := by decide
example : section40GazetteAuthenticityAndJudicialNotice .notice true false = false := rfl
example : section41DocumentProvesContents .qualificationCertificate true = false := rfl
example : section42EvidenceBarred true .discoverInformerIdentity = true := rfl
example : section42EvidenceBarred true .other = false := rfl
example : section44CombinedClaimJurisdictionAmount [100, 200] true true = some 300 := by decide
example : section44CombinedClaimJurisdictionAmount [100, 200] false true = none := by decide
example : section45PaymentRecipientMeetsRequirement true false = false := rfl
example : section46EmployeeAndMinisterAmounts ⟨500, 50, some 100⟩ = some (350, 100) := by decide
example : section48CommitteeMayJoinCancellationDemand true true false true = false := rfl
example : section49LeadingQuestionsPermitted true false = false := rfl
example : section50ExpertReportRequired .hoursOfLabour true false = false := rfl
example : section52FineBelongsToCommittee true true = true := rfl

end QuebecLaw.CollectiveAgreementDecrees
