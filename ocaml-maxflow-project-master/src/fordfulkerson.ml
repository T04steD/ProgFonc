
open Graph


type 'a flow = ('a * 'a) graph

let source (g:('a graph)) =
  n_fold g min max_int

(*let source (g:((int*int) graph)) =*)


let sink (g:'a graph) =
  n_fold g max min_int

(*let fordfulkerson g =*)
  
let rec existpath g src =
  if (src = sink g) then true else
  match out_arcs g src with
  | [] -> false
  | arclst -> List.for_all ( fun arc -> existpath g arc.tgt) arclst

let rec givpath (g:'a graph) acu src =
  if (src = sink g) then (src::acu) else
  match out_arcs g src with
  | [] -> raise (Graph_error ("pas de chemin?"))
  | arclst -> let nextnode = List.find (fun arc -> (existpath g arc.tgt)) arclst in givpath g (src::acu) nextnode.tgt




let sourceflow (f:('a flow)) =
  n_fold f min max_int

let sinkflow (f:('a flow)) =
  n_fold f max min_int


let create_empty_flow g = 
  let f = empty_graph in
  let fl = (n_fold g new_node f) in
  e_fold g (fun gag (a:int arc) -> new_arc gag {src = a.src; tgt = a.tgt; lbl = (0, a.lbl)}) fl

let create_empty_flow_from_string g =
  let f = empty_graph in
  let fl = (n_fold g new_node f) in
  e_fold g (fun gag (a:string arc) -> new_arc gag {src = a.src; tgt = a.tgt; lbl = (0, int_of_string a.lbl)}) fl




let rec givpathflow (f:'a flow) acu src =
  if (src = sink f) then List.rev (src::acu) else
  match out_arcs f src with
  | [] -> raise (Graph_error ("pas de chemin?"))
  | arclst -> let nextnode = List.find (fun arc -> (existpath f arc.tgt)) arclst in givpathflow f (src::acu) nextnode.tgt

let rec givpathval (f: 'a flow) listid = match listid with
  | [] -> []
  | s::trest -> match trest with
    | [] -> []
    | t::_ -> match (find_arc f s t) with
      | None -> raise (Graph_error ("Arc error"))
      | Some arc -> arc.lbl::(givpathval f trest)



let rec maxpath p acu = match p with
  | [] -> acu
  | (f,cap)::rest -> maxpath rest (max acu (cap-f))



let rec add_to_flow f lst n = match lst with
  | [] -> f
  | (s,t)::rest -> match find_arc f s t with
    | None -> raise (Graph_error ("pas trouvé"))
    | Some old -> match old.lbl with
      | (flo,cap) -> if (flo+n <= cap) then add_to_flow (new_arc f {src = old.src; tgt = old.tgt; lbl = (flo+n, cap)}) rest n
                    else raise (Graph_error ("flow supérieur à la capacité"))
                
let n_iter_sorted_flow gr f =
  let ids = n_fold gr (fun acc id -> id :: acc) [] in
  List.iter f (List.sort compare ids)
let e_fold_flow (gr : 'a flow) f acu =
  e_fold gr (fun acu arc -> let (fl, cap) = arc.lbl in f acu arc fl cap) acu