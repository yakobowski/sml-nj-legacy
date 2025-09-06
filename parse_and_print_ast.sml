local
  val _ = CM.make "$smlnj/compiler.cm";
  val _ = CM.make "$smlnj/viscomp/parser.cm";
  val _ = CM.make "$smlnj/viscomp/basics.cm";

  structure C = Compile
  structure EM = ErrorMsg
  structure E = Environment
  structure PP = PrettyPrint
  structure PC = SMLofNJ.Internals.ProfControl
in
fun doit filename = let
  val source = Source.newSource(filename, TextIO.openIn filename, false, EM.defaultConsumer())
  val parser = SmlFile.parseOne source
in
  case parser() of
    NONE => print "parse error\n"
  | SOME ast => (
      ParserControl.astInternals := true;
      PPAst.lineprint := true;
      PP.with_pp (EM.defaultConsumer()) (fn ppstrm =>
        PPAst.ppDec (SOME source) ppstrm (ast, !Control_Print.printDepth))
    )
end
end
