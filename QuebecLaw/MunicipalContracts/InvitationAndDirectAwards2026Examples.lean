import QuebecLaw.MunicipalContracts.InvitationAndDirectAwards2026

namespace QuebecLaw.MunicipalContracts.InvitationAndDirectAwards2026

example : supplyContractAlternativeProcedure False False True := Or.inr trivial
example : ¬ infrastructureContractAlternativeProcedure True True False False False :=
  fun h => h.2
example : frameworkMutualAgreementAvailable True True True True 36 :=
  ⟨trivial, trivial, by decide, trivial, trivial⟩
example : reservedLegalServicesProcedure 25 25 = .writtenInvitation := rfl
example : reservedLegalServicesProcedure 24 25 = .mutualAgreement := rfl
example : ¬ solidarityCooperativeMutualAgreementAvailable True True 25 25 :=
  fun h => (by decide : ¬ 25 < 25) h.2.2
example : formerMinisterialOrderDates.length = 2 := rfl
example : commencementDate = (2026, 4, 1) := rfl

end QuebecLaw.MunicipalContracts.InvitationAndDirectAwards2026
