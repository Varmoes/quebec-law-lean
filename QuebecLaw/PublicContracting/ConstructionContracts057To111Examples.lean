import QuebecLaw.PublicContracting.ConstructionContracts057To111

namespace QuebecLaw.PublicContracting.ConstructionContracts057To111

example : ¬ qualificationApplicationLeadTime True 24 := by
  simp [qualificationApplicationLeadTime]

example : qualificationApplicationLeadTime True 25 := by
  simp [qualificationApplicationLeadTime]

example : ¬ qualificationApplicationLeadTime False 25 := by
  simp [qualificationApplicationLeadTime]

example : ¬ latePriceDocumentAutomaticallyRejected True True true := by
  simp [latePriceDocumentAutomaticallyRejected]

example : latePriceDocumentAutomaticallyRejected True True false := by
  simp [latePriceDocumentAutomaticallyRejected]

example : ¬ publicTenderAmendmentPublicationTrigger True 10000 1000 := by
  simp [publicTenderAmendmentPublicationTrigger]

example : publicTenderAmendmentPublicationTrigger True 10000 1001 := by
  simp [publicTenderAmendmentPublicationTrigger]

example : contractorCommentsTimely True True 30 := by
  simp [contractorCommentsTimely]

end QuebecLaw.PublicContracting.ConstructionContracts057To111
