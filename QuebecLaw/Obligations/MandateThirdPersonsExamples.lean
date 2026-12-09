import QuebecLaw.Obligations.MandateThirdPersons

namespace QuebecLaw.Obligations

example : Article2157ContractingCapacity.ownName.mandataryPersonallyBound = some true := rfl
example : (Article2157ContractingCapacity.inMandatorsNameAndOnBehalf true).mandataryPersonallyBound =
    some false := rfl
example : (Article2157ContractingCapacity.inMandatorsNameAndOnBehalf false).mandataryPersonallyBound =
    none := rfl

example : article2158MandataryPersonallyBound true false false = true := rfl
example : article2158MandataryPersonallyBound true true false = false := rfl
example : article2158MandataryPersonallyBound true false true = false := rfl
example : article2158MandataryPersonallyBound false false false = false := rfl

example : (Article2159DisclosureFacts.mk true false false none false).mandataryPersonallyBound =
    true := rfl
example : (Article2159DisclosureFacts.mk true true false none false).mandataryPersonallyBound =
    false := rfl
example : (Article2159DisclosureFacts.mk false false true none false).mandataryPersonallyBound =
    true := rfl
example : Article2159DisclosureFacts.mandataryPersonallyBound
    ⟨false, false, false, some .underProtectionMandate, false⟩ = true := rfl
example : Article2159DisclosureFacts.mandataryPersonallyBound
    ⟨false, false, false, some .minor, true⟩ = false := rfl

example : (Article2160MandataryAct.performedWithinMandate false).bindsMandator = true := rfl
example : (Article2160MandataryAct.performedWithinMandate true).bindsMandator = false := rfl
example : (Article2160MandataryAct.exceededMandateLimits true).bindsMandator = true := rfl
example : (Article2160MandataryAct.exceededMandateLimits false).bindsMandator = false := rfl

example : article2161MayRepudiateSubstituteActs true false true = true := rfl
example : article2161MayRepudiateSubstituteActs true true false = true := rfl
example : article2161MayRepudiateSubstituteActs true true true = false := rfl
example : article2161MayRepudiateSubstituteActs false false false = false := rfl

example : (Article2162PostTerminationAct.mk true true false false).liableParty false =
    some .mandator := rfl
example : (Article2162PostTerminationAct.mk true false true false).liableParty true =
    some .mandatorsHeirs := rfl
example : (Article2162PostTerminationAct.mk true false false true).liableParty false =
    some .mandator := rfl
example : (Article2162PostTerminationAct.mk true false false false).liableParty true = none :=
  rfl
example : (Article2162PostTerminationAct.mk false true true true).liableParty false = none :=
  rfl

example : (Article2163ApparentMandateFacts.mk true true true false).liableAsIfMandate =
    true := rfl
example : (Article2163ApparentMandateFacts.mk true true true true).liableAsIfMandate =
    false := rfl
example : (Article2163ApparentMandateFacts.mk true false true false).liableAsIfMandate =
    false := rfl

example : article2164MandatorLiableForInjury true false true = false := rfl
example : article2164MandatorLiableForInjury true true true = true := rfl
example : article2164MandatorLiableForInjury false true false = false := rfl

example : article2165ProceduralRoute true true false = some .directAction := rfl
example : article2165ProceduralRoute true true true = some .interventionInMandatarysProceeding :=
  rfl
example : article2165ProceduralRoute false true true = none := rfl
example : article2165AvailableDefences true true true =
    [.mandateInconsistentWithContract, .defenceAgainstMandator, .defenceAgainstMandatary] := rfl

end QuebecLaw.Obligations
