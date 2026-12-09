import QuebecLaw.Family.JudicialSurrogacyFiliation

namespace QuebecLaw.Family

example : article541_20InitialFiliationRouteAvailable true .acknowledgmentOrBlood = true := rfl
example : article541_20InitialFiliationRouteAvailable true
    .spousalPresumptionRegardingPersonWhoGaveBirth = false := rfl
example : article541_20InitialFiliationRouteAvailable true .thirdPersonContributorForParentalProject =
    false := rfl
example : article541_20OnlyCourtMayChangeFiliation true = true := rfl
example : article541_20ApplicationWithinAllowedTime 60 false = true := rfl
example : article541_20ApplicationWithinAllowedTime 61 false = false := rfl
example : article541_20ApplicationWithinAllowedTime 61 true = true := rfl
example : article541_21JudicialDisposition true .consentEstablished .bothSpouses =
    .confirmsProjectAndEstablishesExclusiveFiliationFromBirth .bothSpouses := rfl
example : article541_21JudicialDisposition true .deemedUnderArticle541_23 .personAlone =
    .confirmsProjectAndEstablishesExclusiveFiliationFromBirth .personAlone := rfl
example : article541_21JudicialDisposition false .presumedUnderArticle541_24 .personAlone =
    .declaresProjectNullAndDismissesApplication := rfl
example : article541_21JudicialDisposition true .consentNotEstablished .bothSpouses =
    .declaresProjectNullAndDismissesApplication := rfl
example : article541_22FiliationChangeProceedsDespiteCircumstance true .death = true := rfl
example : article541_22FiliationChangeProceedsDespiteCircumstance false .disappearance =
    false := rfl
example : article541_23ConsentDeemed .died true 29 = false := rfl
example : article541_23ConsentDeemed .died true 30 = true := rfl
example : article541_23ConsentDeemed .becameIncapableOfGivingConsent false 30 = false := rfl
example : article541_24ConsentPresumed true true 30 = true := rfl
example : article541_24ConsentPresumed false true 30 = false := rfl
example : article541_25CourtRulesOnFees true true .advocate .bothSpouses =
    some .bothSpousesSolidarily := rfl
example : article541_25CourtRulesOnFees true true .notary .personAlone =
    some .personAlone := rfl
example : article541_25CourtRulesOnFees true false .notary .personAlone = none := rfl

end QuebecLaw.Family
