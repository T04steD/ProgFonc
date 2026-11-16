(* Yes, we have to repeat open Graph. *)
open Graph




let clone_nodes (gr:'a graph) = n_fold gr (fun g0 n -> new_node g0 n) empty_graph


let gmap gr f =
  let gri = empty_graph in 
  let gri2 = n_fold gr (new_node) gri in
    e_fold gr (fun gag a -> new_arc gag ({src = a.src; tgt = a.tgt ; lbl = (f a.lbl)})) gri2

let add_arc gr id1 id2 n = 
  match (find_arc gr id1 id2) with
    | None -> new_arc gr ({src = id1; tgt = id2; lbl = n})
    | Some a -> new_arc gr ({src = id1; tgt = id2; lbl = (a.lbl + n)})

    