; Chapter 1 Notes and Exercises

486
(+ 137 349)
(- 1000 334)
(* 5 99)
(/ 10 5)
(+ 2.7 10)
(+ 21 35 12 7)
(* 25 4 12)
(+ (* 3 5) (- 10 6))

(+ (* 3 (+ (* 2 4) (+ 3 5))) (+ (- 10 7) 6))

(+ (* 3
      (+ (* 2 4)
         (+ 3 5)))
   (+ (- 10 7)
      6))

(define size 2)
(* 5 size)

(define pi 3.14159)
(define radius 10)
(* pi (* radius radius))
(define circumference (* 2 pi radius))

(define (square x)
  (* x x))

(square 21)
(square (+ 2 5))
(square (square 3))

; x^2 + y^2
(define (sum-of-squares x y)
  (+ (square x) (square y)))

(sum-of-squares 3 4)

(define (f a)
  (sum-of-squares (+ a 1) (* a 2)))

(f 5)

; conditionals
(define (abs x)
  (cond ((> x 0) x)
        ((= x 0) 0)
        ((< x 0) (- x))))

; (cond (<p1> <e1>)
;       (<p2> <e2>)
;       (<pn> <en>))

; same meaning, different definition
(define (abs2 x)
  (cond ((< x 0) (- x))
        (else x)))

; third way of doing absolute value, demonstrating cond
(define (abs3 x)
  (if (< x 0)
    (- x)
    x))
; (if <predicate> <consequent> <alternative>)
; consequent and alternative must be single expressions
; cond expressions can be multiple expressions

; condition that x be in the range 5 < x < 10
(and (> x 5) (< x 10))

; test that one number is greater than another
(define (>= x y) (or (> x y) (= x y)))
; or
(define (>= x y) (not (< x y)))

; Newton's Method for roots
(define (sqrt-iter guess x)
  (if (good-enough? guess x)
    guess
    (sqrt-iter (improve guess x) x)))

(define (improve guess x)
  (average guess (/ x guess)))

(define (average x y)
  (/ (+ x y) 2))

(define (good-enough? guess x)
  (< (abs (- (square guess) x )) 0.001))

(define (sqrt x)
  (sqrt-iter 1.0 x))

(sqrt 9)
(sqrt (+ 100 37))
(sqrt (+ (sqrt 2) (sqrt 3)))
(square (sqrt 1000))

; Consolidating the notes and procedures of the
; sqrt family of functions and procedures
(define (sqrt-iter guess x)
  (if (good-enough? guess x)
    guess
    (sqrt-iter (improve guess x)
               x)))

(define (improve guess x)
  (average guess (/ x guess)))

(define (average x y)
  (/ (+ x y) 2))

(define (good-enough? guess x)
  (< (abs (- (square guess) x)) 0.001))

(define (square x)
  (* x x))

(define (sqrt x)
  (sqrt-iter 1.0 x))

(sqrt 9)
(sqrt (+ 100 37))
(sqrt (+ (sqrt 2) (sqrt 3)))
(square (sqrt 1000))

(sqrt 0)
(sqrt 1e-10)
(sqrt 1e100)

(square 5)
(improve 1.0 9)
(good-enough? 1.0 9)
(sqrt 0)

(define (absolute-diff g1 g2)
  (abs (- g1 g2)))

(define (relative-diff final initial)
  (/ (absolute-diff final initial) initial))

(define (good-enough2? guess x)
  (< (relative-diff guess x) 0.001))

(good-enough2? 1.0 4)
(good-enough2? 2.0 4)
(good-enough2? 4.0 4)

(define (sqrt-iter2 guess x)
  (if (good-enough2? guess x)
    guess
    (sqrt-iter2 (improve guess x)
                x)))

(define (sqrt2 x)
  (sqrt-iter2 1.0 x))

(sqrt2 0)
(sqrt2 4)

