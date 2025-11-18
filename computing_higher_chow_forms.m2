needsPackage "Resultants"


--Example 1.4 Trott Curve
use Grass(0,2,Variable=>p)
I = ideal(144*(p_0^4 + p_1^4) -225*(p_0^2 + p_1^2)*p_2^2 +350*p_0^2*p_1^2 +81*p_2^4)
hx = hurwitzForm I
hx' = dualize hx
fString = toExternalString hx'


-- Example 2.5 Veronese surface
f = veronese(2,2,QQ)
V = kernel f 
hx = hurwitzForm(V)
hx' = dualize hx
#terms hx
fString = toExternalString hx'

-- Example 2.6 Veronese surface 
-- higher chow form of veronese surface
ch_2 = tangentialChowForm(V,2)
ch' = dualize ch_2
toExternalString ch'


-- Example 2.7 Example 4.5 Segre P^1*P^1
use Grass(0,3,Variable=>p)
I = ideal(p_0*p_3-p_1*p_2)
hx = hurwitzForm I
hx' = dualize hx

--Example 2.8 Example 4.6 Torus 
use Grass(0,3,Variable=>p)
I = ideal((p_0^2 + p_1^2 + p_2^2  + 3*p_3^2)^2-16*(p_0^2 + p_1^2)*p_3^2)
hx = hurwitzForm I
hx' = dualize hx    
fString = toExternalString hx'
-- file = openOut "torus_hurwitz.txt";
-- file << fString << endl;
-- close file;


--Example 4.4 Space curve
use Grass(0,3,Variable=>p)
I = ideal(p_1^2-p_2^2-p_1*p_3, p_3*p_0^2-4*p_1^3+3*p_1*p_0^2)
hx = hurwitzForm I
hx' = dualize hx
fString = toExternalString hx'


--Example 4.7 Quartic Surface in P^3
use Grass(0,3,Variable=>p)
I = ideal(p_0^4+p_1^4-p_2^4-p_3^4)
hx = hurwitzForm(I)
hx' = dualize hx
fString = toExternalString hx'
-- file = openOut "quartic_surface_hurwitz.txt";
-- file << fString << endl;
-- close file;
