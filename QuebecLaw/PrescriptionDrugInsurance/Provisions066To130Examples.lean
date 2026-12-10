import QuebecLaw.PrescriptionDrugInsurance.Provisions066To130

namespace QuebecLaw.PrescriptionDrugInsurance.Provisions066To130

private def verifiedEdition : Applicability := ⟨True, True⟩

example : listingAgreementAnnualTotalPublicationThreshold verifiedEdition 3 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

example : ¬ listingAgreementAnnualTotalPublicationThreshold verifiedEdition 2 True :=
  fun h => (by decide : ¬ 3 ≤ 2) h.2.2

example : stockInformationRequestDeadline verifiedEdition 100 124 True True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial, by decide, by decide⟩

example : ¬ stockInformationRequestDeadline verifiedEdition 100 125 True True True :=
  fun h => (by decide : ¬ 125 ≤ 100 + 24) h.2.2.2.2.2

example : accreditationWithdrawalContestDeadline verifiedEdition 10 70 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide, by decide⟩

example : ¬ withdrawalNoticePublicationPrerequisites verifiedEdition True True False := by
  intro h
  rcases h.2.2 with uncontested | decision
  · exact uncontested trivial
  · exact decision

example : ¬ manufacturerOrWholesalerPenaltyCap verifiedEdition 2501 True True :=
  fun h => (by decide : ¬ 2501 ≤ 2500) h.2.2.2

example : pharmacistAndWholesalerOffenceFine verifiedEdition 2500 True False :=
  ⟨⟨trivial, trivial⟩, Or.inl trivial, by decide, by decide⟩

end QuebecLaw.PrescriptionDrugInsurance.Provisions066To130
