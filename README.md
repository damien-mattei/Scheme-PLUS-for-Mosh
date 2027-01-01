<body>
  <p>
      <br>
  </p>
  <div align="center">
    <br>
  </div>
  <div align="center"><img moz-do-not-send="true" src="Scheme+io_fichiers/Scheme+.png" title="by Damien MATTEI"
        alt="Scheme+" width="290" height="65"></div>
    <h2 style="text-align: center;"><span style="color: #00cccc;"><i>Enhancing
          Scheme (and Lisp-like) language. </i></span></h2>
    <h2 style=" text-align: center;">Damien Mattei<br>
    </h2>
    <p style="text-align: center;"><i><br>
      </i></p>
    <p style="text-align: center;"><i>"Doubts are such tiny things. A mind with
        no room for doubts must have no room for thoughts either."</i> -<a href="https://www.ics.uci.edu/%7Epattis/"
        target="_blank">R. Patti</a></p>
    <p style="text-align: center;"><br>
    </p>
    <h1 style="text-align: center;"><b><span style="color: #000099;">Scheme+</span></b><b><span
          style="color: #999999;"> <font size="+2">version 24.0 for Mosh<br>
          </font></span></b></h1>
    <p><br>
    </p>
    <p><b>Documentation:</b> the API of Scheme+ for Mosh is almost identical to the one of Scheme+ for Racket ,
    see the <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html" target="_blank">documentation of Scheme+ for Racket</a>.
    The differences are listed below (mainly : &lt;- and := only assign , a variable is defined with &lt;+ , and the
    programs are converted by a parser before Mosh runs them).</p>
    <p><b>Other versions:</b> Scheme+ for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket" target="_blank">Racket</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Guile" target="_blank">Guile</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kawa" target="_blank">Kawa</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chicken" target="_blank">CHICKEN</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chez" target="_blank">Chez Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gambit" target="_blank">Gambit</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-MIT" target="_blank">MIT Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Loko" target="_blank">Loko Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gauche" target="_blank">Gauche</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-s7" target="_blank">s7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gerbil" target="_blank">Gerbil</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Cyclone" target="_blank">Cyclone</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Sagittarius" target="_blank">Sagittarius</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Larceny" target="_blank">Larceny</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chibi" target="_blank">Chibi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Skint" target="_blank">Skint</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kaappi" target="_blank">Kaappi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-IronScheme" target="_blank">IronScheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Ypsilon" target="_blank">Ypsilon</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-TR7" target="_blank">TR7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Scheme48" target="_blank">Scheme48</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Foment" target="_blank">Foment</a> and for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Picrin" target="_blank">Picrin</a>.</p>

