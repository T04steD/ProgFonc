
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



let rec existpathflow (f:int flow) (resi:int graph) visit src =
  if (src = sinkflow f) then true else
  match out_arcs resi src with
  | [] -> false
  | arclst -> List.exists ( fun arc -> if (arc.lbl = 0 || (List.mem arc.tgt visit)) then false else existpathflow f resi (src::visit) arc.tgt) arclst


let rec givpathflow (f:int flow) (resi:int graph) acu visit src =
  if (src = sinkflow f) then List.rev (src::acu) else
  match out_arcs resi src with
  | [] -> raise (Graph_error ("pas de chemin?"))
  | arclst -> let nextnode = List.find (fun arc -> match arc.lbl with 
    | 0 -> false
    | _ -> (existpathflow f resi [] arc.tgt && (not (List.mem arc.tgt visit)))) arclst in givpathflow f resi (src::acu) (src::visit) nextnode.tgt



let rec givpathval (f: int flow) listid = match listid with
  | [] -> []
  | s::trest -> match trest with
    | [] -> []
    | t::_ -> match (find_arc f s t) with
      | None -> raise (Graph_error ("Arc error"))
      | Some arc -> arc.lbl::(givpathval f trest)



let rec maxpath p acu = match p with
  | [] -> acu
  | (f,cap)::rest -> maxpath rest (min acu (cap-f))



let rec add_to_flow f lst n = match lst with
  | [] -> f
  | s::trest -> (match trest with
    | [] -> f
    | t::_ ->(match find_arc f s t with
      | None -> raise (Graph_error ("pas trouvé"))
      | Some old -> (match old.lbl with
        | (flo,cap) -> if (flo+n <= cap) then add_to_flow (new_arc f {src = old.src; tgt = old.tgt; lbl = (flo+n, cap)}) trest n
                      else raise (Graph_error ("flow supérieur à la capacité")))))
                  
let n_iter_sorted_flow gr f =
  let ids = n_fold gr (fun acc id -> id :: acc) [] in
  List.iter f (List.sort compare ids)
let e_fold_flow (gr : 'a flow) f acu =
  e_fold gr (fun acu arc -> let (fl, cap) = arc.lbl in f acu arc fl cap) acu


let createresidual (f:'a flow) =
  let resi = empty_graph in
  let resid = (n_fold f new_node resi) in
  e_fold f (fun gag (a:(int*int) arc) -> match a.lbl with
    | (sigma, gamma) -> let gigi = new_arc gag {src = a.src; tgt = a.tgt; lbl = (gamma - sigma)} in
    new_arc gigi {src = a.tgt; tgt = a.src; lbl = sigma}) resid