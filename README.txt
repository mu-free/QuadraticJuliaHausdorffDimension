The first main task in estimating the Hausdorff dimension of the Julia set of z^2+c is constructing all the cycles up through a given length.
(Currently equipped to go up through 7 cycles.)

The function getCycle.m calls on newtonMethod.m, which calls on derivativeMatrix.m and mappingOutput.m to implement the Newton's method iteration.
By default these are just set up to apply to complex quadratic mappings f(z)=z^2+c, but that could be generalized in the future.

The first input of "getCycle.m" is a column vector that should represent a cycle under the trivial map z->z^2, 
and the second input should be the desired parameter c you would like to obtain a cycle for.

The script "trivialCycles.m" is hand-made to generate a cell containing the cycles of z->z^2, from period 2 up through a certain period.
For each cycle length n the cycles are stored in a matrix with each column representing one cycle.

"getCycle.m" constructs a sequence of cval(1),...,cval(final) running radially from 0=cval(1) to the desired parameter c=cval(final), in steps of .003 size.  
At each step it will use Newton's method to find a cycle for cval(k+1) based on an initial guess which is the previously found cycle for cval(k). 
Only the final working cycle for the final c value is output.

The script "makeTrueCycles.m" automates the process of converting each of the trivial cycles into the true cycles for a given value of c.
The first input is a cell output by trivialCycles.m, containing all cycles through a certain length "N" of the trivial map z->z^2.
The second input is the desired value of c, a complex translation parameter in the map z->z^2+c.
It outputs a cell containing all the cycles for f(z) obtained by adapting trivial cycles, and will automatically tack on the two fixed points as the first entry of the cell.
Optionally, you can include a third input that should be the cell of cyclic  permutation matrices of size 2 through "N".  
If you include this input, "makeTrueCycles.m" will automatically perform a check of the resulting cycles by running each point through f(z) and comparing the 
image to the appropriate permuted element on the cycle list.

The script "getFnDerivs.m" inputs a cell that should consist of the cycles of the quadratic map, as output by "makeTrueCycles.m".
It will output a cell of the same length N, where each entry is a single row consisting of the derivative of F^n on each cycle of length n.

"znTerms.m" inputs a cell that should consist of the F^n derivatives of the respective n-cycles, as output by "getFnDerivs.m".
It will output a cell of the same length N, where each entry is a 2x#(n-cycles) matrix whose first row consists of the coefficients and second row consists of 
the corresponding base for raising to the -s power for the terms of the "trace functions" that make up the "Zn" terms for the dn values.
This function calls on "traceFunc.m", which is a simple function of a single complex variable, that splits it into the 'base' and 'coefficient' parts for use in the Zn terms.

"buildZetaFunc.m" is an end-use / top-level wrap-up function that only inputs a value of c and an index N for the length of cycles to go to.
(Currently it can go up to 7-cycles.)  It outputs a cell of cycles, a cell of the permutations encoding the trivial cycles, a cell of the f^n' values on the cycles,
and a cell of the "Zn" values that act as building blocks of the DeltaN function.  

The script "deltaFunc.m" inputs a cell of znterms, as output by "znTerms.m", as well as a column vector of desired s values.  
It will output a single row of DeltaN values corresponding to the input s values and the provided Zn terms.
So it is deltaFunc.m that actually combines the coefficients with the exponentiated bases to 'plug in' the s values.

Finally "findDeltaRoot.m" zeros in on the root of DeltaN, which is the approximation of the Hausdorff dimension. 
It uses a centi-section method, i.e. an improved bisection method.  It calls on deltaFunc.m repeatedly to try to find the root.
It's inputs are the zns cell output by znTerms.m, an interval [smin,smax] containing the 'guess' at the root, and a number of centi-section iterations.

To investigate a particular choice of z^2+c, e.g with c=-1.5+(2/3)*i, up through the 5-cycles, the following two commands can be used:

octave:1>[cycs,perms,nthderivs,znvals]=buildZetaFunc(-1.5+2*i/3,5);
octave:2>findDeltaRoot(znvals,[.85,1.05],5);

The final interval given by findDeltaRoot is the 5th approximation of the Hausdorff dimension of the Julia set.  
Aside from estimating the Hausdorff dimension, the cycles can be investigated or plotted at leisure.
