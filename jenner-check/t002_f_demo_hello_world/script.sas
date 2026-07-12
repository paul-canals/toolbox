/* Adapted from source/sas/functions/f_demo_hello_world.sas -- the PROC FCMP
   function body is theirs verbatim; the outer PROC FCMP/OPTIONS/DATA step
   wrapper is copied from the file's own documented \code usage example. */
proc fcmp outlib=WORK.functs.demo;
   function f_demo_hello_world(text $) $ 100;

      if lowcase(text) eq 'hello?' then do;
         return (cat(compress(text,'?'),'-','World!'));
      end;
      else do;
         return ('Who are you?');
      end;

   endsub;

quit;

options cmplib=WORK.functs;

data _null_;
   rc = f_demo_hello_world('Hello?');
   put rc=;
   rc2 = f_demo_hello_world('Whats up?');
   put rc2=;
run;
