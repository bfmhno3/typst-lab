// Inside its own folder the toy package is just a file import.
#import "lib.typ": greet
#greet("Typst")
// extra.sh installs the folder as @local/toy:0.1.0 and imports it by name.
