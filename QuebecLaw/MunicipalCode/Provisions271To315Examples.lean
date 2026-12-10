import QuebecLaw.MunicipalCode.Provisions271To315

namespace QuebecLaw.MunicipalCode.Provisions271To315

example : headOfCouncilPaymentAuthorizationSuffices False True True 25 :=
  ⟨id, trivial, trivial, by decide⟩

example : ¬ headOfCouncilPaymentAuthorizationSuffices False True True 26 :=
  fun h => (by decide : ¬ 26 ≤ 25) h.2.2.2

example : ¬ headOfCouncilPaymentAuthorizationSuffices True True True 25 :=
  fun h => h.1 trivial

example : clerkTreasurerPaymentOrLendingInfraction False True := .inr trivial

example : ¬ municipalArchiveInspectionAvailable True True False := fun h => h.2.2

example : municipalArchiveAccessRefusalAuthorized False False True True :=
  .inr ⟨trivial, trivial⟩

example : ¬ directorGeneralMaySuperviseStatutoryDutiesHolder True True :=
  fun h => h.2 trivial

example : ¬ clerkTreasurerMayRequireCommunicationRecords True True :=
  fun h => h.2 trivial

example : ¬ corporateLiquorPermitDesignationAllowed True True True True False :=
  fun h => h.2.2.2.2

end QuebecLaw.MunicipalCode.Provisions271To315
