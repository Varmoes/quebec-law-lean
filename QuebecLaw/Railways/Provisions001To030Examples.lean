import QuebecLaw.Railways.Provisions001To030

namespace QuebecLaw.Railways.Provisions001To030

example : ¬ railwayActApplies True False True False := by
  simp [railwayActApplies]

example : ¬ preEntryNoticeSatisfied 47 True := by
  simp [preEntryNoticeSatisfied]

example : competenceCertificateChangeReportedTimely 48 True := by
  simp [competenceCertificateChangeReportedTimely]

example : ¬ arbitratorQualificationSatisfied True False True := by
  simp [arbitratorQualificationSatisfied]

end QuebecLaw.Railways.Provisions001To030
