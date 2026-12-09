import QuebecLaw.ConstructionLabour.CommissionGovernanceAndInspection

namespace QuebecLaw.ConstructionLabour

example : constructionBoardRequiredCommitteesEstablished true true false = false := by decide
example : constructionBoardCommitteeCompositionCompliant .governanceAndEthics 3 1 1 true true
    false = true := by decide
example : constructionBoardCommitteeCompositionCompliant .audit 2 1 1 true true false =
    false := by decide
example : constructionBoardCommitteeQuorum 3 false = false := by decide
example : constructionCommissionMinutesAuthentic true .secretary = true := by decide
example : constructionCommissionDocumentAuthentic true .other = false := by decide
example : constructionInspectionEntryAuthorized true false true = false := by decide
example : constructionInspectionRecordingAuthorized true false = false := by decide
example : constructionQualificationProofSufficient true true false = false := by decide
example : constructionPublicContractLicenceReferenceDate false = .awardWithoutCallForTenders :=
  by decide
example : constructionPublicContractProofSufficient true false = false := by decide
example : commissionMaySuspendConstructionForMissingProof true false = false := by decide
example : constructionSuspensionDecisionCommunicationCompliant true true false = false := by decide
example : constructionWorkContraryToSuspensionProhibited true true = true := by decide

end QuebecLaw.ConstructionLabour
