import QuebecLaw.IndustrialAccidents.DeemedWorkersAndRegistration

namespace QuebecLaw.IndustrialAccidents.DeemedWorkersAndRegistration

example : section9DeemedWorker ⟨true, true, false, false, true, false, true, false⟩ = true := rfl
example : section9DeemedWorker ⟨true, true, false, false, true, true, true, false⟩ = false := rfl
example : section10StudentEmployer .schoolServiceCentre true true false true = none := rfl
example : section10StudentEmployer .schoolBoard true false true false = some .schoolBoard := rfl
example : section10_1DeemedWorkerOfHiringPerson true = true := rfl
example : section11DeemedGovernmentWorker (.individualAndFamilyAssistanceProgram true) = false :=
  rfl
example : section11DeemedGovernmentWorker (.compensatoryOrAdaptationProgram true) = false := rfl
example : section11DeemedGovernmentWorker .criminalCodeAlternativeMeasures = true := rfl
example : section12DeemedEmployer true .acceptedOrRequiredUnderSection23Or57NationalEmergency =
    some .government := rfl
example : section12DeemedEmployer true
    .acceptedOrRequiredUnderSection23Or57MinisterDeclaredForMunicipality = some .localMunicipality :=
  rfl
example : section12ReturnToWorkRightApplies = false := rfl
example : section12_0_1DeemedWorkerOfMunicipalFireServiceAuthority true true false = false := rfl
example : section12_1DeemedWorkerOfReintegrationSupportFund true true true = true := rfl
example : section13VolunteerDeemedWorker true true false ⟨true, true, true, true, true, true⟩ =
    false := rfl
example : section13VolunteerDeemedWorker true true true ⟨true, true, true, true, true, true⟩ =
    true := rfl
example : section14CommissionRequestComplies true true false true = false := rfl
example : section15WorkerStatusAvailable .beneficiaryUnderCreeHealthAndSocialServicesAct
    true true false = false := rfl
example : section16DeemedEmployerAvailable true (some .agency) = some .agency := rfl
example : section17ActAppliesToFederalEmployee true false = false := rfl
example : section18RegistrationAvailable (.employer true) = false := rfl
example : section18RegistrationUnnecessaryForBoardDuties true true = true := rfl
example : section19DeemedEmployerForChapter .qualifyingAssociationRegistersMembers .chapterXIII =
    false := rfl
example : section19DeemedEmployerForChapter .individualRegistersQualifyingHiredWorker .chapterXIII =
    true := rfl
example : section19IndividualRegistrantNoticeComplies true true false = false := rfl
example : section20EntitledToBenefitsAsWorker true true = true := rfl
example : section21RegistrationNoticeComplies true true true false = false := rfl
example : section21ProtectionAmountPermitted 35000 35000 80000 = true := rfl
example : section21ProtectionAmountPermitted 80001 35000 80000 = false := rfl
example : section22MemberPublicationComplies true true 30 = true := rfl
example : section22MemberPublicationComplies true true 31 = false := rfl
example : section23ProtectionCessationDay (.individualAssessmentUnpaidWhenDue 20) = some 20 := rfl
example : section23ProtectionCessationDay (.associationNonpaymentNoticePublished 30) = some 40 :=
  rfl
example : section23AssociationNonpaymentPublicationComplies true 31 = false := rfl
example : section24DeregistrationNoticeComplies true true false 30 = false := rfl
example : section24DeregistrationNoticeComplies false true false 30 = true := rfl

end QuebecLaw.IndustrialAccidents.DeemedWorkersAndRegistration
