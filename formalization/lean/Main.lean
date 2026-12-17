import GTCA.Examples
import GTCA.NavigationExamples
import GTCA.Applications.SingleLanePassage

def main : IO Unit := do
  IO.println "GTCA Lean 4 formalisation"
  IO.println "Core definitions and example theorems typecheck."
  IO.println "1. Divergent objectives can share a viable state."
  IO.println "2. Divergent objectives can remain structurally compatible."
  IO.println "3. Aligned objectives need not share a viable state."
  IO.println "4. Structural possibilities can remain unknown and inoperable."
  IO.println "5. Separate escape can preserve future cooperation potential."
  IO.println "6. Joint escape can preserve future cooperation potential."
  IO.println "7. One agent can escape before a joint transition brings the other alongside."
  IO.println "8. Acquired viability cannot be destroyed during escape."
  IO.println "9. Separate survival without reconnection is insufficient."
  IO.println "10. Structural navigability need not be known or executable."
  IO.println "11. Opposing robot destinations can remain navigably compatible through a passing bay."
  IO.println "12. The passage route preserves distinct robot occupancy."
  IO.println "13. Every declared viable route position can still reach its own objective region."
