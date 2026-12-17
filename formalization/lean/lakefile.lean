import Lake
open Lake DSL

package «gtca» where
  version := v!"0.1.0"

lean_lib GTCA where
  srcDir := "."

lean_exe gtca where
  root := "Main"
