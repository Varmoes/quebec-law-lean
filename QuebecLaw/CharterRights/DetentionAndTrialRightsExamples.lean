import QuebecLaw.CharterRights.DetentionAndTrialRights

namespace QuebecLaw.CharterRights

example : section24DeprivationComplies true true false = false := rfl
example : section24_1MeasureProhibited .personalSearch true = true := rfl
example : section25TreatmentComplies true false true = false := rfl
example : section26CorrectionalTreatmentComplies true true true false true = false := rfl
example : section27SeparationRequired true true true = false := rfl
example : section28GroundsNoticeComplies true true true false = false := rfl
example : section28_1ChargeNoticeComplies true false true = false := rfl
example : section29AccessAndNoticeComply true true true false = false := rfl
example : section30AppearanceOrReleaseComplies true false true = true := rfl
example : section30AppearanceOrReleaseComplies true false false = false := rfl
example : section31DenialProhibited .noDepositOrSurety true true false = true := rfl
example : section31DenialProhibited .surety true true true = false := rfl
example : section32HabeasCorpusRight true = true := rfl
example : section32_1TrialTimingComplies true false = false := rfl
example : section33PresumedInnocent true false = true := rfl
example : section33_1CompulsionProhibited true true true = true := rfl
example : section34AdvocateRight .assistance true = true := rfl
example : section35DefenceRightsRespected true true true false = false := rfl

end QuebecLaw.CharterRights