; it may be better to define sqrt with it's related functions
; nested within it via lexical scoping to improve clarity, reduce
; potential namespace clashing, and group related functionality
(define (sqrt x)
  (define (good-enough? guess)
    (< (abs (- (square guess) x)) 0.001))
  (define (improve guess)
    (average guess (/ x guess)))
  (define (sqrt-iter guess)
    (if (good-enough? guess)
      guess
      (sqrt-iter (improve guess))))
  (sqrt-iter 1.0))

; Exercise 1.1
; My predictions are written as comments after the expression

10
; 10

(+ 5 3 4)
; 12

(- 9 1)
; 8

(/ 6 2)
; 3

(+ (* 2 4) (- 4 6))
; 6

(define a 3)
(define b (+ a 1))
(+ a b (* a b))
; 19

(= a b)
; false

(if (and (> b a) (< b (* a b)))
  b
  a)
; 4

(cond ((= a 4) 6)
      ((= b 4) (+ 6 7 a))
      (else 25))
; 16

(+ 2 (if (> b a) b a))
; 6

(* (cond ((> a b) a)
         ((< a b) b)
         (else -1))
   (+ A 1))
; 16

; Exercise 1.2
(/ (+ 5 4 
   (- 2 
      (- 3 
         (+ 6 
            (/ 4 5)))))
   (* 3 
      (- 6 2) (- 2 7)))

; Exercise 1.3
; define a procedure that takes 3 numbers as arguments
; and returns the sum of the squares of the two larger numbers
(define (square x)
  (* x x ))

(define (sum-of-squares x y)
  (+ (square x) (square y)))

(define (sum-squares-big2 a b c)
  (cond ((and (>= a b) (>= b c)) 
         (sum-of-squares a b))
        ((and (>= c b) (>= b a)) 
         (sum-of-squares c b))
        ((and (>= a b) (>= c b))
         (sum-of-squares a c))))
(sum-squares-big2 1 2 3)
(sum-squares-big2 3 2 1)

; Exercise 1.4
(define (a-plus-abs-b a b)
  ((if (> b 0) + -) a b))
(a-plus-abs-b 5 10)
(a-plus-abs-b 5 -10)
; The expression (if (> b 0) + -) evaluates to "+" or "-",
; and this expression becomes the operator, resulting in either
; (+ a b) or (- a b). So, the "+" and "-" act as operands in the if expression,
; and operators afterwards.

; Exercise 1.5
(define (p) (p))
(define (test x y)
  (if (= x 0) 0 y))
(test 0 (p))
; Applicative-Order Evaluation
; 1: (test 0 (p))
; 2: (if (= 0 0) 0 p)
; 3: infinite recursion or error trying to evaluate p?

; Normal-Order Evaluation
; 1: (test 0 (p))
; 2: (if (= 0 0) 0 p)
; 4: 0

; Exercise 1.6
; why is `if` a special form?
(define (new-if predicate then-clause else-clause)
  (cond (predicate then-clause)
        (else else-clause)))

(new-if (= 2 3) 0 5)
(new-if (= 1 1) 0 5)

; (define (sqrt-iter guess x)
;   (new-if (good-enough? guess x)
;           guess
;           (sqrt-iter (improve guess x) x)))
; (sqrt-iter 1.0 10)

; the issue would be an error, trying to infinitly recurse down the
; else branch in the applicative-order resolution

; Exercise 1.7
(define (improve guess x)
  (average guess (/ x guess)))

(define (average x y)
  (/ (+ x y) 2))

(define (good-enough? guess x)
  (< (abs (- (square guess) x )) 0.001))

(define (sqrt-iter guess x)
  (if (good-enough? guess x)
    guess
    (sqrt-iter (improve guess x) x)))

(define (sqrt x)
  (sqrt-iter 1.0 x))

(sqrt 9)
(sqrt (+ 100 37))

(sqrt 0)
(sqrt 1e-20)

; The problem with the current good-enough? test is that small numbers
; end up being less than the tolerance, so our good-enough? is too big,
; and with large numbers we have the opposite problem: good-enough? is too
; coarse. For example:
(sqrt 0.0001)
(sqrt 1000000000)
(sqrt 0)
(sqrt 1e-20)
(sqrt 1e14)
(sqrt 1e21)

