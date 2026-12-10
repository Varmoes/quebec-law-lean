import QuebecLaw.ExecutiveCouncil.Provisions042To081

namespace QuebecLaw.ExecutiveCouncil.Provisions042To081Examples

open QuebecLaw.ExecutiveCouncil.Provisions042To081

example : ¬ capitaleNationaleFundAdministrator False True False :=
  fun administrator => administrator.1

example : ¬ communityActionFundHumanitarianAssistanceGate True True True False :=
  fun assistance => assistance.2.2.2

example : indigenousAgreementApprovalAndSignature True True True True False True True :=
  ⟨True.intro, fun _ => ⟨True.intro, Or.inr ⟨True.intro, True.intro⟩⟩⟩

example : ¬ indigenousAgreementApprovalAndSignature True True True True False True False := by
  intro agreement
  rcases (agreement.2 ⟨True.intro, True.intro⟩).2 with minister | delegate
  · exact minister
  · exact delegate.2

example : departmentAnnualActivitiesReportTabling True False False True :=
  ⟨True.intro, (fun sitting => sitting), fun _ => True.intro⟩

example : intergovernmentalAndIndigenousReportsTabling True False False True := by
  simp [intergovernmentalAndIndigenousReportsTabling]

example : ¬ intergovernmentalAndIndigenousReportsTabling True False True False := by
  simp [intergovernmentalAndIndigenousReportsTabling]

end QuebecLaw.ExecutiveCouncil.Provisions042To081Examples
