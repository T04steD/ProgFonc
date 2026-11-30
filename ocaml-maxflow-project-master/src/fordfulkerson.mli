open Graph

val source: 'a graph -> id
(*val source: (int*int) graph -> id*)
val sink: 'a graph -> id


val existpath: 'a graph -> id -> bool
val givpath: 'a graph -> id list -> id -> id list
val maxpath:  list -> int -> int
val create_empty_flow: string graph -> (int * int) graph
val add_to_flow: (int * int) graph -> (id * id) list -> int -> (int * int) graph
(*
val fordfulkerson: 'a graph -> (int * 'a) graph*)