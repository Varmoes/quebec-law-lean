import QuebecLaw.CitiesAndTowns.Provisions596To630

namespace QuebecLaw.MunicipalCode.Provisions586To630

/-- Article 520, seizure during inspection under a local municipal by-law made under this Code. -/
def localMunicipalSeizureAuthorized
    (localMunicipalBylawAuthorizes duringInspection violatesCodeBylawInSaleOfferOrDelivery : Prop) :
    Prop :=
  CitiesAndTowns.Provisions596To630.seizureAuthorized
    localMunicipalBylawAuthorizes duringInspection violatesCodeBylawInSaleOfferOrDelivery

end QuebecLaw.MunicipalCode.Provisions586To630
