(*open Tools*)
open Graph

let source (g:('a graph)) =
  n_fold g min max_int

let sink (g:'a graph) =
  n_fold g max min_int

(*let fordfulkerson g =*)
  (*let flow g = 
    gmap g (fun a -> (0,a)) in*)
  




  
let rec existpath (g:'a graph) src =
  if (src = sink g) then true else
  match out_arcs g src with
  | [] -> false
  | arclst -> List.for_all ( fun arc -> existpath g arc.tgt) arclst