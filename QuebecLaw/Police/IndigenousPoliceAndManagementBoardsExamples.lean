import QuebecLaw.Police.IndigenousPoliceAndManagementBoards

namespace QuebecLaw.Police

example : indigenousPoliceForceRecognizedDuringAgreement true false = false := by decide
example : indigenousPoliceHiringStandardPrevails true true = true := by decide
example : indigenousPoliceAgreementTablingTimely (.resumptionWhenAssemblyNotSitting 16) =
    false := by decide
example : indigenousPoliceForceHasOffenceJurisdiction true true false = true := by decide
example : indigenousBoardFormationNoticeRecipientMatches .minister .government = false := by decide
example : indigenousPoliceBoardEstablishmentOrderCompliant true false true = false := by decide
example : governmentMayAmendIndigenousPoliceBoardEstablishmentOrder false = false := by decide
example : indigenousPoliceBoardDissolutionOrderAuthorized false false true = true := by decide
example : indigenousPoliceBoardQuorum 2 4 = false := by decide
example : indigenousPoliceBoardQuorum 3 4 = true := by decide
example : indigenousPoliceBoardDecisionHasMajority 51 100 = true := by decide
example : indigenousPoliceBoardReelectionPreservesOffice .frenchElectionPrecedesTermExpiry
    true true false = true := by decide
example : indigenousPoliceBoardReelectionPreservesOffice .englishElectionHeldAfterTermExpiry
    true true false = false := by decide
example : indigenousPoliceBoardDirectorCeasesOffice true true = false := by decide
example : adaptedIndigenousPoliceAgreementProvisionApplies true 90 = false := by decide
example : adaptedIndigenousPoliceAgreementProvisionApplies true 93 = true := by decide

end QuebecLaw.Police
