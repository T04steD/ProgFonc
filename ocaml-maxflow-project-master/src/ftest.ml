open Gfile
open Fordfulkerson
(*open Graph*)



let () =
  Printf.printf "test\n%!";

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

  Printf.printf "test2\n%!";
  let f = create_empty_flow_from_string graph in
  let resid = createresidual f in
  let path = givpathflow f resid [] [] (sourceflow f) in
  let pathval = givpathval f path in
  let res = (maxpath pathval max_int) in
  let f2 = (add_to_flow f path res) in
  let resid2 = createresidual f2 in
  let path2 = givpathflow f2 resid2 [] [] (sourceflow f2) in
  let pathval2 = givpathval f2 path2 in
  let res2 = (maxpath pathval2 max_int) in
  let f3 = (add_to_flow f2 path2 res2) in
  let resid3 = createresidual f3 in
  Printf.printf "test3\n%!";

  let () = exportflow "./graphs/graphflow.txt" f3 (string_of_int) in
  let () = export "./graphs/graphresid.txt" resid3 (string_of_int) in

  let path3 = givpathflow f3 resid3 [] [] (sourceflow f2) in
  Printf.printf "test3\n%!";
  let pathval3 = givpathval f3 path3 in
  let res3 = (maxpath pathval3 max_int) in
  Printf.printf "test4\n%!";
  let f4 = (add_to_flow f3 path3 res3) in

  let () = exportflow "./graphs/graphflow.txt" f4 (string_of_int) 
in ()

