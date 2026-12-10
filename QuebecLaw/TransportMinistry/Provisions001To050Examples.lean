import QuebecLaw.TransportMinistry.Provisions001To050

namespace QuebecLaw.TransportMinistry.Provisions001To050

example : ¬ transportDepartmentDocumentSignatureComplies True False True True False := by
  simp [transportDepartmentDocumentSignatureComplies]

example : ¬ transportPreparatoryLandWorkAuthorized True True True True := by
  simp [transportPreparatoryLandWorkAuthorized]

example : ¬ gratuitousCadastralTransferAuthorized 5000 True True := by
  simp [gratuitousCadastralTransferAuthorized]

example : ¬ peaceOfficerRemovalAuthorityApplies True True True := by
  simp [peaceOfficerRemovalAuthorityApplies]

example : transportRegulationEffectiveDate 50 none = 60 := by decide

example : transportRegulationEffectiveDate 50 (some 75) = 75 := by decide

end QuebecLaw.TransportMinistry.Provisions001To050
