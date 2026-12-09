import QuebecLaw.CivilProcedure.CompilationUpdate

namespace QuebecLaw.CivilProcedure

example : article783_compilationUpdateConsultationRequirements
    ⟨True, True, True, True, True, True⟩ :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ article783_compilationUpdateConsultationRequirements
    ⟨True, False, True, True, True, True⟩ :=
  fun requirements => requirements.2.1

example : ¬ article783_compilationUpdateConsultationRequirements
    ⟨True, True, True, True, True, False⟩ :=
  fun requirements => requirements.2.2.2.2.2

end QuebecLaw.CivilProcedure
