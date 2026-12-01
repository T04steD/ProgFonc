open Gfile
open Fordfulkerson
open Graph

let () =

  (* Check the number of command-line arguments *)
  if Array.length Sys.argv <> 5 then
    begin
      Printf.printf
        "\n ✻  Usage: %s infile source sink outfile\n\n%s%!" Sys.argv.(0)
        ("    🟄  infile  : input file containing a graph\n" ^
         "    🟄  source  : identifier of the source vertex (used by the ford-fulkerson algorithm)\n" ^
         "    🟄  sink    : identifier of the sink vertex (ditto)\n" ^
         "    🟄  outfile : output file in which the result should be written.\n\n") ;
      exit 0
    end ;




    
  (* Arguments are : infile(1) source-id(2) sink-id(3) outfile(4) *)
  
  let infile = Sys.argv.(1)
  (*and outfile = Sys.argv.(4)*)
  
  (* These command-line arguments are not used for the moment. *)
  and _source = int_of_string Sys.argv.(2)
  and _sink = int_of_string Sys.argv.(3)
  in

  (* Open file *)
  let graph = from_file infile in 

  (* Rewrite the graph that has been read. *)
  (*let () = write_file outfile graph in
  
  ()*)

  let sigma = source graph in
  let sink = sink graph in
  Printf.printf "LA SOURCE : %d LE PUITS : %d" sigma sink ;
  let graphi = (new_node graph 6) in
  Printf.printf "JE VAIS REUSSIR\n";

  let f = create_empty_flow_from_string graphi in
  let path = givpathflow f [] (sourceflow f) in
  let pathval = givpathval f path in
  let res = (maxpath pathval 0) in
  let f2 = (add_to_flow f pathval res) in
  Printf.printf "%d" res;

  let () = exportflow "./graphs/graphflow.txt" f2 (string_of_int)
in ()