(define (better-enough? g1 g2)
  (or (zero? g2)
      (< (/ (abs (- g2 g1)) g1)
         0.001)))

(define (sqrt-iter guess x)
  (if (better-enough? guess x)
      guess
      (sqrt-iter (improve guess x) x)))

(sqrt 0)
(sqrt 1e-20)
(sqrt 1e14)
(sqrt 1e21)

; 1.8 Newton's method for cube roots
(define (cube x) (* x x x))
(define (cbrt-iter guess x)
  (if (good-enough? guess x)
    guess
    (cbrt-iter (improve guess x) x)))
(define (improve guess x)
  (/ (+ (/ x (square guess)) 
        (* 2 guess)) 
     3))
(define (good-enough? guess x)
  (< (abs (- (cube guess) x)) 0.001))
(define (cbrt x)
  (cbrt-iter 1.0 x))

(cbrt 8)

; 1.2.1 Linear Recursion and Iteration

; n! = n * (n - 1) * (n - 2) ... 3 * 2 * 1
; n! = n * [(n - 1) * (n - 2) ... 3 * 2 * 1] = n * (n - 1)!

; factorial with linear recursion
(define (factorial n)
  (if (= n 1)
    1
    (* n (factorial (- n 1)))))

; factorial with iteration
; The important observation is that we can pass the state
; of one iteration into the next, without needing to maintain
; the state of the entire procedure (as with linear recursion)
; In this case, the state we need to maintain is:
; product <- counter * product
; counter <- counter + 1
(define (factorial n)
  (fact-iter 1 1 n))
(define (fact-iter product counter max-count)
  (if (> counter max-count)
    product
    (fact-iter (* counter product)
               (+ counter 1)
               max-count)))
; this could also be defined as
(define (factorial n)
  (define (iter product counter)
    (if (> counter n)
      product
      (iter (* counter product)
            (+ counter 1))))
  (iter 1 1))

; Exercise 1.10
; Ackermann's function
(define (A x y)
  (cond ((= y 0) 0)
        ((= x 0) (* 2 y))
        ((= y 1) 2)
        (else (A (- x 1) (A x (- y 1))))))

