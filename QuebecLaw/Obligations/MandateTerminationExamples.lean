import QuebecLaw.Obligations.MandateTermination

namespace QuebecLaw.Obligations

example : Article2175MandateEvent.deathOfEitherParty.terminatesMandate = true := rfl
example : (Article2175MandateEvent.bankruptcy true).terminatesMandate = false := rfl
example : (Article2175MandateEvent.bankruptcy false).terminatesMandate = true := rfl
example : Article2175MandateEvent.terminatesMandate
    (.adultTutorshipOrProtectionMandateHomologation false) = false := rfl

example : article2176MandatorNotationProcedure false =
    .requireReturnOfPowerOfAttorneyAndMarkTermination := rfl
example : article2176MandatorNotationProcedure true = .markCopyOfNotarialActEnMinute := rfl
example : Article2176NotationLocation.writingAttachedToApplicableCopy.allowed = true := rfl
example : Article2176NotationLocation.other.allowed = false := rfl
example : article2176DepositaryNotationDue true true = true := rfl
example : article2176DepositaryNotationDue true false = false := rfl
example : article2176DuplicateDue true = true := rfl

example : article2177MayApply true true false true = true := rfl
example : article2177MayApply true false true true = false := rfl
example : article2178RenunciationEffective true false = false := rfl
example : article2178EarnedRemunerationDue true false = false := rfl
example : article2178MandataryMustRepairInjury true false true = true := rfl
example : article2178MandataryMustRepairInjury true true true = false := rfl
example : article2179NoUnilateralEndingCommitmentAllowed false true = true := rfl
example : article2179MandateEndsDespiteCommitment true = true := rfl
example : article2180ReplacementRevokesFirstMandate true false = false := rfl
example : article2180ReplacementRevokesFirstMandate true true = true := rfl

example : article2181MandatorsObligationUnaffectedByRevocation true = true := rfl
example : article2181MandatorMustRepairInjury true false false = false := rfl
example : article2181ThirdPersonUnaffected true true = true := rfl
example : article2181ThirdPersonUnaffected true false = false := rfl
example : article2182MandataryMustActAfterTermination true true false = true := rfl
example : article2182MandataryMustActAfterTermination true false true = true := rfl
example : article2182_1NoticeToPublicCuratorDue true true = true := rfl
example : article2182_1NoticeToPublicCuratorDue false true = false := rfl

example : article2183NoticeToMandatorDue (some .death) true = true := rfl
example : article2183NoticeToMandatorDue (some .protectionMandateHomologated) false =
    false := rfl
example : article2183RepresentativeMustAct (some .initiationOfAdultTutorship) true true true =
    true := rfl
example : article2183RepresentativeMustAct (some .death) true false true = false := rfl
example : article2183NoticeToPublicCuratorDue true true true = true := rfl
example : article2183NoticeToPublicCuratorDue true false true = false := rfl

example : article2184AccountingDue true = true := rfl
example : article2184ReceivedItemMustBeRemitted true true = true := rfl
example : article2184BalanceBearsInterest true false = false := rfl
example : article2184BalanceBearsInterest true true = true := rfl
example : article2185DeductMandateDebt 100 20 = ⟨20, 80, 0⟩ := by decide
example : article2185DeductMandateDebt 20 100 = ⟨20, 0, 80⟩ := by decide
example : article2185MayRetain true true = true := rfl
example : article2185MayRetain true false = false := rfl

end QuebecLaw.Obligations
