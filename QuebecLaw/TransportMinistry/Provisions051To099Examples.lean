import QuebecLaw.TransportMinistry.Provisions051To099

namespace QuebecLaw.TransportMinistry.Provisions051To099

example : ¬ transportInspectionEntryGate True True False := by
  simp [transportInspectionEntryGate]

example : transportInspectorInformationRequestGate True True True := by
  simp [transportInspectorInformationRequestGate]

example : ¬ inspectorProceedingsBar True True False := by
  simp [inspectorProceedingsBar]

example : sharedInfrastructureChapterExclusion False False True := by
  simp [sharedInfrastructureChapterExclusion]

example : ¬ governmentMayChooseOperator True true := by
  simp [governmentMayChooseOperator]

example : ¬ qualifyingRoadInfrastructure True True true := by
  simp [qualifyingRoadInfrastructure]

example : roadSafetyAdvisoryCommitteeMembershipGate True True 7 := by
  simp [roadSafetyAdvisoryCommitteeMembershipGate]

example : ¬ roadSafetyAdvisoryCommitteeMembershipGate True False 7 := by
  simp [roadSafetyAdvisoryCommitteeMembershipGate]

end QuebecLaw.TransportMinistry.Provisions051To099