(A 1 10)
; (A (- 1 1) (A 1 (- 10 1)))
; (A 0 (A 1 9))
; (A 0 (A (- 1 1) (A 1 (- 9 1))))
; (A 0 (A 0 (A 1 8)))
; (A 0 (A 0 (A (- 1 1) (A 1 (- 8 1)))))
; (A 0 (A 0 (A 0 (A 1 7))))
; (A 0 (A 0 (A 0 (A (- 1 1) (A 1 (- 7 1))))))
; (A 0 (A 0 (A 0 (A 0 (A 1 6)))))
; (A 0 (A 0 (A 0 (A 0 (A (- 1 1) (A 1 (- 6 1))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 1 5))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A (-1 1) (A 1 (- 5 1))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 1 4)))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A (- 1 1) (A 1 (- 4 1)))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 1 3))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A (- 1 1) (A 1 (- 3 1))))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 1 2)))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A (- 1 1) (A 1 (- 2 1)))))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 1 1))))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 2)))))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (* 2 2))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 4))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (* 2 4))))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 8))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 (* 2 8))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (A 0 16)))))
; (A 0 (A 0 (A 0 (A 0 (A 0 (* 2 16)))))
; (A 0 (A 0 (A 0 (A 0 (A 0 32)))))
; (A 0 (A 0 (A 0 (A 0 (* 2 32)))))
; (A 0 (A 0 (A 0 (A 0 64)))
; (A 0 (A 0 (A 0 (* 2 64)))
; (A 0 (A 0 (A 0 128)))
; (A 0 (A 0 (* 2 128)))
; (A 0 (A 0 256))
; (A 0 (* 2 256))
; (A 0 512)
; (* 2 512)
; 1024

(A 2 4)
; (A (- 2 1) (A 2 (- 4 1)))
; (A 1 (A 2 3))
; (A 1 (A (- 2 1) (A 2 (- 3 1))))
; (A 1 (A 1 (A 2 2)))
; (A 1 (A 1 (A (- 2 1) (A 2 (- 2 1)))))
; (A 1 (A 1 (A 1 (A 2 1))))
; (A 1 (A 1 (A 1 2)))
; (A 1 (A 1 (A (- 1 1) (A 1 (- 2 1)))))
; (A 1 (A 1 (A 0 (A 1 1))))
; (A 1 (A 1 (A 0 2)))
; (A 1 (A 1 (* 2 2)))
; (A 1 (A 1 4))
; (A 1 (A (- 1 1) (A 1 (- 4 1))))
; (A 1 (A 0 (A 1 3)))
; (A 1 (A 0 (A (- 1 1) (A 1 (- 3 1)))))
; (A 1 (A 0 (A 0 (A 1 2))))
; (A 1 (A 0 (A 0 (A (- 1 1) (A 1 (- 2 1))))))
; (A 1 (A 0 (A 0 (A 0 (A 1 1)))))
; (A 1 (A 0 (A 0 (A 0 2))))
; (A 1 (A 0 (A 0 (* 2 2)))))
; (A 1 (A 0 (A 0 4 )))
; (A 1 (A 0 (* 2 4)))
; (A 1 (A 0 8))
; (A 1 (* 2 8))
; (A 1 16)

(A 3 3)

; Consider the below, where A is Ackermann's function
(define (f n) (A 0 n))
(define (g n) (A 1 n))
(define (h n) (A 2 n))
(define (k n) (* 5 n n))

; f(n) => 2n
; g(n) => 2^n since (A 1 n) => (A 0 (A 1 (- n 1))) => (f (g (- n 1)))
; h(n) => n^2 since (A 2 n) => (A 1 (A 2 (- n 1))) => (g (h (- n 1)))
; k(n) => 5n^2

; 1.2.2 Tree Recursion
; Fib(n) => {
;   0 if n = 0,
;   1 if n = 1,
;   Fib(n - 1) + Fib(n - 2) otherwise
; }

; Fibonacci recursively
(define (fib n)
  (cond ((= n 0) 0)
        ((= n 1) 1)
        (else (+ (fib (- n 1))
                 (fib (- n 2))))))

; Fibonacci iteratively
; Fib(1) = 1
; Fib(0) = 0
; a <- a + b
; b <- a

(define (fib n)
  (fib-iter 1 0 n))
(define (fib-iter a b count)
  (if (= count 0 )
    b
    (fib-iter (+ a b) a (- count 1))))

; Counting Change

(define (count-change amount) (cc amount 5))
(define (cc amount kinds-of-coins)
  (cond ((= amount 0 ) 1)
        ((or (< amount 0) (= kinds-of-coins 0)) 0)
        (else (+ (cc amount
                     (- kinds-of-coins 1))
                 (cc (- amount
                        (first-denomination
                          kinds-of-coins))
                     kinds-of-coins)))))
(define (first-denomination kinds-of-coins)
  (cond ((= kinds-of-coins 1) 1)
        ((= kinds-of-coins 2) 5)
        ((= kinds-of-coins 3) 10)
        ((= kinds-of-coins 4) 25)
        ((= kinds-of-coins 5) 50)))
(count-change 292)

; Exercise 1.11
; f(n) = {
;   n if n < 3,
;   f(n - 1) + 2f(n - 2) + 3f(n - 3) if n >= 3
; }

; f(n) recursively
(define (f n)
  (if (< n 3)
    n
    (+ (f (- n 1)) 
       (* 2 (f (- n 2))) 
       (* 3 (f (- n 3))))))
(f 5)

; f(n) iteratively
(define (f n)
  (define (iter a b c counter)
    (if (= counter 0)
      a
      (iter b c (+ c (* 2 b) (* 3 a)) (- counter 1))))
  (iter 0 1 2 n))
(f 5)

; Exercise 1.12
; Pascal's Triangle
;     1
;    1 1
;   1 2 1
;  1 3 3 1
; 1 4 6 4 1

(define (pascal i j)
  (if (or (= j 0) (= j i))
    1
    (+ (pascal (- i 1) (- j 1))
       (pascal (- i 1) j))))

(pascal 3 0)
(pascal 3 1)
(pascal 3 2)
(pascal 3 3)

; another implementation, from https://sicp-solutions.net/post/sicp-solution-exercise-1-12/
(define (pascal row col)
  (cond ((= row 1) 1)
        ((or (= col 1) (= col row)) 1)
        (else (+ (pascal (- row 1) (- col 1))
                 (pascal (- row 1) col)))))
(pascal 5 3)

; from ; another implementation, from https://sicp-solutions.net/post/sicp-solution-exercise-1-12/
(define (display-pascal-row n)
  (define (column-iter i)
    (display (pascal n i)) (display "  ")
    (if (= i n)
      (newline)
      (column-iter (+ i 1))))
    (column-iter 1))
(define (display-pascal n)
  (define (display-pascal-iter i)
    (display-pascal-row i)
    (if (= i n)
      (newline)
      (display-pascal-iter (+ i 1))))
  (display-pascal-iter 1))
(display-pascal 14)

; Exercise 1.13
; See https://sicp-solutions.net/post/sicp-solution-exercise-1-13/

; Exercise 1.14
(count-change 11)
; order of growth of space is proportional to the depth of the tree
; Order of growth of space = Theta(n)
; Order of growth of number of steps is related to number of types
; of coins, so 1 coin = Theta(n), 2 coins is = Theta(n^2), 3 coins = Theta(n^3)

; Exercise 1.15
(define (cube x) (* x x x))
(define (p x) (- (* 3 x) (* 4 (cube x))))
(define (sine angle)
  (if (not (> (abs angle) 0.1))
    angle
    (p (sine (/ angle 3.0)))))
(sine 12.15)

; editing the program to run with display, so we can see details
(define (cube x) (* x x x))
(define (p x) (- (* 3 x) (* 4 (cube x))))
(define (sine angle step)
  (display step) (display ": ") (display angle) (newline)
  (if (not (> (abs angle) 0.1))
    angle
    (p (sine (/ angle 3.0) (+ step 1)))))
(display (sine 12.15 1))

; (/ 12.15 3.0)
; (/ (/ 12.15 3.0) 3.0)
; (/ (/ (/ 12.15 3.0) 3.0) 3.0)
; (/ (/ (/ (/ 12.15 3.0) 3.0) 3.0) 3.0)
; (/ (/ (/ (/ (/ 12.15 3.0) 3.0) 3.0) 3.0) 3.0)

; (a) p is applied 5 times
; (b) the order of growth of f(a) => (log a)

; (a / 3^n) < 0.1; since a is divided by 3 every iteration
; (a / 0.1) < 3^n
; log(a/0.1) < log(3^n)
; log(a) - log(0.1) < n.log(3)
; (log(a) - log(0.1) / log(3)) < n
; therefore, Theta(log(a))

; Chapter 1.2.4 Exponentiation
; b^n = b * b^(n-1)
; b^0 = 1

(define (expt b n)
  (if (= n 0)
    1
    (* b (expt b (- n 1)))))
; exponentiation via linear recursion
; O(n) steps, O(n) space

(define (expt b n)
  (expt-iter b n 1))
(define (expt-iter b counter product)
  (if (= counter 0)
    product
    (expt-iter b
               (- counter 1)
               (* b product))))
; exponentiation via iteration
; O(n) steps, O(1) space

; an alternative method with successive squaring
; b^8 = b * (b * (b * (b * (b * b * (b * b)))))

; b^2 = b * b
; b^4 = b^2 * b^2
; b^8 = b^4 * b^4

; this method of successive squaring works well for powers of 2
; we can take this and speed up our original definition

(define (fast-expt b n)
  (cond ((= n 0) 1)
        ((even? n) (square (fast-expt b (/ n 2))))
        (else (* b (fast-expt b (- n 1))))))

(define (even? n)
  (= (remainder n 2) 0))

; Exercise 1.16
(define (fast-expt-iter a b n)
  (cond ((= n 0)
         a)
        ((even? n)
         (fast-expt-iter a (* b b) (/ n 2)))
        (else 
          (fast-expt-iter (* a b) b (- n 1)))))
(fast-expt-iter 1 9 7)

; Exercise 1.17
(define (* a b)
  (if (= b 0)
    0
    (+ a (* a (- b 1)))))

(* 1 1)
; (+ 1 (* 1 (- 1 1)))
; (+ 1 (* 1 0))
; (+ 1 0)

(* 3 2)
; (+ 3 (* 3 2))
; (+ 3 (+ 3 (* 3 1)))
; (+ 3 (+ 3 (+ 3 (* 3 0))))
; (+ 3 (+ 3 (+ 3 0)))

(define (even? n)
  (= (remainder n 2) 0))

(define (double x) 
  (* x 2))

(define (halve x) 
  (/ x 2)) ; x must be even

(define (fast-* a b)
  (cond ((or (= a 0) (= b 0)) 0)
        ((even? b) (fast-* (double a) (halve b)))
        (else (+ a (fast-* a (- b 1))))))

(* 1 0)
(fast-* 1 0)
(* 1 1)
(fast-* 1 1)
(* 3 2)
(fast-* 3 2)
(* 10000 10000)
(fast-* 10000 10000)

; Exercise 1.18
(define (fast-*-iter a b c)
  (cond ((= b 0) c)
        ((even? b) (fast-*-iter (double a) (halve b) c))
        (else (fast-*-iter a (- b 1) (+ c a)))))
(* 17 19)
(fast-*-iter 17 19 0)

; Exercise 1.19
; Skipping for now

; Euclid's Algorithm
(define (gcd a b) 
  (if (= b 0)
    a
    (gcd b (remainder a b))))

; Exercise 1.20
; Normal Order
; (gcd 206 40)
;
; (if (= 40 0) 
;   206 
;   (gcd 40 (remainder 206 40)))
;
; (gcd 40 (remainder 206 40))
;
; (if (= (remainder 206 40) 0) ; 1 remainder evaluated
;   40
;   (gcd (remainder 206 40)
;        (remainder 40 (remainder 206 40))))
;
; (if (= 6 0)
;   40
;   (gcd (remainder 206 40)
;        (remainder 40 (remaidner 206 40))))
;
; (gcd (remainder 206 40)
;      (remainder 40 (remainder 206 40)))
;
; (if (= (remainder 40 (remainder 206 40)) 0) ; 2 remainders evaluated
;   (remainder 206 40)
;   (gcd (remainder 40 (remainder 206 40))
;        (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))))
;
; (if (= 4 0)
;   (remainder 206 40)
;   (gcd (remainder 40 (remainder 206 40))
;        (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))))
;
; (gcd (remainder 40 (remainder 206 40))
;      (remainder (remainder 206 40) (remainder 40 (remainder 206 40))))
;
; (if (= (remainder (remainder 206 40) (remainder 40 (remainder 206 40))) 0) ; 4 remainders evaluated
;   (remainder 40 (remainder 206 40))
;   (gcd (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))
;        (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40))))))
;
; (if (= 2 0) 
;   (remainder 40 (remainder 206 40))
;   (gcd (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))
;        (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40))))))
;
; (gcd (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))
;    (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40))))))
;
; (if (= (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))) 0) ; 7 remainders evaluated
;     (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))
;     (gcd (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))) (remainder a  (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))))))
;
; (if (= 0 0)
;     (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))
;     (gcd (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))) (remainder a  (remainder (remainder 40 (remainder 206 40)) (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))))))
;
; (remainder (remainder 206 40) (remainder 40 (remainder 206 40))) ; 4 remainders evaluated
;
; 1 + 2 + 4 + 7 + 4 = 18 remainders

