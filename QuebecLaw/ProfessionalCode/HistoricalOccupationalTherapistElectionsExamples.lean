import QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistElections

namespace QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistElections

example : historicallyApplicable True 20120725 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable True 20120726 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable False 20120725 := by
  unfold historicallyApplicable
  decide

example : regionalNoticeSatisfied True 20111001 60 True := by
  unfold regionalNoticeSatisfied historicallyApplicable
  decide

example : ¬ regionalNoticeSatisfied True 20111001 44 True := by
  unfold regionalNoticeSatisfied historicallyApplicable
  decide

example : secretarySubstitutionRequired True 20111001 (-60) True False := by
  unfold secretarySubstitutionRequired historicallyApplicable
  decide

example : ballotRejectionGround True 20111001 4 3 True True False False False False := by
  unfold ballotRejectionGround historicallyApplicable
  decide

example : ¬ ballotRejectionGround True 20111001 1 3 True True False False False False := by
  unfold ballotRejectionGround historicallyApplicable
  decide

end QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistElections
