import QuebecLaw.Insurers.PenalAndTransitionalRules

namespace QuebecLaw.FinancialDistribution.AdministrationCostsAndLimitation

def expenseChargedToAuthority
    (governmentIncurredForActApplication includedInAnnualGovernmentDetermination : Prop) : Prop :=
  governmentIncurredForActApplication ∧ includedInAnnualGovernmentDetermination

def coveredPenalProceedingTimely
    (offenceUnderTitle withinThreeYearsOfInquiryOpening withinFiveYearsOfOffence : Prop) : Prop :=
  offenceUnderTitle ∧ QuebecLaw.Insurers.PenalAndTransitionalRules.penalProceedingTimely
    withinThreeYearsOfInquiryOpening withinFiveYearsOfOffence

def certificateConclusive (secretaryCertifiedOpeningDate contraryEvidence : Prop) : Prop :=
  QuebecLaw.Insurers.PenalAndTransitionalRules.certificateConclusive
    secretaryCertifiedOpeningDate contraryEvidence

end QuebecLaw.FinancialDistribution.AdministrationCostsAndLimitation
