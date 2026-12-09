import QuebecLaw.CivilProcedure.VerificationRegistrationAndBoundaryProceedings

namespace QuebecLaw.CivilProcedure

example : ¬ article465_mayApplyToRevokeOrCorrectLetters True True False :=
  fun application => application.2.elim (fun notOpposed => notOpposed trivial) id

example : ¬ article466_mayIssueCertifiedCopy True True False :=
  fun issue => issue.2 trivial

example : article467_registrationSupportingStatementRequirements .cancellation .grantorName True True :=
  ⟨trivial, trivial⟩

example : ¬ article468_prescriptionApplicationEvidence True True True False False False :=
  fun evidence => evidence.2.1 trivial

example : ¬ article469_formalNoticeRequirements True True True True :=
  fun requirements => requirements.2.1 trivial

example : article470_equalExpertFeeShare 2 25 50 := ⟨by decide, rfl⟩

example : ¬ article471_acceptanceProcedure True False True :=
  fun procedure => (procedure trivial).1

example : ¬ article472_refusingOwnerMayApply True False := fun application => application.2

example : article473_transfereeMayBeCompelledToContinue True True := ⟨trivial, trivial⟩

example : ¬ article474_surveyorMayRequestIntervention False True := fun request => request.1

example : article475_boundaryMarkingAndMinutesCostShare 2 5 40 100 := ⟨by decide, rfl⟩

example : ¬ article476_partitionExpertMayBeAppointed True False .divideAndDistributeLots :=
  fun appointment => appointment.2

example : ¬ article477_dividedCoOwnershipApplicationNotification True True 6 :=
  fun notice => (by decide : ¬ 6 ≤ 5) notice.2.2

example : ¬ article478_minutesRequirements True False True True :=
  fun minutes => minutes.2.elim id (fun bailiff => bailiff.1 trivial)

example : ¬ article479_advancePaymentRequirement True 9 10 :=
  fun payment => (by decide : ¬ 10 ≤ 9) payment.2

end QuebecLaw.CivilProcedure
