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

(* 3. GCD function*)
fun gcd(m,n):int = if m=n then n
                   else if m>n then gcd(m-n,n)
                   else gcd(m,n-m);
gcd(12,30);
gcd(1,20);
gcd(126,2357);

(* 4. Tuples*)
val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");
#1(t1);
#2(#2(t2));
#3(t3);

(* 5. Concatenate two lists*)
fun concat(x,y) = if x=[] then y
                  else hd(x)::concat(tl(x),y);
concat([1,2],[3,4,5]);
concat([],[1,2]);
concat([1,2],[]);

(* 6. Length of a list*)
fun length(L) =
  if (L=nil) then 0
   else 1+length(tl(L));
length[1,2,3];
length[[5],[4],[3],[2,1]];
length[];

(* 7. Double all elements*)
fun doubleall(L) =
  if L=[] then []
   else (2*hd(L))::doubleall(tl(L));
doubleall[1,3,5,7];
doubleall[0];
doubleall[~2,4];

(* 8. Reverse a list*)
fun reverse(L) =
  if L = nil then nil
   else reverse(tl(L)) @ [hd(L)];
reverse [1,2,3];
reverse ["a","b"];
reverse [[1],[2,3]];

(* 9. Reverse with pattern matching*)
fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];
reverse [1,2,3];
reverse [1.5,2.5];
reverse [true];

(* 10. Factorial with pattern matching*)
fun fact(0) = 1
  | fact(n) = n*fact(n-1);
fact(0);
fact(5);
fact(6);

(* 11. Reverse for any type*)
fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];
reverse1 [1.0,2.0,3.0];
reverse1 [1,2,3];
reverse1 ["x","y","z"];

(* 12. Double function*)
fun double(x) = 2*x;
double(222);
double(0);
double(~5);

(* 13. Square function*)
fun square(x) = (x:int)*x;
square(3);
square(~4);
square(0);

(* 14. Apply a function to a list*)
fun apply(f,L) =
  if (L=[]) then []
   else f(hd(L))::(apply(f,tl(L)));
apply(square,[2,3,4]);
apply(double,[1,3,5,7]);
apply(factorial,[1,2,3]);

(* 15. Exponent function*)
fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);
exp(2,3);
exp(5,0);
exp(3,4);

(* 16. Curried exponent function*)
fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);
exp1 2 3;
exp1 5 0;
exp1 3 4;

(* 17. Nat addition*)
datatype Nat = Zero | Suc of Nat;
fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);
plus (Suc(Zero)) (Suc(Zero));
plus Zero (Suc(Zero));
plus (Suc(Suc(Zero))) Zero;

(* 18. Nat multiplication*)
fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;
times (Suc(Zero)) (Suc(Zero));
times (Suc(Suc(Zero))) Zero;
times (Suc(Suc(Zero))) (Suc(Zero));

(* 19. Nat to int*)
fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;
natint(Suc(Suc(Suc(Zero))));
natint(Zero);
natint(times (Suc(Suc(Zero))) (Suc(Suc(Suc(Zero)))));

(* 20. Int to Nat*)
fun intnat 0 = Zero
  | intnat n = Suc(intnat(n-1));
intnat(3);
intnat(0);
natint(intnat(7));

(* Binary tree datatype and sample trees*)
datatype 'a BinaryTree = btempty
                       | bt of 'a * 'a BinaryTree * 'a BinaryTree;
val Tree = bt(2,btempty,
              bt(3,btempty,
                 bt(7,bt(6,bt(5,btempty,btempty),
                           btempty),
                      bt(8,btempty,btempty))));
val Tree1 = bt(3,btempty,btempty);
val Tree2 = bt(5,bt(1,btempty,btempty),btempty);
val Tree3 = bt(7,bt(4,btempty,btempty),
               bt(12,btempty,btempty));
val Tree4 = bt("*",
               bt("/",
                  bt("-",bt("7",btempty,btempty),
                         bt("a",btempty,btempty)),
                  bt("5",btempty,btempty)),
               bt("exp",
                  bt("+",bt("a",btempty,btempty),
                         bt("b",btempty,btempty)),
                  bt("3",btempty,btempty)));
val Expression =
  bt("+",
     bt("*",
        bt("+",
           bt("2",btempty,btempty),
           bt("5",btempty,btempty)),
        bt("*",
           bt("3",btempty,btempty),
           bt("4",btempty,btempty))),
     bt("*",
        bt("1",btempty,btempty),
        bt("6",btempty,btempty)));
val Small = bt(1,bt(0,btempty,btempty),bt(2,btempty,btempty));

(* 21. Lookup in a binary search tree*)
fun lookup(btempty,_) = false
  | lookup(bt(root:int,left,right),x:int) =
      if (x = root) then true
      else (if (x <= root) then lookup(left,x)
            else lookup(right,x));
lookup(Tree,6);
lookup(Tree,1);
lookup(btempty,6);

(* 22. Inorder traversal*)
fun inorder(btempty) = []
  | inorder(bt(root,left,right)) =
      inorder(left) @ (root :: inorder(right));
inorder(Tree);
inorder(Expression);
inorder(Small);

(* 23. Preorder traversal*)
fun preorder(btempty) = []
  | preorder(bt(root,left,right)) =
      root :: (preorder(left) @ preorder(right));
preorder(Tree);
preorder(Expression);
preorder(Small);

(* 24. Postorder traversal*)
fun postorder(btempty) = []
  | postorder(bt(root,left,right)) =
      (postorder(left) @ postorder(right)) @ (root :: []);
postorder(Tree);
postorder(Expression);
postorder(Small);

(* 25. Left subtree*)
fun left_subtree btempty = btempty
  | left_subtree(bt(_,left,_)) = left;
left_subtree(Tree2);
left_subtree(Tree3);
left_subtree(Tree1);

(* 26. Right subtree*)
fun right_subtree btempty = btempty
  | right_subtree(bt(_,_,right)) = right;
right_subtree(Tree3);
right_subtree(Tree2);
right_subtree(Small);

(* 27. Label of a tree with exception*)
exception label_has_nil_argument;
fun label btempty = raise label_has_nil_argument
  | label(bt(value,_,_)) = value;
label(Tree);
label(Tree4);
label(btempty) handle label_has_nil_argument => ~1;

(* 28. Comparison function f(x,y) = x^2 + y + 1.5*)
fun f(x,y) = x*x+y+1.5;
f(1.0,2.0);
f(0.0,0.0);
f(2.0,~1.0);