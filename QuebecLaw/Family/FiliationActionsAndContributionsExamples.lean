import QuebecLaw.Family.FiliationActionsAndContributions

namespace QuebecLaw.Family

example : ¬ possessionPriorityArt542_19 True True True False := by
  simp [possessionPriorityArt542_19]
example : possessionPriorityArt542_19 True True False True := by
  simp [possessionPriorityArt542_19]

example : ¬ projectFiliationContestationArt542_20 True False False := by
  simp [projectFiliationContestationArt542_20]
example : interestedPersonMayContestArt542_21 True True := ⟨trivial, trivial⟩

example : ¬ contestationMayBeGrantedArt542_22 True False := by
  simp [contestationMayBeGrantedArt542_22]
example : ¬ maySeekPermanentRestorationArt542_22 True True True := by
  simp [maySeekPermanentRestorationArt542_22]

example : ¬ requiredContestationJoinedArt542_23 (some .spousalPresumption) False := id
example : requiredContestationJoinedArt542_23 none False := trivial

example : childMayObjectArt542_24 True True := ⟨trivial, trivial⟩
example : ¬ filiationActionProperlyDirectedArt542_25 True True False := by
  simp [filiationActionProperlyDirectedArt542_25]

example : ¬ modeOfProofPassesArt542_26 .testimony False False := by
  simp [modeOfProofPassesArt542_26]
example : commencementOfProofArt542_27 .domesticRecordsOrPapers True := trivial
example : modeOfProofPermittedInOppositionArt542_28 .testimony := trivial
example : judgmentMayProveAssaultArt542_29 True := trivial

example : ¬ geneticAnalysisMayBeOrderedArt542_30 True True True True False False := by
  simp [geneticAnalysisMayBeOrderedArt542_30]
example : geneticAnalysisMayBeOrderedArt542_30 True True True False False False := by
  simp [geneticAnalysisMayBeOrderedArt542_30]

example : ¬ deceasedParticipationPresumedArt542_31 True True False := by
  simp [deceasedParticipationPresumedArt542_31]
example : ¬ courtMayEstablishPosthumousFiliationArt542_31 True True False := by
  simp [courtMayEstablishPosthumousFiliationArt542_31]

example : filiationActionPassesTimeGateArt542_32 none 1200 := trivial
example : ¬ filiationActionPassesTimeGateArt542_32 (some 1095) 1096 := by
  simp [filiationActionPassesTimeGateArt542_32]

example : ¬ initialLumpSumContributionDueArt542_33 True True True := by
  simp [initialLumpSumContributionDueArt542_33]
example : additionalContributionDueArt542_34 True True False False True := by
  simp [additionalContributionDueArt542_34]

example : adultChildMaySeekDirectPaymentArt542_35 True True True := ⟨trivial, trivial, trivial⟩
example : ¬ needWithinDirectPaymentScopeArt542_35 1000 1500 1499 := by
  simp [needWithinDirectPaymentScopeArt542_35]

example : ¬ geneticAnalysisMayBeOrderedArt542_36 True False True := by
  simp [geneticAnalysisMayBeOrderedArt542_36]
example : adversePresumptionAvailableArt542_30And542_36 True True := ⟨trivial, trivial⟩

example : contributionClaimPassesTimeGateArt542_37 .victim none 999 := trivial
example : ¬ contributionClaimPassesTimeGateArt542_37 .childOfFullAge (some 184) 185 := by
  simp [contributionClaimPassesTimeGateArt542_37]

end QuebecLaw.Family
