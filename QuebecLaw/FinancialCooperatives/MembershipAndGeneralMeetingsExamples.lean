import QuebecLaw.FinancialCooperatives.MembershipAndGeneralMeetings

namespace QuebecLaw.FinancialCooperatives.MembershipAndGeneralMeetings

example : withdrawalActionTimely191 .windUp 91 none = false := by decide
example : dissolutionActionTimely192 .windUp 91 (some 92) = true := by decide
example : federationMembershipContinues193 false true false false false false = true := by decide
example : commonCharacteristicLimitSatisfied200_1 3 100 none = true := by decide
example : commonCharacteristicLimitSatisfied200_1 4 100 none = false := by decide
example : suspensionWithinLimit206 7 = false := by decide
example : ordinaryNoticeTiming212 45 = true := by decide
example : noticeWaived213 false true true = false := by decide
example : quorumSufficient214 4 (some 5) true true = true := by decide
example : quorumSufficient214 4 (some 5) true false = false := by decide
example : membershipDurationAllowsVote216 89 = false := by decide
example : ordinaryDecisionPassed216_1 2 4 true true = true := by decide
example : specialDecisionPassed216_1 2 3 = true := by decide

end QuebecLaw.FinancialCooperatives.MembershipAndGeneralMeetings