; Applicative Order
; (gcd 206 40)
; (gcd 40 (remainder 206 40))
; (gcd 40 6)
; (gcd 6 (remainder 40 6))
; (gcd 6 4)
; (gcd 4 (remainder 6 4))
; (gcd 4 2)
; (gcd 2 (remmainder 4 2))
; (gcd 2 0)
; 2
; 4 remainders

; 1.2.6 Testing for Primality
; Searching for Divisors
(define (smallest-divisor n)
  (find-divisor n 2))
(define (find-divisor n test-divisor)
  (cond ((> (square test-divisor) n) n)
        ((divides? test-divisor n) test-divisor)
        (else (find-divisor n (+ test-divisor 1)))))
(define (divides? a b)
  (= (remainder b a) 0))

(define (prime? n)
  (= n (smallest-divisor n)))

(define (expmod abse exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (square (expmod base (/ exp 2) m))
                    m))
        (else
          (remainder (* base (expmod base (- exp 1) m))
                     m))))

(define (fermat-test n)
  (define (try-it a)
    (= (expmod a n n) a))
  (try-it (+ 1 (random (- n 1)))))

(define (fast-prime? n times)
  (cond ((= times 0) true)
        ((fermat-test n) (fast-prime? n (- times 1)))
        (else false)))

