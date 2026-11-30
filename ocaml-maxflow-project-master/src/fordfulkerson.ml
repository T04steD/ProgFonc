open Tools
open Graph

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

let rec givpathflow (g:'a graph) acu src =
  if (src = sink g) then (src::acu) else
  match out_arcs g src with
  | [] -> raise (Graph_error ("pas de chemin?"))
  | arclst -> let nextnode = List.find (fun arc -> (existpath g arc.tgt)) arclst in givpath g (src::acu) nextnode.tgt

let rec maxpath p acu = match p with
  | [] -> acu
  | (f,cap)::rest -> maxpath rest (max acu (cap-f))

let create_empty_flow g = 
  gmap g (fun a -> (0,int_of_string a))

let rec add_to_flow f lst n = match lst with
  | [] -> f
  | (s,t)::rest -> match find_arc f s t with
    | None -> raise (Graph_error ("pas trouvé"))
    | Some old -> match old.lbl with
      | (flo,cap) -> if (flo+n <= cap) then add_to_flow (new_arc f {src = old.src; tgt = old.tgt; lbl = (flo+n, cap)}) rest n
                    else raise (Graph_error ("flow supérieur à la capacité"))