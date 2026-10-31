package beetpx_bpx

// Basic `(x,y)` coordinates type.
Xy :: [2]f64

// TODO: Double-check later on if the Xy_Int is really needed in public API.
//       Maybe we should just always use float Xy for sake of simplicity?
// TODO: Should we make it specific size of int, e.g. int32?

// Basic `(x,y)` coordinates type, as integers.
Xy_Int :: [2]int
