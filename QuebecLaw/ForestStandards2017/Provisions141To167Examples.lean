import QuebecLaw.ForestStandards2017.Provisions141To167

namespace QuebecLaw.ForestStandards2017.Provisions141To167

example : ¬ originalRegulationGovernsActivity ⟨True, 20180331⟩ True := by
  simp [originalRegulationGovernsActivity, OriginalScope.applies]

example : originalRegulationGovernsActivity ⟨True, 20180401⟩ True := by
  simp [originalRegulationGovernsActivity, OriginalScope.applies]

example : ¬ originalRegulationGovernsActivity ⟨False, 20180401⟩ True := by
  simp [originalRegulationGovernsActivity, OriginalScope.applies]

example : blockCuttingAreaShareSatisfied ⟨True, 20180401⟩ 100 60 := by
  simp [blockCuttingAreaShareSatisfied, OriginalScope.applies]

example : ¬ blockCuttingAreaShareSatisfied ⟨True, 20180401⟩ 100 59 := by
  simp [blockCuttingAreaShareSatisfied, OriginalScope.applies]

example : ¬ ordinaryWoodRecoveryDeadlineMet ⟨True, 20180901⟩ True 20180901 20180901 := by
  simp [ordinaryWoodRecoveryDeadlineMet, OriginalScope.applies]

example : preexistingSandpitSection122Exception ⟨True, 20180401⟩ True True True 20180331 := by
  simp [preexistingSandpitSection122Exception, OriginalScope.applies]

example : ¬ preexistingSandpitSection122Exception ⟨True, 20180401⟩ True False True 20180331 := by
  simp [preexistingSandpitSection122Exception, OriginalScope.applies]

example : ¬ preexistingSandpitSection122Exception ⟨True, 20180401⟩ True True True 20180401 := by
  simp [preexistingSandpitSection122Exception, OriginalScope.applies]

example : originalRegulationReplaces "A-18.1" 7 := by simp [originalRegulationReplaces]

example : originalRegulationCommencement 20180401 := by simp [originalRegulationCommencement]

end QuebecLaw.ForestStandards2017.Provisions141To167
