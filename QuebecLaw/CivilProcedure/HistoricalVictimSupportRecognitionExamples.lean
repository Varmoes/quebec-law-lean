import QuebecLaw.CivilProcedure.HistoricalVictimSupportRecognition

namespace QuebecLaw.CivilProcedure.HistoricalVictimSupportRecognition

private def governanceCentre : ServiceFacts :=
  ⟨False, False, True, False, False, False, False, False⟩

example : governanceCentre.recognized .laterFrenchConsolidation := by
  simp [ServiceFacts.recognized, governanceCentre]

example : ¬ governanceCentre.recognized .earlierFrenchTextInEnglishPlaceholder := by
  simp [ServiceFacts.recognized, governanceCentre]

example : ¬ recognizedForArticle417 governanceCentre .laterFrenchConsolidation 20250604 True := by
  simp [recognizedForArticle417, sourceVersionStart]

example : ¬ recognizedForArticle417 governanceCentre .laterFrenchConsolidation 20241130 True := by
  simp [recognizedForArticle417, sourceVersionStart]

example : recognizedForArticle417 governanceCentre .laterFrenchConsolidation 20241201 True := by
  simp [recognizedForArticle417, sourceVersionStart, ServiceFacts.recognized, governanceCentre]

end QuebecLaw.CivilProcedure.HistoricalVictimSupportRecognition
