import QuebecLaw.ProfessionalCode.ArchivedCharteredAppraiserEthics

namespace QuebecLaw.ProfessionalCode.ArchivedCharteredAppraiserEthics

example : ¬ appraisalCompetenceSatisfied True True True False := by
  unfold appraisalCompetenceSatisfied archivedWordingApplies
  decide

example : appraisalCompetenceSatisfied True True True True := by
  unfold appraisalCompetenceSatisfied archivedWordingApplies
  decide

example : ¬ conditionalConsultingFeesPermitted True True True := by
  unfold conditionalConsultingFeesPermitted archivedWordingApplies
  decide

example : conditionalConsultingFeesPermitted True False True := by
  unfold conditionalConsultingFeesPermitted archivedWordingApplies
  decide

example : ¬ conditionalConsultingFeesPermitted False False True := by
  unfold conditionalConsultingFeesPermitted archivedWordingApplies
  decide

example : ¬ thirdPartyFeeAcceptanceSatisfied True True False True False := by
  unfold thirdPartyFeeAcceptanceSatisfied archivedWordingApplies
  decide

example : arrearsInterestPermitted True True True := by
  unfold arrearsInterestPermitted archivedWordingApplies
  decide

end QuebecLaw.ProfessionalCode.ArchivedCharteredAppraiserEthics
