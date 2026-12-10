import QuebecLaw.FinancialDistribution.RepresentativeTrainingAndCertification

namespace QuebecLaw.FinancialDistribution.RepresentativeTrainingAndCertification

example : ProbationaryCertificatePostPeriodEffective True False True 45 := by
  simp [ProbationaryCertificatePostPeriodEffective]

example : ¬ ProbationaryCertificatePostPeriodEffective True False True 46 := by
  simp [ProbationaryCertificatePostPeriodEffective]

example : ¬ CertificateInformationChangeNoticeSatisfied True False True 6 := by
  simp [CertificateInformationChangeNoticeSatisfied]

example : CertificateInformationChangeNoticeSatisfied True True True 30 := by
  simp [CertificateInformationChangeNoticeSatisfied]

end QuebecLaw.FinancialDistribution.RepresentativeTrainingAndCertification
