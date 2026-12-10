import QuebecLaw.NelsonMandelaDay.Provisions001To002

namespace QuebecLaw.NelsonMandelaDay.Provisions001To002

example : isNelsonMandelaDay True 2016 2 11 := by simp [isNelsonMandelaDay]
example : isNelsonMandelaDay True 2026 2 11 := by simp [isNelsonMandelaDay]
example : ¬ isNelsonMandelaDay True 2015 2 11 := by simp [isNelsonMandelaDay]
example : ¬ isNelsonMandelaDay True 2026 7 18 := by simp [isNelsonMandelaDay]
example : ¬ isNelsonMandelaDay False 2026 2 11 := by simp [isNelsonMandelaDay]

end QuebecLaw.NelsonMandelaDay.Provisions001To002