<h2><u>Version 24.0:</u></h2>
<p>The first version of Scheme+ for <a href="https://github.com/higepon/mosh" target="_blank">Mosh</a> , the Scheme of R6RS and R7RS
of Taro Minowa (a virtual machine , no native code) , with the changes prepared for the version 24.0 of the other versions (their last
release is the 23) : the libraries of Scheme+ and the parsers are translated from
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Sagittarius" target="_blank">Scheme+ for Sagittarius</a> , with the same features : infix with operator precedence (Pratt parser) , chained
comparisons that evaluate a middle operand once ({0 &lt; f(x) &lt;= 3}) , superscripts , postfix , square brackets and slices , def
with return , overloading , declare-literal , the pragmas CARE-OF-QUOTES-ON / CARE-OF-QUOTES-OFF , the type annotation and the
translation of the loops for , while and do ... while of Scheme+ (LOOPS-OFF / LOOPS-ON) , the sweet-expressions (SRFI 110).</p>
<p>The macros of Scheme+ are written with syntax-case , in R6RS libraries. def , def-function and lambda+ bind return by a
parameter , and a return written in the template of another macro used in the body of def or lambda+ returns from it , as in Racket.
As in Racket , def makes its continuation only when return (or return-rec) is written in its body.</p>
<p>In a region ANNOTATION-ON , the variables of the do of R7RS have the type of their initial value , as those of let : no
<code>(type ...)</code> is needed in the body of the loop :</p>
<pre>
(define (sum-of-squares n)
  (type &#8469; n)
  (do ((k 0 {k + 1})
       (x 0.5 {x + 1.0})
       (sum 0.0 {sum + x * x}))
      ({k = n} sum)))
</pre>
<p>A variable keeps the type of its initial value ; when it changes , the programmer writes its type in the body of the loop , before
its use , for example <code>(type integer? p)</code> for a product that becomes greater than a fixnum. Mosh gives the right result even
without this type , but not all the versions of Scheme+ do.</p>

<h3 id="requirements">Requirements and build</h3>
<p><b>Mosh 0.2.9-rc1</b> (its last release , developed and tested on x86-64 under <b>Linux</b>) , and nothing else : the procedures of
SRFI 1 , SRFI 69 (hash tables) , SRFI 25 (arrays) and the forms of Racket and Chez that Scheme+ uses are given by its libraries
(Scheme+ mosh-compat) and (Scheme+ mosh-names) , and match by (Scheme+ match) (the portable match of Alex Shinn).</p>
<p><b>Mosh 0.2.9-rc1 is built from its sources with two changes</b>
(<a href="https://github.com/higepon/mosh/releases" target="_blank">mosh-0.2.9-rc1.tar.gz</a> ; it needs GMP and Oniguruma , the
packages libgmp-dev and libonig-dev of Ubuntu) :</p>
<pre>
tar xzf mosh-0.2.9-rc1.tar.gz
cd mosh-0.2.9-rc1
patch -p1 &lt; &lt;dir&gt;/tools/mosh-stack.patch
./configure --prefix=$HOME/mosh CFLAGS="-U_FORTIFY_SOURCE" CXXFLAGS="-U_FORTIFY_SOURCE"
make -j8
make install
</pre>
<ul>
<li><b><a href="tools/mosh-stack.patch">tools/mosh-stack.patch</a></b> : when the stack of Mosh becomes too small , Mosh copies it in
a greater one , but the calls that are not finished , and the continuations , keep the addresses of the old one. A continuation called
after that reads wrong arguments , and as the garbage collector can free the old stack a deep recursion can stop with an error that has
no reason (<code>car: pair required</code>) or give a wrong result , at some runs only : the conversion of a big program by the parsers
failed about one time in five. The patch saves positions in the stack instead of addresses ; with it , 72 conversions of 72 are right.
The author of Mosh accepted it (<a href="https://github.com/higepon/mosh/pull/271" target="_blank">pull request 271</a>) : it is in the
sources of Mosh on GitHub , but not yet in a release , so 0.2.9-rc1 still needs the patch.
make checks this one.</li>
<li><b>-U_FORTIFY_SOURCE</b> : with the default options of Ubuntu , Mosh stops on <code>(number-&gt;string -5)</code> (a buffer
declared one character too long in src/Arithmetic.cpp). make checks this one.</li>
</ul>
<p>Then , in the directory of Scheme+ for Mosh (&lt;dir&gt;) :</p>
<pre>
make MOSH=$HOME/mosh/bin/mosh
</pre>
<p>checks Mosh , writes its full path in .mosh (the scripts of the parsers , of the tests and of the examples use it , and the next
calls of make too) , and loads the 88 libraries of Scheme+ and of its parsers (about 10 s the first time). Mosh compiles a library
when it is loaded for the first time and keeps it , in compiled/.mosh for the parsers and in ~/.mosh for your programs ; a library that
is modified is compiled again by itself. <b>make clean</b> removes what make , the tests and the examples wrote here (not
~/.mosh).</p>

<h3>Converting and running a program</h3>
<p><b>The programs are converted by the parser curly-infix2prefix4mosh</b> , then run by Mosh. &lt;dir&gt; is the
directory of Scheme+ for Mosh :</p>
<pre>
&lt;dir&gt;/curly-infix2prefix4mosh program+.scm &gt; program.sps

&lt;dir&gt;/mosh+ program.sps argument ...
</pre>
<p>mosh+ runs <code>mosh --optimize-level=0 --loadpath=&lt;dir&gt; program.sps argument ...</code> : the optimizer of Mosh is not
used (see <a href="#rules">Rules of Mosh</a>). The other directories of libraries are given by <code>MOSH_LOADPATH</code>
(separated by :).</p>
<p>A program begins with <code>(import (rnrs) (Scheme+))</code>. The options of the parser : <b>--verbose</b> ,
<b>--help</b>. The comments are not copied into the converted file. The parser gives the same code as the parser of
Racket (curly-infix2prefix4racket.rkt) , checked on 46 programs of Scheme+ in curly infix , and on
their 21 programs with the type annotation , before the final pass of Mosh :</p>
<ul>
<li><b>the imports</b> : R6RS refuses two bindings for one name , the names given by the libraries of Scheme+ (define , if
, do , when , unless , break ...) are excluded from the other imports (<code>(except (rnrs) define do if ...)</code>) ,
except those of the same binding ; the names that the program defines and the imported names that it overloads are
excluded too ;</li>
<li><b>the bodies</b> : an expression before a definition , in a body of procedure , is made a definition
(<code>(define scheme+-dummy-1 (begin expr (if #f #f)))</code>) ;</li>
<li>the literal vectors are quoted ; there are no keywords #:k as in Racket (the
parser gives an error) ;</li>
<li>the names that the reader of Mosh does not read as they are (<code>+=</code> , <code>+&gt;</code> , <code>1+</code> ...) are
written with the <code>\x2b;</code> of R6RS : the program uses them as usual ;</li>
<li>the operations of the type annotation on flonums and fixnums (fl+ , fx* ...) become the generic ones of Mosh (see
<a href="#type-annotation">The type annotation</a>).</li>
</ul>
<p>Example :</p>

<pre>
(import (rnrs) (Scheme+))

(def (g n)
  (when {n &gt; 2} (return 'big))
  'small)

{v &lt;+ (vector 1 2 3)}
{v[0] &lt;- 9}
(display (list {3 * 2 + 1} (g 5) v {v[1 :]} {2 ** 10}))
</pre>
<p>displays <code>(7 big #(9 2 3) #(2 3) 1024)</code>.</p>

<h3 id="type-annotation">The type annotation</h3>
<p>In a region ANNOTATION-ON , with the forms <code>(type flonum? x)</code> , <code>(type fixnum? i)</code> ... , the
annotation of Scheme+ (the same as in Racket) specializes the operations : {x * y} of two flonums , {i + 1} of a
fixnum , v[i] of a vector ... In Mosh <b>the arithmetic operations are the original generic ones</b> , under the names
orig-+ orig-* orig-&lt; ... of (Scheme+) : its virtual machine computes them without a call (fl+ and fx+ of R6RS are calls , about 3
times slower) , and a program that overloads + does not change them. As in Guile , Gauche , s7 and Sagittarius , <b>they do not check
the types</b> : an exact 3 given for a flonum gives the result of the generic operation , not an error. In a program without
ANNOTATION-ON the fl+ , fx+ ... that it writes are not changed. The square brackets of a vector whose type is known are direct
accesses (vector-ref).</p>
<p>For example :</p>
<pre>
(define (horner x)
  (type flonum? x)
  {1.0 + x * {2.0 + x * 3.0}})
</pre>
<p>is converted into :</p>
<pre>
(define (horner x)
  (orig-+ 1.0 (orig-* x (orig-+ 2.0 (orig-* x 3.0)))))
</pre>
<p>In a region ANNOTATION-ON the parser translates also the loops for , while and do ... while of Scheme+ , whose
variables are modified by an assignment at each turn , into loops with arguments , as the do of R7RS (SRFI-105/loops) :
see <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html#%28part._loops-annotation%29" target="_blank">the manual</a>.
The test <code>tests/test-loops+.scm</code> (29 checks).</p>
<p>The benchmarks of Scheme+ are in <a href="examples/benchmarks">examples/benchmarks</a> (<b>run-benchmarks.sh</b>). All the versions give the same results. Without the annotation , the square brackets , that find the type of the container at each access , make the product of matrices about 7 times slower ; with it this program runs at about the speed of the same program written in Scheme. In Mosh a <code>let</code> in a loop is slow : the useless ones , that the translation of the loops writes , are removed at the end of the conversion , in this version only.</p>
<p>Twelve other programs , most of them from the R7RS benchmarks of Larceny , are in
<a href="examples/benchmarks/r7rs/README.md">examples/benchmarks/r7rs</a> (<b>run-r7rs.sh</b>) , in Scheme and in Scheme+ with
the annotation.</p>

<h3 id="sweet-expressions">Sweet-expressions (SRFI 110)</h3>
<p>A program can be written with the indentation instead of the parenthesis , as with
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket/tree/main/SRFI-110" target="_blank">SRFI 110 for Racket</a> (its reader is
translated for Mosh : SRFI-110/kernel.sls) , with the curly infix and all of Scheme+ , the type annotation included.
It is converted by the parser sweet-infix2prefix4mosh , with the same options (--verbose , --help) :</p>
<pre>
&lt;dir&gt;/sweet-infix2prefix4mosh program-sweet+.scm &gt; program.sps
</pre>
<p>Example :</p>

<pre>
import (rnrs) (Scheme+)

define (fib n)
  if {n &lt; 2}
    n
    {fib{n - 1} + fib{n - 2}}

display fib(25)
</pre>
<p>is <code>(import (rnrs) (Scheme+)) (define (fib n) (if (&lt; n 2) n (+ (fib (- n 1)) (fib (- n 2))))) (display (fib 25))</code>.
An empty line ends an expression. As specified by SRFI 110 , a directive written alone at the beginning of a line
changes the reading from the next datum : <code>#!curly-infix</code> reads the rest of the file with the rules of SRFI
105 , <code>#!sweet</code> goes back to the sweet-expressions , <code>#!no-sweet</code> reads with the read of Mosh. The
parser gives the same code as the one of SRFI 110 for Racket , checked on 9 programs (and the 7 annotated ones , with
the annotation). The Makefile of examples/ converts the files named *-sweet+.scm with this parser , the other ones with
curly-infix2prefix4mosh.</p>

<h3>Differences with Scheme+ for Racket</h3>
<ul>
<li><b>&lt;- and := only assign</b> (set!) , they never define a variable : a variable is defined with <b>&lt;+</b> (or
define , declare). In Racket := and &lt;- define a name not yet bound. The parser writes a warning on stderr for an
assignment to a name defined nowhere in the program.</li>
<li>The procedures known by the infix parser (a procedure is not an operand) are those of Mosh and of (Scheme+).</li>
<li>The overloaded operator gets its original from the current binding of its name , from (rnrs) for a name of R6RS , or
from a library given by its name : <code>(overload-operator * (rnrs) multiply-matrix-matrix (matrix? matrix?))</code>.</li>
<li><b>error is the one of R6RS</b> : its first argument names the procedure ,
<code>(error 'dim-matrix "not a matrix" M)</code>.</li>
<li>R6RS has no keywords (#:nbiter , #!key) : the examples name the arguments by quoted symbols
(<code>(make-BackPropagationNetwork 'nbiter 5000 ...)</code>).</li>
<li>The records are those of R6RS (define-record-type with fields).</li>
<li>The arrays of SRFI 25 (make-array , shape , array-ref ...) , that the square brackets read , are given by
(Scheme+).</li>
<li>No source locations (the converted file is a new file).</li>
</ul>

<h3 id="rules">Rules of Mosh</h3>
<ul>
<li><b>The optimizer is not used</b> : Mosh 0.2.9-rc1 computes an internal definition whose variable is not used after the next
ones , and the assignments of a program could be made in a wrong order. mosh+ runs Mosh with <code>--optimize-level=0</code> , the
programs are only a little slower (0 to 15 %). Run your programs with mosh+ , not with mosh.</li>
<li><b>Two Mosh started at the same time can stop</b> (<code>symbol-&gt;string : symbol required , but got #&lt;eof-object&gt;</code>) :
each one reads and writes the file ~/.mosh/prefix.txt when it starts. The parsers do not have this problem ;
<code>&lt;dir&gt;/tools/private-cache.sh ~ &lt;dir&gt;/mosh+ program.sps</code> runs a program with its own copy of this file.</li>
<li><b>The integer divisions of flonums are wrong in Mosh 0.2.9-rc1</b> : <code>(quotient 7. 2)</code> is 3 and not 3.0 ,
<code>(modulo 7. -2.)</code> is not a small number. <code>div</code> and <code>mod</code> are right , and all of them on exact
integers.</li>
<li><b>Some numbers are read with an error on the last digit</b> : 1e-5 is read 0.000009999999999999999 , 1e300 is read
9.999999999999999e299. It is the read of Mosh , a program without Scheme+ has the same values.</li>
<li><b>current-jiffy counts in seconds</b> : for a time use <code>get-timeofday</code> of the library (mosh).</li>
<li><b>The files of libraries</b> : the character + of a name of library is written %2b in the name of its file
(<code>Scheme%2b/nfx.sls</code> is the library (Scheme+ nfx)).</li>
<li><b>A library that overloads an operator excludes it from its imports</b> : the overload then defines a new binding ,
that the library can export and the programs import (instead of the one of R6RS) :
<pre>
(library (matrix-by-vectors)
  (export * · ...)
  (import (except (rnrs) *)
          (except (Scheme+) ·))
  ...
  (overload-operator * (rnrs) multiply-matrix-matrix (matrix-vect? matrix-vect?))
  (overload-operator * multiply-matrix-vector (matrix-vect? vector?))
  ...)
</pre>
The next overloads of a name add to its overloaded procedure , without assigning the name (an exported variable can not
be assigned in R6RS).</li>
<li><b>In a program , the overload of an imported name (as + , * or length) defines a new binding of the program</b> ,
as in Racket and Guile : the final pass of the parser excludes the name from the imports.</li>
<li>Differences with Racket found by the tests : the generic division of a flonum by the exact 0 (<code>(/ 1.5 0)</code>) is an
infinity or a NaN , not an error ; <code>(min 1.5 -3)</code> is -3 and not -3.0 ; fx+ applied to more than two arguments is an error
(R6RS) ; the types declared are not checked (see <a href="#type-annotation">The type annotation</a>).</li>
</ul>

<h3>Tests</h3>
<p><b>make test</b> (or tests/run-tests.sh) converts and runs the tests of Scheme+ , translated for Mosh , the test written in
sweet-expressions tests/sweet-expressions-sweet+.scm (converted by sweet-infix2prefix4mosh) , then the test suite of the
sweet-expression reader of the <a href="https://sourceforge.net/p/readable/code" target="_blank">Readable project</a>
(tests/run-sweet-testsuite.sps , 452 tests : in the strict SRFI 105 mode 450 pass , the 2 others have an expected result that the read
of Mosh reads differently ; 4 more tests are not run , their expected results are not readable by the read of Mosh ; in the mode of
Scheme+ 443 pass , 7 more are the curly brackets read as infix with precedence , as in the other versions). The checks of rackunit are
counted by the library (tests rackunit) of tests/rackunit.sls , each failed check is displayed with its expected and actual values.
833 checks : 802 pass ; the 31 others are the known differences of Mosh , listed with their reasons in
<a href="tests/mosh-differences.scm">tests/mosh-differences.scm</a> and counted apart (most of them (min 1.5 -3) , that is -3 , then the divisions by the exact 0 , 3 types not checked and fx+ with four arguments) : a check that fails with another
value is a failure.</p>

<h3>Examples</h3>
<p>In <a href="examples">examples/</a> , converted by <b>make</b> (the <a href="examples/Makefile">Makefile</a>) , or by
<b>make examples</b> in the directory of Scheme+ for Mosh : the converted files are in output_files_directory/.</p>
<ul>
<li><a href="examples/SssDyna%2B.scm">SssDyna+.scm</a> : the subset sum problem by dynamic programming (an array of
SRFI 25) , <b>make sssdyna</b>.</li>
<li><a href="examples/example-sweet%2B.scm">example-sweet+.scm</a> : a small program written with the sweet-expressions
(SRFI 110) and the type annotation (the sieve of Eratosthenes , Fibonacci , a product of matrices , Newton ...) ,
<b>make sweet</b>.</li>
<li><a href="examples/backpropagation_Nhidden_layers_matrix_v3_by_vectors4mosh%2B.scm">backpropagation_Nhidden_layers_matrix_v3_by_vectors4mosh+.scm</a>
: the neural network with N hidden layers and its back propagation , translated from Scheme+ for Racket (by the way of
Guile and Chez) , with the library <a href="examples/matrix-by-vectors%2B.scm">(matrix-by-vectors)</a> (* and ·
overloaded for the matrices , the square brackets of the matrices overloaded in the library and used by the program) and
the type annotation : the network is a record built by a procedure with named arguments
(<code>(make-BackPropagationNetwork 'nc #(1 2 1) 'nbiter 5000 ...)</code>) , its methods are procedures , with a fixed
seed (the generator of Park and Miller is written in the program) : the results are the same at
each run. <b>make retro</b> (about 12 minutes).</li>
<li><a href="examples/benchmarks">benchmarks/</a> : the benchmarks of Scheme+ , <b>./run-benchmarks.sh</b> , and the twelve
programs of r7rs/ , <b>r7rs/run-r7rs.sh</b> (see
<a href="#type-annotation">The type annotation</a>).</li>
</ul>
  </body>
