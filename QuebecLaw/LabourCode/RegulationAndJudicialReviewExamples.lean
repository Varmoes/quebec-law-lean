import QuebecLaw.LabourCode.RegulationAndJudicialReview

open QuebecLaw.LabourCode

example : section138SubjectExpresslyListed .seasonalIndustryCertification = true := rfl
example : section138SubjectExpresslyListed .other = false := rfl
example : section139BarApplies .injunction true false = true := rfl
example : section139BarApplies .judicialReviewApplication true true = false := rfl
example : section139BarApplies .injunction false false = false := rfl
example : section140AppellateJudgeMaySummarilyAnnul true true true = true := rfl
example : section140AppellateJudgeMaySummarilyAnnul false true true = false := rfl
