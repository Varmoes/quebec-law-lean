import QuebecLaw.ResidentialLease.CoreOccupancyRight

namespace QuebecLaw.ResidentialLease

example : article1936BarsEviction false = true := rfl
example : article1936BarsEviction true = false := rfl

example : (article1937LeaseEffect .voluntaryAlienation).ordinaryRenewalRulesApply =
    true := rfl
example : (article1937LeaseEffect .forcedAlienation).leaseContinues = true := rfl
example : (article1937LeaseEffect .extinctionOfLessorsTitle).newLessorHasLeaseRightsAndObligations =
    true := rfl
example : (article1937LeaseEffect .forcedAlienation).permitsResiliationByChangeAlone =
    false := rfl

end QuebecLaw.ResidentialLease
