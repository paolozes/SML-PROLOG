(* 1. Returns max number*)
fun max(x:int,y:int,z:int) =
   if ((x>y) andalso (x>z)) then x
   else (if (y>z) then y else z);
max(3,2,2);   
max(1,5,4);    
max(2,3,9);

(* 2. Factorial function*)
fun factorial(x) =
  if x=0 then 1
   else x*factorial(x-1);
factorial(5);
factorial(8);
factorial(3);