; Exercise 1.21
(smallest-divisor 199)
(smallest-divisor 1999)
(smallest-divisor 19999)

; Exercise 1.22
(define (timed-prime-test n)
  (newline)
  (display n)
  (start-prime-test n (runtime)))
(define (start-prime-test n start-time)
  (if (prime? n)
    (report-prime (- (runtime) start-time))))
(define (report-prime elapsed-time)
  (display " *** ")
  (display elapsed-time))

(define (search-for-primes start-range end-range)
  (if (even? start-range)
    (search-for-primes (+ 1 start-range) end-range)
    (cond ((> start-range end-range)
           (newline) (display "done"))
          (else (timed-prime-test start-range)
                (search-for-primes (+ 2 start-range) end-range)))))

(search-for-primes 1000 1050)
; 1009, 1013, 1019
(search-for-primes 10000 10100)
; 10007, 10009, 1037
(search-for-primes 100000 100100)
; 100003, 100019, 100043
(search-for-primes 1000000 1000100)
; 1000003, 1000033, 1000037
; timing should increase by sqrt(10) when testing with a number with one more digit
(search-for-primes 1000000000000 1000000000100)

; Exercise 1.23
; If a number is divisible by 2, there is no point in checking larger even numbers.
; Modified version of smallest-divisor
(define (next test-divisor)
  (cond ((= 2 test-divisor) 3)
        ((even? test-divisor) (+ 2 test-divisor))))
