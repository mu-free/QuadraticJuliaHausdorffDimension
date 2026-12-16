# QuadraticJuliaHausdorffDimension
These Octave functions provide a self-contained and from-scratch implementation of the method described by Jenkinson and Pollicot in 2002 for estimating the Hausdorff dimension of the Julia set of a complex polynomial f(z)=z^2+c.   The method requires construction of all periodic cycles up to a given length, which may be of independent interest.  
  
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
(which was defined in terms of the derivatives on periodic cycles up through length N),
is the Nth approximation in a sequence that is guaranteed to converge rapidly with good error bounds to the 
Hausdorff dimension of the limit set.

To apply this to an example of z^2+c without going into the inner workings of all the code, you only need to 
use two of the functions **buildZetaFunc.m** and **findDeltaRoot.m**.  To try, e.g. with c=-1.5+(2/3)i, enter as follows:  
octave:1>[cycs,perms,nthderivs,Zns]=buildZetaFunc(-1.5+2*i/3,6);  
octave:2>findDeltaRoot(Zns,[.85,1.15],8)

See the README.txt for more information about the steps.  

Initially, I was able to reproduce Jenkinson and Pollicot's values for n=1 through 7 for the example c=-1.5+(2/3)i,
which is *outside* the Mandelbrot set and therefore has a Cantor-like Julia set with only expanding/repelling fixed points.  
  
However, for c=i/4 (which is *inside* the main bulb of the Mandelbrot set, hence a topological circle for a Julia set)
the values of the DeltaN root found by these scripts did not match precisely with those provided in the paper.  I thought the discrepancy may be due to the limits of double-precision floats, but was fully stumped for quite a while.

The reason turned out to be due to existence of an attracting fixed point for c=i/4 - this point does NOT seem to 
even belong to the Julia set, and thus it must be left out of the "Zn" terms that comprise the "dn" and "DeltaN"
functions.  

This was discovered on Dec. 16 2026 and corrected with (fortunately!) minor modifications 
- to **makeTrueCycles.m**, adding an if/else clause to remove the offending fixed point from the first element of the cycles cell whenever it turns out to be an attractor
- to **znTerms.m**, adding a conditional 0/1 term to simply shift all the indices over at necessary points in this prep-step for computing the full DeltaN whenever there turns out to be only one repelling fixed point entering into the DeltaN formulas. 
   
With this modification - i.e. to only use the *repelling* fixed points that actually occur in the Julia set for those values of c leading to the existence of an attracting fixed point in the interior - I am able to reproduce the results for both examples c=i/4 and c=-3/2+2i/3 for n=1-7 out to the double-precision limits of Octave.   

Please enjoy using these with the quick and dirty two lines as shown above!  Then check out the Octave_Fractals repo to produce beautiful images of the Julia sets whose Hausdorff dimension you are now free to estimate!
  
