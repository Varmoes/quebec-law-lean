import QuebecLaw.MobiliteInfraQuebec.Provisions071To104

namespace QuebecLaw.MobiliteInfraQuebec.Provisions071To104

example : ¬ deputyMinisterTransitionContractAuthorized True True True True := by
  simp [deputyMinisterTransitionContractAuthorized]

example : ¬ mobiliteTransferApplicationProbationComplies True True False := by
  simp [mobiliteTransferApplicationProbationComplies]

example : mobiliteCertificationRoute 0 = .unrepresentedUntilQualifyingPetition := by decide

example : mobiliteCertificationRoute 2 = .holdVoteAndCertifyHighestVoteRecipient := by decide

example : ¬ sqiProjectRoleContinues True True True True := by
  simp [sqiProjectRoleContinues]

example : mobiliteImplementationReportTablingTimely false 45 30 := by
  simp [mobiliteImplementationReportTablingTimely]

end QuebecLaw.MobiliteInfraQuebec.Provisions071To104