(define (find-divisor n test-divisor)
  (cond ((> (square test-divisor) n) n)
        ((divides? test-divisor n) test-divisor)
        (else (find-divisor n (next test-divisor)))))
(search-for-primes 1000000000000 1000000000100)

; Exercise 1.24
; modify timed-prime-test to use fast-prime? to test each of the 12 primes

(define (even? n)
  (= (remainder n 2) 0))

(define (timed-prime-test n)
  (newline)
  (display n)
  (start-prime-test n (runtime)))

(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (square (expmod base (/ exp 2) m))
                    m))
        (else
          (remainder (* base (expmod base (- exp 1) m))
                     m))))

(define (fast-prime? n times)
  (cond ((= times 0) true)
        ((fermat-test n) (fast-prime? n (- times 1)))
        (else false)))

(define (start-prime-test n start-time)
  (if (fast-prime? n 100)
    (report-prime (- (runtime) start-time))))

(define (report-prime elapsed-time)
  (display " *** ")
  (display elapsed-time))

(define (search-for-primes start-range end-range)
  (if (even? start-range)
    (search-for-primes (+ 1 start-range) end-range)
    (cond ((> start-range end-range)
           (newline) (display "done"))
          (else (timed-prime-test start-range)
                (search-for-primes (+ 2 start-range) end-range)))))

