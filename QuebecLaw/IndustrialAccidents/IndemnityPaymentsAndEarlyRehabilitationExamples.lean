import QuebecLaw.IndustrialAccidents.IndemnityPaymentsAndEarlyRehabilitation

namespace QuebecLaw.IndustrialAccidents

example : section132Cessation (some 8) (some 5) false = .notificationDate 5 := rfl
example : section132Cessation (some 8) (some 5) true = .underSection48 := rfl
example : section132ReportQualifies true true false = false := rfl
example : section133IncomeReplacementRecovery true true 120 = some 120 := rfl
example : section134OrdinaryPaymentDate 10 20 = 20 := rfl
example : section134EarlierPaymentAvailable true false true = false := rfl
example : section135DeathCompensationInterestTerms 5 2 = ⟨5, 2, true, true⟩ := rfl
example : section136Section101CeasesInMonth 12 = 13 := rfl
example : section137PayCustodian true = true := rfl
example : section137Section102FirstParagraphCeasesInMonth 3 = 4 := rfl
example : section138Section102SecondParagraphPaymentDate (.betweenSchoolTerms 90) = 90 := rfl
example : section139PaymentDate .section104 (.withinSchoolTerm 90) = 90 := rfl
example : section140PaymentCondition true true false = false := rfl
example : section141Recipient true none (some "A") =
    some (.commissionDesigneeWithTutorsPowersAndDuties "A") := rfl
example : section141PublicCuratorMustBeNotified (.mandatary "A") = false := rfl
example : section142MayReduceOrSuspend (.workerConduct true (.impedesOrFailsMedicalExam true)) =
    false := rfl
example : section142MayReduceOrSuspend (.workerConduct false .failsNoticeToEmployerUnder274) =
    false := rfl
example : section142MayReduceOrSuspend .beneficiarySuppliesInaccurateInformation = true := rfl
example : section143RetroactivePaymentFrom true 3 = some 3 := rfl
example : section144IndemnityUnassignableAndNontaxable true = true := rfl
example : section144SeizurePermitted true true 100 51 = false := rfl
example : section144DeductionRecipient (.recoverableQuebecPensionPlanDisabilityOrRetirementPension true false) =
    none := rfl
example : section144_1Paragraph2DeductionRemittedToPayingEmployer .collectiveAgreementOrderOnSameMatter
    false 200 = none := rfl
example : section144_1Paragraph6EmployerReimbursement .labourStandardsAct123_15 200 100 = 100 := rfl
example : section145EarlyReintegrationMeasureAvailable true true true true = true := rfl
example : section145WorkplaceReinstatementMeasuresAvailable true false = false := rfl
example : section145_1EarlyNonReintegrationMeasureAvailable true true true false true = false := rfl
example : section145_2SubmissionBeforeGrantOrImplementationRequired false = false := rfl
example : section145_2HealthProfessionalMustApprove true true = true := rfl
example : section145_3EarlyMeasureCessationDate (some 10) (some 12) (some 7) = some 7 := rfl
example : section145_3MayCarryIntoPersonalProgram true true = true := rfl
example : section145_4MeasureMustBeInterrupted true false = false := rfl
example : section145_5EmployerMaySelectSection180Option true false = false := rfl

end QuebecLaw.IndustrialAccidents
