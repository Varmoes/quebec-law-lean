import QuebecLaw.MedicalAct.ElectionRegions

namespace QuebecLaw.MedicalAct.ElectionRegions

example : directors .montreal = 8 := rfl
example : administrativeRegions .mauricieCentreDuQuebec = [4, 17] := rfl
example : seatsFirstElectedInOctober .monteregie 1996 +
    seatsFirstElectedInOctober .monteregie 1998 = directors .monteregie := rfl
example : seatsFirstElectedInOctober .laval 1996 = 0 := rfl

end QuebecLaw.MedicalAct.ElectionRegions