(define (search-for-primes start-range end-range)
  (if (even? start-range)
    (search-for-primes (+ 1 start-range) end-range)
    (cond ((> start-range end-range)
           (newline) (display "done"))
          (else (timed-prime-test start-range)
                (search-for-primes (+ 2 start-range) end-range)))))

(search-for-primes 1000 1050)
; 1009, 1013, 1019
(search-for-primes 10000 10100)
; 10007, 10009, 1037
(search-for-primes 100000 100100)
; 100003, 100019, 100043
(search-for-primes 1000000 1000100)
; 1000003, 1000033, 1000037
; timing should increase by sqrt(10) when testing with a number with one more digit
(search-for-primes 1000000000000 1000000000100)

; Exercise 1.25
(define (fast-expt b n)
  (cond ((= n 0) 1)
        ((even? n) (square (fast-expt b (/ n 2))))
        (else (* b (fast-expt b (- n 1))))))

(define (expmod base exp m)
  (remainder (fast-expt base exp) m))
; vs 
(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (square (expmod base (/ exp 2) m))
                    m))
        (else
          (remainder (* base (expmod base (- exp 1) m))
                     m))))

(display (fast-expt 941 1009))
; fast-expt will generate an enourmous intermediate result,
; which may be difficult or impossible to handle on the target machine
; and require special handling for the numerical data

; Exercise 1.26
(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (* (expmod base (/ exp 2) m)
                       (expmod base (/ exp 2) m))
                    m))
        (else
          (remainder (* base (expmod base (- exp 1) m))
                     m))))
; because of applicative order evaluation, each case of the multiplication is
; evaluated, then applied, while the single call to square is recursed into only once
; The square-using procedure is Theta(log n), while the multiplication-using
; procedure is Theta(log2^2) = Theta(n log 2) = Theta(n)

; Exercise 1.27
; fool the Fermat test with the Carmichael numbers
; 561, 1105, 1729, 2465, 2821, and 6601
(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (square (expmod base (/ exp 2) m))
                    m))
        (else
          (remainder (* base (expmod base (- exp 1) m))
                     m))))
  (try-it (+ 1 (random (- m 1)))))

(define (carmichael-number? n)
  (define (try-it n a)
    (cond ((= a 1) #t)
          ((not (= (expmod a n n) a)) #f)
          (else (try-it n (- a 1)))))
  (try-it n (- n 1)))

(display (carmichael-number? 561)) (newline)
(display (carmichael-number? 1105)) (newline)
(display (carmichael-number? 1729)) (newline)
(display (carmichael-number? 2465)) (newline)
(display (carmichael-number? 2821)) (newline)
(display (carmichael-number? 6601)) (newline)
(display (carmichael-number? 6603)) (newline)

; Exercise 1.28
; modify expmod to use the Miller-Rabin test
(define (miller-rabin-test n)
  (define (try-it a)
    (= (expmod-checked a (- n 1) n) 1))
  (try-it (+ 1 (random (- n 1)))))

(define (remainder-square-checked x m)
  (if (and (not (or (= x 1)
                    (= x (- m 1))))
           (= (remainder (* x x) m) 1))
    0
    (remainder (* x x) m)))

(define (expmod-checked base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder-square-checked (expmod-checked base (/ exp 2) m) m))
        (else
          (remainder (* base (expmod-checked base (- exp 1) m))
                     m))))

(define (miller-rabin-prime? n times)
  (cond ((= times 0) #t)
        ((miller-rabin-test n)
         (miller-rabin-prime? n (- times 1)))
        (else #f)))

(define (assert-result test-name actual expected)
  (display (if (eq? actual expected) "pass: " "fail: "))
  (display test-name)
  (newline))

(assert-result "   2 is prime" (miller-rabin-prime? 2 10) #t)
(assert-result "1009 is prime" (miller-rabin-prime? 1009 10) #t)
(assert-result "   4 is not prime" (miller-rabin-prime? 4 10) #f)
(assert-result "  99 is not prime" (miller-rabin-prime? 99 10) #f)
(assert-result " 561 is not prime" (miller-rabin-prime? 561 10) #f)
