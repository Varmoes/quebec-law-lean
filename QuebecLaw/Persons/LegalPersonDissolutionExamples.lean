import QuebecLaw.Persons.LegalPersonDissolution

namespace QuebecLaw.Persons

example : article355Dissolved .annulmentOfConstitutingAct = true := rfl
example : article355Dissolved (.impossibilityOfAchievingObject false) = false := rfl
example : article356MeetingConsent true 30 2 3 false = true := rfl
example : article356MeetingConsent true 45 2 3 false = true := rfl
example : article356MeetingConsent true 46 3 3 false = false := rfl
example : article356MeetingConsent true 30 0 0 false = false := rfl
example : article356MeetingConsent true 30 2 4 false = false := rfl
example : article357PersonalityContinues true = true := rfl
example : article357PersonalityContinues false = false := rfl
example : article358DirectorsDutiesDischarged ⟨true, true, false, true⟩ = false := rfl
example : article358DirectorsDutiesDischarged ⟨true, false, false, true⟩ = true := rfl
example : article358DirectorsPotentiallyLiable ⟨true, true, false, true⟩ = true := rfl
example : article358InterestedPersonMayApply ⟨true, true, false, true⟩ true = true := rfl
example : article358LiquidatorCommencementCompliant false = false := rfl
example : article359NoticeFilingCompliant .revocation true false = false := rfl
example : article359OpposableToThirdPersons .revocation true = true := rfl
example : article360LiquidatorPowers =
    [.seisinOfLegalPersonsProperty, .fullAdministrationOfPropertyOfOthers] := rfl
example : article360MayRequireDocumentOrExplanation true false = false := rfl
example : article361OrdinarySequence =
    [.repayDebts, .reimburseContributions, .partitionAmongMembers, .devolveResidueToState] := rfl
example : article361MemberPartition false = .equalShares := rfl
example : article361UseUndividedPartitionRules true = true := rfl
example : article361ThirdPersonContributionDestinations true true =
    [.legalPersonOrTrustWithSimilarObjectives] := rfl
example : article361ThirdPersonContributionDestinations false true = [.state, .equalMemberShares] :=
  rfl
example : article361ThirdPersonContributionDestinations false false = [.state] := rfl
example : article362MustRetainRecords false false = true := rfl
example : article362MayDisposeOfRecords true true = false := rfl
example : article362MayDisposeOfRecords true false = true := rfl
example : article363RevenueMinisterTakesOverWithLiquidatorRightsAndObligations true false false =
    true := rfl
example : article363RevenueMinisterTakesOverWithLiquidatorRightsAndObligations true false true =
    false := rfl
example : article364LiquidationClosed true true false = false := rfl
example : article364OtherRegistrationsCancelled true false = false := rfl
example : article364OtherRegistrationsCancelled true true = true := rfl

end QuebecLaw.Persons
