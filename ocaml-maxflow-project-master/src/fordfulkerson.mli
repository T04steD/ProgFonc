open Graph

type 'a flow

val source: 'a graph -> id
(*val source: (int*int) graph -> id*)
val sink: 'a graph -> id


val existpath: 'a graph -> id -> bool
val givpath: 'a graph -> id list -> id -> int list


(* FLOW *)

val sourceflow: 'a flow -> id
val sinkflow: 'a flow -> id

(*create_empty_flow crée un flux à 0 pour tous les arcs (de valeur entière) d'un graphe donné
create_empty_flow_from_string crée un flux à 0 pour tous les arcs (de valeur string) d'un graphe donné*)
val create_empty_flow_from_string: string graph -> int flow
val create_empty_flow: int graph -> int flow

val existpathflow: int flow -> int graph -> int list -> int -> bool

(*givpathflow donne un chemin de la source vers le sink,
givpathval renvoie la liste des flux et capacités de chaque arrête le long d'un chemin*)
val givpathflow: int flow -> int graph -> id list -> id list -> id -> id list
val givpathval: int flow -> id list -> (int * int) list

(*maxpath renvoie la valeur maximale que l'on peut incrémenter le long d'un chemin donné*)
val maxpath: (int*int) list -> int -> int

(*add_to_flow rajoute la valeur indiquée à tous les flux d'un chemin spécifié*)
val add_to_flow: int flow -> id list -> int -> int flow

val n_iter_sorted_flow: 'a flow -> (id -> unit) -> unit
val e_fold_flow : 'a flow -> ('b -> ('a * 'a) Graph.arc -> 'a -> 'a -> 'b) -> 'b -> 'b


val createresidual: int flow -> int graph

(*
val fordfulkerson: 'a graph -> (int * 'a) graph*)