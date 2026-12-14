# QuadraticJuliaHausdorffDimension
These Octave functions implement the method described by Jenkinson and Pollicot in 2002 for estimating the Hausdorff dimension of the Julia set of a complex polynomial f(z)=z^2+c.   The method requires construction of all cycles up to a given length, which may be of independent interest.  
  
The paper *Calculating Hausdorff Dimension of Julia Sets and Kleinian Limit Sets* by Oliver Jenkinson and Mark Pollicott
appeared in the American Journal of Mathematics, June 2002 no.3 p.495-545. (www.jstor.org/stable/25099125)
One particular application of their method is suggested for the Julia sets of f(z)=z^2+c because it is a topological circle,
continuously deformed from the unit circle as the Julia set of the trivial mapping f(z)=z^2.  Since a refresher in some basic
group theory suffices to be able to describe the periodic orbits on the unit circle under the squaring function, they
can be used as a starting point to recursively apply Newton's method to find periodic points (as roots of f^n(z))
for a sequence of c values progressing in small steps from the trivial c=0 to the actual target c we want to investigate.
The cycles/periodic points of the mapping are then used to compute the values of the derivative of f^n(z) at points
in the n-cycles, for all n up through a given limit.  (For now, it can accommodate up to n=7 cycles.)  
  
These derivatives are then assembled into terms referred to in these scripts as the "Zn" terms (which may be familiar notation
for partition functions in ergodic theory to some), and in Jenkinson and Pollicot's paper as the "dn" and "DeltaN" functions
of a complex variable s.  (Although we only need to consider real values of s.)

The basic point is that the root s of the DeltaN function,
defined in terms of the derivatives on periodic cycles up through length N,
is the Nth approximation in a sequence that is guaranteed to converge rapidly with good error bounds to the 
Hausdorff dimension of the limit set.

To apply this to an example of c without going into the inner workings you only need to 
use two of the functions **buildZetaFunc.m** and **findDeltaRoot.m**.  To try, e.g. with c=-1.5+(2/3)i, enter as follows:  
octave:1>[cycs,perms,nthderivs,Zns]=buildZetaFunc(-1.5+2*i/3,6);  
octave:2>findDeltaRoot(Zns,[.85,1.15],5)

See the README.txt for more information about the steps.  

Currently, I am able to reproduce the results from the paper up through n=7 for c=-1.5+(2/3)i,
but for c=i/4 the values of the DeltaN root found by these scripts do not match precisely with those provided in the paper.
I think the reason is the existence of an attracting fixed point for this latter value of c, which appears
as a term in the DeltaN function with a small number in the denominator and exponent s, i.e. a term sensitive to rounding error.  
  
I would like to try with more than double precision to see if that makes a difference, or to consult with a knowledgeable person
to see if something is wrong in my implementation of the DeltaN function in this example.
  
